// ignore_for_file: must_be_immutable, avoid_print, non_constant_identifier_names, prefer_typing_uninitialized_variables, prefer_interpolation_to_compose_strings, file_names

import 'dart:async';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/model/openhistoryModel.dart';
import 'package:cryptoandcoapp/api/model/getnonliqordermodel.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/services/trade_service.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class PreTradeScreen extends StatefulWidget {
  final bool? tap;
  final String? ticket_id;
  String? image;
  String? pair;
  bool? isBuy;

  final void Function(int, String, bool, String, bool)? changePage;

  PreTradeScreen(
      {super.key,
      this.ticket_id,
      this.image,
      this.tap,
      this.changePage,
      this.pair,
      this.isBuy});

  @override
  PreTradeScreenState createState() => PreTradeScreenState();
}

class PreTradeScreenState extends State<PreTradeScreen>
    with SingleTickerProviderStateMixin {
  final TradeService _tradeService = TradeService();
  bool loading = false;
  Timer? _refreshTimer;
  
  // Market Data
  String coinOne = 'BTC';
  String coinTwo = 'USDT';
  String currentPrice = "0.00";
  String priceChange = "0.00%";
  
  // Order Book Data (from Getnonliqorderbookmodel.response)
  List<NonLiqOrder> buyOrders = [];
  List<NonLiqOrder> sellOrders = [];
  List<OpenHistoryResponse> openOrdersList = [];
  
  // Trade Form State
  bool isBuy = true;
  String orderType = "Limit";
  final List<String> _dropdownValues = ["Limit", "Market"];
  
  // Inputs
  final TextEditingController _controllerPrice = TextEditingController();
  final TextEditingController _controllerAmount = TextEditingController();
  final TextEditingController _controllerTotal = TextEditingController();
  
  // WebSocket
  WebSocketChannel? socket;

  @override
  void initState() {
    super.initState();
    // Parse pair from widget or default
    if (widget.pair != null) {
      var parts = widget.pair!.split('_');
      if (parts.length == 2) {
        coinOne = parts[0];
        coinTwo = parts[1];
      }
    }
    
    _controllerPrice.text = currentPrice;
    isBuy = widget.isBuy ?? true;

    // Initial Load
    _loadData();
    
    // Refresh Data every 5 seconds (Simple polling instead of complex WS for stability)
    _refreshTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      _loadData();
    });
  }

  void _loadData() {
    if (!mounted) return;
    _fetchOrderBook();
    _fetchOpenOrders();
    _fetchLivePrice();
  }

  Future<void> _fetchOrderBook() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String userId = prefs.getString('user_id') ?? ""; // Assuming user_id is stored
      
      final response = await _tradeService.getNonLiquidityOrderBook("${coinOne}_$coinTwo", userId);
      if (mounted && response.response != null) {
        setState(() {
          buyOrders = response.response!.buy ?? [];
          sellOrders = response.response!.sell ?? [];
          currentPrice = (response.response!.currentPrice ?? "0").toString();
          // Update price input only if empty to avoid overriding user input
          if (_controllerPrice.text == "0.00" || _controllerPrice.text.isEmpty) {
            _controllerPrice.text = currentPrice;
          }
        });
      }
    } catch (e) {
      print("Error fetching order book: $e");
    }
  }

  Future<void> _fetchOpenOrders() async {
    try {
      final response = await _tradeService.getOpenOrders(coinOne, 10, 0);
      if (mounted && response.status == true && response.response != null) {
        setState(() {
          openOrdersList = response.response!;
        });
      }
    } catch (e) {
      print("Error fetching open orders: $e");
    }
  }
  
  Future<void> _fetchLivePrice() async {
    try {
      // Ideally this should use a specific pair endpoint, but using getNonLiquidityOrderBook's currentPrice is often enough for spot
      // Or use getLiveMarketData() and filter.
    } catch (e) {
      print("Error fetching live price: $e");
    }
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    if (socket != null) socket!.sink.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppAllColours.backgroundColor,
      body: Stack(
        children: <Widget>[
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(15.sp),
              child: Column(
                children: <Widget>[
                  _buildHeader(),
                  SizedBox(height: 15.sp),
                  _buildTradeInterface(),
                  SizedBox(height: 15.sp),
                  _buildOpenOrders(),
                ],
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(12.sp),
      decoration: BoxDecoration(
        color: AppAllColours.container,
        borderRadius: BorderRadius.circular(15.sp),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // SvgPicture.asset(AppAfterLoginImages.bitcoinIcon, height: 24.sp), // Placeholder
              SizedBox(width: 10.sp),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    label: "$coinOne/$coinTwo",
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    fontColour: AppAllColours.text,
                  ),
                  // CustomText(
                  //   label: "Vol: 243.5M", // TODO: Get volume
                  //   fontWeight: FontWeight.w500,
                  //   fontSize: 14.sp,
                  //   fontColour: AppAllColours.hintText,
                  // ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              CustomText(
                label: currentPrice,
                fontWeight: FontWeight.bold,
                fontSize: 18.sp,
                fontColour: AppAllColours.green,
              ),
              // CustomText(
              //   label: priceChange,
              //   fontWeight: FontWeight.w500,
              //   fontSize: 14.sp,
              //   fontColour: priceChange.contains('-') ? AppAllColours.red : AppAllColours.green,
              // ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTradeInterface() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Side: Order Book
        Expanded(
          flex: 4,
          child: Container(
            padding: EdgeInsets.all(10.sp),
            decoration: BoxDecoration(
              color: AppAllColours.container,
              borderRadius: BorderRadius.circular(15.sp),
            ),
            child: Column(
              children: [
                 CustomText(
                  label: "Price",
                  fontSize: 14.sp,
                  fontColour: AppAllColours.hintText,
                ),
                SizedBox(height: 5.sp),
                // Sell Orders (Red) - Reverse to show lowest ask at bottom
                _buildSellList(),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.sp),
                  child: CustomText(
                    label: currentPrice,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    fontColour: AppAllColours.text,
                  ),
                ),
                // Buy Orders (Green)
                _buildBuyList(),
              ],
            ),
          ),
        ),
        SizedBox(width: 10.sp),
        // Right Side: Trade Form
        Expanded(
          flex: 6,
          child: Column(
            children: [
              _buildTradeToggle(),
              SizedBox(height: 10.sp),
              _buildTradeForm(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTradeToggle() {
    return Container(
      decoration: BoxDecoration(
        color: AppAllColours.container,
        borderRadius: BorderRadius.circular(12.sp),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => isBuy = true),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.sp),
                decoration: BoxDecoration(
                  color: isBuy ? AppAllColours.green : Colors.transparent,
                  borderRadius: BorderRadius.circular(12.sp),
                ),
                child: Center(
                  child: CustomText(
                    label: "Buy",
                    fontWeight: FontWeight.bold,
                    fontColour: isBuy ? Colors.white : AppAllColours.hintText,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => isBuy = false),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.sp),
                decoration: BoxDecoration(
                  color: !isBuy ? AppAllColours.red : Colors.transparent,
                  borderRadius: BorderRadius.circular(12.sp),
                ),
                child: Center(
                  child: CustomText(
                    label: "Sell",
                    fontWeight: FontWeight.bold,
                    fontColour: !isBuy ? Colors.white : AppAllColours.hintText,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTradeForm() {
    return Container(
      padding: EdgeInsets.all(12.sp),
      decoration: BoxDecoration(
        color: AppAllColours.container,
        borderRadius: BorderRadius.circular(15.sp),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order Type Dropdown
           DropdownButtonFormField<String>(
            value: orderType,
            dropdownColor: AppAllColours.container,
            style: TextStyle(color: AppAllColours.text, fontSize: 16.sp),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 10.sp, vertical: 5.sp),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.sp)),
              filled: true,
              fillColor: AppAllColours.backgroundColor,
            ),
            items: _dropdownValues.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (val) => setState(() => orderType = val!),
          ),
          SizedBox(height: 10.sp),
          
          // Price Input
          if (orderType == "Limit")
            _buildInput("Price ($coinTwo)", _controllerPrice),
          
          SizedBox(height: 10.sp),
          
          // Amount Input
          _buildInput("Amount ($coinOne)", _controllerAmount),
          
          SizedBox(height: 10.sp),
          
          // Slider
          Slider(
            value: 0,
            onChanged: (val) {},
            activeColor: isBuy ? AppAllColours.green : AppAllColours.red,
            inactiveColor: AppAllColours.hintText.withOpacity(0.3),
          ),
          
          SizedBox(height: 10.sp),
          
          // Total
          _buildInput("Total ($coinTwo)", _controllerTotal, enabled: false),
          
          SizedBox(height: 15.sp),
          
          // Action Button
          CustomLargeSizeButton(
            label: isBuy ? "Buy $coinOne" : "Sell $coinOne",
            width: double.infinity,
            onTap: _placeOrder,
          )
        ],
      ),
    );
  }

  void _placeOrder() async {
    setState(() => loading = true);
    try {
      if (orderType == "Limit") {
        await _tradeService.placeLimitOrder(
          pair: "${coinOne}_$coinTwo",
          price: _controllerPrice.text,
          volume: _controllerAmount.text,
          isBuy: isBuy,
        );
      } else {
         await _tradeService.placeMarketOrder(
          pair: "${coinOne}_$coinTwo",
          volume: _controllerAmount.text,
          isBuy: isBuy,
        );
      }
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Order Placed Successfully")));
      _loadData();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Order Failed: $e")));
    } finally {
      setState(() => loading = false);
    }
  }

  Widget _buildInput(String hint, TextEditingController controller, {bool enabled = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(label: hint, fontSize: 13.sp, fontColour: AppAllColours.hintText),
        SizedBox(height: 5.sp),
        TextFormField(
          controller: controller,
          enabled: enabled,
          style: TextStyle(color: AppAllColours.text, fontSize: 15.sp),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppAllColours.backgroundColor,
            contentPadding: EdgeInsets.symmetric(horizontal: 10.sp, vertical: 12.sp),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.sp),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSellList() {
    // Show top 5 sell orders (Asks)
    int count = sellOrders.length > 5 ? 5 : sellOrders.length;
    var list = sellOrders.take(count).toList().reversed.toList(); // Lowest ask at bottom
    
    return Column(
      children: list.map((order) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 2.sp),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                label: order.price.toString(),
                fontSize: 13.sp,
                fontColour: AppAllColours.red,
              ),
              CustomText(
                label: order.amount.toString(),
                fontSize: 13.sp,
                fontColour: AppAllColours.hintText,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
  
  Widget _buildBuyList() {
    // Show top 5 buy orders (Bids)
    int count = buyOrders.length > 5 ? 5 : buyOrders.length;
    var list = buyOrders.take(count).toList(); // Highest bid at top
    
    return Column(
      children: list.map((order) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 2.sp),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                label: order.price.toString(),
                fontSize: 13.sp,
                fontColour: AppAllColours.green,
              ),
              CustomText(
                label: order.amount.toString(),
                fontSize: 13.sp,
                fontColour: AppAllColours.hintText,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildOpenOrders() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(15.sp),
      decoration: BoxDecoration(
        color: AppAllColours.container,
        borderRadius: BorderRadius.circular(15.sp),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            label: "Open Orders",
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
            fontColour: AppAllColours.text,
          ),
          SizedBox(height: 15.sp),
          if (openOrdersList.isEmpty)
            Center(
              child: CustomText(
                label: "No open orders",
                fontSize: 14.sp,
                fontColour: AppAllColours.hintText,
              ),
            )
          else
            Column(
              children: openOrdersList.map((order) {
                return Container(
                  margin: EdgeInsets.only(bottom: 10.sp),
                  padding: EdgeInsets.all(10.sp),
                  decoration: BoxDecoration(
                    color: AppAllColours.backgroundColor,
                    borderRadius: BorderRadius.circular(10.sp),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            label: "${order.type ?? ''} ${order.volume ?? order.remaining ?? ''} @ ${order.price ?? ''}",
                            fontColour: AppAllColours.text,
                            fontSize: 14.sp,
                          ),
                          CustomText(
                            label: order.createdAt ?? '',
                            fontColour: AppAllColours.hintText,
                            fontSize: 12.sp,
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () async {
                           await _tradeService.cancelOrder(order.id.toString());
                           _loadData();
                        },
                        child: Icon(Icons.cancel, color: AppAllColours.red, size: 20.sp),
                      )
                    ],
                  ),
                );
              }).toList(),
            )
        ],
      ),
    );
  }
}
