// ignore_for_file: must_be_immutable, avoid_print, prefer_typing_uninitialized_variables

import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/AlertBox/custom_alert_box.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/model/NonliqOrderbookModel.dart';
import 'package:cryptoandcoapp/api/model/trade_history_item.dart';
import 'package:cryptoandcoapp/api/model/binanceorderbook.dart';
import 'package:cryptoandcoapp/api/model/cancel_trade%20model.dart';
import 'package:cryptoandcoapp/api/model/getnonliqordermodel.dart';
import 'package:cryptoandcoapp/api/model/tickersocket.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/Socketdata.dart';
import 'package:cryptoandcoapp/api/model/Tradepairlist.dart';
import 'package:cryptoandcoapp/api/model/WalletBalance.dart';
import 'package:cryptoandcoapp/api/model/live_data.dart';
import 'package:cryptoandcoapp/api/model/orderbook.dart';
import 'package:cryptoandcoapp/custom/app_config.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
class TradeViewBeforeLogin extends StatefulWidget {
  final bool tap;
  String pair;

  final void Function(int, String, bool, String, bool) changePage;

  TradeViewBeforeLogin({
    super.key,
    this.tap = false,
    required this.changePage,
    this.pair = '',
  });

  @override
  TradeViewBeforeLoginState createState() => TradeViewBeforeLoginState();
}

class TradeViewBeforeLoginState extends State<TradeViewBeforeLogin>
    with SingleTickerProviderStateMixin {
  Marketlist marketlist = LiveResponse(image: '');
  ApiUtils api = ApiUtils();
  bool loading = false;
  String coinValue = '';
  String coinPrice = '';
  String balanceFee = '';
  String coinImg = '';
  bool isLimit = true;
  late List<PairListResult> tradePairList;
  List<TradeHistoryItem> tradeList = [];
  late List<Marketlist> coinList;
  // tradeList displays order history - use Openorder for compatibility with UI (avgPrice->originalPrice, trade->type)
  late List<NonLiqOrder> sellNonTradeList;
  late List<OpenOrdernon> openNonTradeList;
  late List<NonLiqOrder> buyNonTradeList;
  List<List<dynamic>> buyList = [];
  List<BuyMarketDepth> buyNonLiquidityList = [];
  List<SellMarketDepth> sellNonLiquidityList = [];
  List<OpenOrdernon> openOrderNonLiquidityList = [];
  String buyNonLiquidity = "";
  List<List<String>> sellList = [];
  String coinOne = '';
  String coinId = '';
  String liveBalance = "0";
  String liveBalanceTwo = "0";
  String liveValue = "";
  String liveValueTwo = "";
  String totalVolume = "";
  String totalVolumeTwo = "";
  late WebSocketChannel chatSocket;
  late WebSocketChannel chatNonLiquiditySocket;
  late WebSocketChannel chatBuySocket;
  late WebSocketChannel chatTickerSocket;
  String coinTwo = '';
  String pairId = "";
  String type = "";
  String coinPair = "";
  String mobileType = "";
  bool binance = false;
  bool feeValue = false;
  List<List<String>> a = [];
  String price = '';
  double prices = 0.0;
  late String amount;
  late String totalOne;
  late String totals;
  late String totalsell;
  late String totalsells;
  late String fee;
  late String feec;
  late String feesc;
  late String feess;
  late String feessell;
  late String marketAmount;
  String totalKes = '0';
  var kesprice;
  bool marketEnable = false;
  String orderType = '';
  bool binanceLiquidity = true;

  bool bookVisible = false;
  final ScrollController _controller = ScrollController();
  late String offset;
  bool loadMore = true;
  late List<WalletResponse> balanceDataVal;
  double fiatbalance = 0.0;
  late WebSocketChannel tradeSocket;
  TextEditingController priceController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController totalController = TextEditingController();

  TextEditingController feeController = TextEditingController();
  TextEditingController marketAmountController = TextEditingController();

  final List<String> dropdownValues = ["Limit", "Market"];
  // WebsocketManager binanceWebSocketManager = WebsocketManager('wss://stream.binance.com:9443/ws'); // Deprecated
  IOWebSocketChannel binanceWebIOSocketManager =
      IOWebSocketChannel.connect('wss://stream.binance.com:9443/ws');
  List<List<String>> b = [];
  bool isBuy = true;
  bool isSell = false;
  bool is2 = false;
  bool is5 = false;
  bool is7 = false;
  bool is10 = false;
  String coinOneBalance = '0';
  String coinTwoBalance = '0';

  late double two;
  late double five;
  late double seven;
  late double ten;
  late String fiatBalance;
  late InAppWebViewController webView;
  String url = "";
  late WebSocketChannel socket;
  late Stream binanceStream;
  late Stream krakenStream;

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      setState(() {
        print("Current pair is ===>${widget.pair}");
        tradePairList = [];
        loading = true;
        print("Value of Tap---->${widget.tap}");
        getCoinData();
        getOrderBookFromApi("ETH", "BTC");
        orderType = dropdownValues.first;
        a = [];
        offset = '0';
      });
    });

    super.initState();
  }

  @override
  void dispose() {
    closeSocket();

    if (mobileType == "Ios") {
    } else {}
    super.dispose();
  }

  closeSocket() {
    socket.sink.close();
    chatSocket.sink.close();
    chatTickerSocket.sink.close();
    binanceWebIOSocketManager.sink.close();
    binanceStream.drain();
    krakenStream.drain();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing: loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(12.sp),
                  child: Column(
                    children: <Widget>[
                      selectPairCoins(),
                      loadTradeUi(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  Widget selectPairCoins() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            showPairList();
          },
          child: Container(
            width: 35.w,
            padding: EdgeInsets.all(10.sp),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppAllColours.blackLine,
                width: 1.5.sp,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.compare_arrows,
                  color: AppAllColours.blackLine,
                  size: 20.sp,
                ),
                SizedBox(
                  width: 10.sp,
                ),
                CustomText(
                  label: ("$coinOne/$coinTwo").toUpperCase(),
                  fontWeight: FontWeight.bold,
                  fontSize: 17.sp,
                  fontColour: AppAllColours.text,
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 20.sp,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  label: binanceLiquidity
                      ? liveBalance == 'null'
                          ? '0.00'
                          : (double.parse(liveBalance) > 10)
                              ? double.parse(liveBalance).toStringAsFixed(4)
                              : double.parse(liveBalance).toStringAsFixed(6)
                      : liveBalanceTwo == null
                          ? "0"
                          : liveBalanceTwo.toString(),
                  fontWeight: FontWeight.w800,
                  fontSize: 18.sp,
                  fontColour: AppAllColours.text,
                ),
                SizedBox(width: 5.sp),
                CustomText(
                  label: (coinTwo.toString()).toUpperCase(),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  fontColour: AppAllColours.hintText,
                ),
              ],
            ),
            SizedBox(
              width: 25.sp,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CustomText(
                  label: "24h Vol(BTC)",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  fontColour: AppAllColours.hintText,
                ),
                SizedBox(
                  height: 5.sp,
                ),
                CustomText(
                  label: binanceLiquidity
                      ? totalVolume.toString() == "null" ||
                              totalVolume.toString() == ""
                          ? "0.0"
                          : "${double.parse(totalVolume.toString()).toStringAsFixed(2)} %"
                      : totalVolumeTwo == null
                          ? "0"
                          : "$totalVolumeTwo %",
                  fontSize: 15.5.sp,
                  fontWeight: FontWeight.w700,
                  fontColour: AppAllColours.text,
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CustomText(
                  label: "24h Change",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  fontColour: AppAllColours.hintText,
                ),
                SizedBox(
                  height: 5.sp,
                ),
                CustomText(
                  label: binanceLiquidity
                      ? liveValue.toString() == "null" ||
                              liveValue.toString() == ""
                          ? "0.0"
                          : "$liveValue %"
                      : liveValueTwo == null
                          ? "0"
                          : "$liveValueTwo %",
                  fontSize: 15.5.sp,
                  fontWeight: FontWeight.w700,
                  fontColour:liveValue=="+"? Colors.green:Colors.red,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  ///Select Coin List
  showPairList() {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.sp)),
            ),
            insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
            child: Container(
              height: 55.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.sp),
                color: AppAllColours.backgroundColor,
              ),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12.sp),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: CustomText(
                              label: "Select pair",
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              fontColour: AppAllColours.text,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: SvgPicture.asset(
                              AppBeforeLoginImages.closeIcon,
                            ),
                          )
                        ],
                      ),
                    ),
                    Divider(
                      color: AppAllColours.blackLine,
                      thickness: 2.sp,
                    ),
                    Padding(
                      padding: EdgeInsets.all(15.sp),
                      child: alertCoinList(),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  ///CoinList Alert Box
  Widget alertCoinList() {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: coinList.length,
      itemBuilder: (context, index) {
        String item = '${coinList[index].coinone ?? ''}/${coinList[index].cointwo ?? ''}';
        return InkWell(
          onTap: () {
            setState(() {
              loading = true;
            });
            if (coinList[index].type.toString() == "1") {
              setState(() {
                binanceLiquidity = true;
                print("liquidity");
                print(binanceLiquidity.toString());
                buyNonLiquidityList.clear();
                sellNonLiquidityList.clear();
                pairId = coinList[index].lastPrice.toString();
                coinOne = coinList[index].coinone ?? '';
                coinTwo = coinList[index].cointwo ?? '';
                coinId = '${coinList[index].coinone ?? ''}_${coinList[index].cointwo ?? ''}';
                coinValue = coinList[index].the24Hrchange.toString();
                coinPrice = coinList[index].lastPrice.toString();
                coinImg = coinList[index].image.toString();
                coinPair = "$coinOne" "_$coinTwo";
                loading = true;
                socketCall();
                getOrderBookFromApi(coinOne.toString(), coinTwo.toString());
              });
            } else {
              setState(() {
                binanceLiquidity = false;
                print("Non - liquidity");
                print(binanceLiquidity.toString());
                buyList.clear();
                sellList.clear();
                binanceWebIOSocketManager.sink.close();
                chatSocket.sink.close();
                pairId = '${coinList[index].coinone ?? ''}_${coinList[index].cointwo ?? ''}';
                coinOne = coinList[index].coinone ?? '';
                coinTwo = coinList[index].cointwo ?? '';
                coinId =
                    "${coinList[index].coinone}_${coinList[index].cointwo}";
                coinValue = coinList[index].the24Hrchange.toString();
                coinPrice = coinList[index].lastPrice.toString();
                coinImg = coinList[index].image.toString();
                coinPair = "$coinOne" "_$coinTwo";
                loading = false;
                loading = true;
                getOrderBookNonLiquidityApi(
                    coinId.toString(), coinTwo.toString());
              });
            }
            Navigator.of(context).pop(true);
          },
          child: Padding(
            padding: EdgeInsets.only(bottom: 15.sp),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  (coinList[index].image ?? '').contains('.svg')
                      ? SvgPicture.network(
                          coinList[index].image.toString(),
                          height: 20.sp,
                        )
                      : Image.network(
                          coinList[index].image.toString(),
                          height: 20.sp,
                        ),
                  SizedBox(
                    width: 15.sp,
                  ),
                  CustomText(
                    label: item,
                    fontWeight: FontWeight.normal,
                    fontSize: 16.sp,
                    fontColour: AppAllColours.text,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget loadTradeUi() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.only(
              left: 10.sp, right: 10.sp, top: 10.sp, bottom: 10.sp),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.sp),
              color: Colors.transparent),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 55.h,
                width: 45.w,
                child: buyAndSellTradeUi(),
              ),
              SizedBox(
                height: 55.h,
                width: 45.w,
                child: socketUI(),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 15.sp,
        ),
        Align(
          alignment: Alignment.topLeft,
          child: CustomText(
            label: 'Open Order',
            fontWeight: FontWeight.w800,
            fontSize: 17.sp,
            fontColour: AppAllColours.text,
          ),
        ),
        SizedBox(
          height: 15.sp,
        ),
        binanceLiquidity
            ? tradeList.isNotEmpty
                ? ListView.builder(
                    physics: const ScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: tradeList.length,
                    itemBuilder: (BuildContext context, int index) {
                      final item = tradeList[index];
                      var amount = (item.avgPrice ?? '').toString();
                      var total = (item.volume ?? '').toString();
                      var pair = (item.value ?? '').toString();
                      var type = (item.trade ?? '').toString();
                      final valueStr = (item.value ?? '').toString().split(" ").first;
                      final feesStr = (item.fees ?? '').toString().split(" ").first;
                      double tt = (double.tryParse(valueStr) ?? 0) + (double.tryParse(feesStr) ?? 0);
                      return Center(
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.sp),
                              color: AppAllColours.container),
                          padding: EdgeInsets.all(15.sp),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 10.sp,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: "Price",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  CustomText(
                                    label: amount,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15.sp,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: 'Order Type',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  CustomText(
                                    label: "Spot Limit",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15.sp,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: 'Type',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  CustomText(
                                    label:
                                        type.toString() == "1" ? "Buy" : "Sell",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15.sp,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: 'Amount',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  CustomText(
                                    label: total,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15.sp,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: 'Total',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  CustomText(
                                    label:
                                        isBuy ? tt.toString() : pair.toString(),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15.sp,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CustomSmallSizeButton(
                                    width: 40.w,
                                    color: AppAllColours.buttonBg,
                                    label: "Cancel",
                                    onTap: () {
                                      setState(() {
                                        loading = true;
                                        buyTradeCancel(
                                          (tradeList[index].id ?? 0).toString(),
                                        );
                                      });
                                    },
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    })
                : Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.sp),
                        color: AppAllColours.container),
                    padding: EdgeInsets.all(15.sp),
                    alignment: Alignment.center,
                    child: Center(
                      child: CustomText(
                        label: 'No Records Found',
                        fontWeight: FontWeight.w800,
                        fontSize: 17.sp,
                        fontColour: AppAllColours.text,
                      ),
                    ),
                  )
            : openNonTradeList == null
                ? Container()
                : openNonTradeList.isNotEmpty
                    ? ListView.builder(
                        physics: const ScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: openNonTradeList.length,
                        itemBuilder: (BuildContext context, int index) {
                          var amount = openNonTradeList[index].price.toString();
                          var total = openNonTradeList[index].volume.toString();
                          var type =
                              openNonTradeList[index].orderType.toString();
                          return Center(
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15.sp),
                                  color: AppAllColours.container),
                              padding: EdgeInsets.all(15.sp),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        label: "Price",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.5.sp,
                                        fontColour: AppAllColours.text,
                                      ),
                                      CustomText(
                                        label: amount,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.5.sp,
                                        fontColour: AppAllColours.text,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 15.sp,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        label: 'Order Type',
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.5.sp,
                                        fontColour: AppAllColours.text,
                                      ),
                                      CustomText(
                                        label: "Spot Limit",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.5.sp,
                                        fontColour: AppAllColours.text,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 15.sp,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        label: "Type",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.5.sp,
                                        fontColour: AppAllColours.text,
                                      ),
                                      CustomText(
                                        label: type.toString(),
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.5.sp,
                                        fontColour: AppAllColours.text,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 15.sp,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        label: "Total",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.5.sp,
                                        fontColour: AppAllColours.text,
                                      ),
                                      CustomText(
                                        label: total.toString(),
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.5.sp,
                                        fontColour: AppAllColours.text,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 15.sp,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      CustomSmallSizeButton(
                                        width: 40.w,
                                        color: AppAllColours.buttonBg,
                                        label: "Cancel",
                                        onTap: () {
                                          setState(() {
                                            loading = true;
                                            buyTradeCancel(
                                                (tradeList[index].id ?? 0).toString());
                                          });
                                        },
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          );
                        })
                    : Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.sp),
                            color: AppAllColours.container),
                        padding: EdgeInsets.all(15.sp),
                        alignment: Alignment.center,
                        child: Center(
                          child: CustomText(
                            label: 'No Records Found',
                            fontWeight: FontWeight.w800,
                            fontSize: 17.sp,
                            fontColour: AppAllColours.text,
                          ),
                        ),
                      ),
      ],
    );
  }

  Widget buyAndSellTradeUi() {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints viewportConstraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                  color: AppAllColours.container,
                  border:
                      Border.all(color: AppAllColours.blackLine, width: 1.5.sp),
                  borderRadius: BorderRadius.all(Radius.circular(10.sp))),
              width: 40.w,
              child: Padding(
                padding: EdgeInsets.only(
                    left: 5.sp, right: 5.sp, top: 10.sp, bottom: 10.sp),
                child: Row(
                  children: [
                    SizedBox(
                      width: 10.sp,
                    ),
                    GestureDetector(
                      onTap: () async {
                        setState(() {
                          isBuy = true;
                          isSell = false;
                        });
                      },
                      child: Container(
                        height: 3.5.h,
                        width: 17.w,
                        decoration: BoxDecoration(
                            color:
                                isBuy ? Colors.green : AppAllColours.container,
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.sp))),
                        child: Align(
                          alignment: Alignment.center,
                          child: CustomText(
                            label: 'BUY',
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp,
                            fontColour: isBuy
                                ? AppAllColours.whiteText
                                : AppAllColours.text,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        setState(() {
                          isBuy = false;
                          isSell = true;
                        });
                      },
                      child: Container(
                          height: 3.5.h,
                          width: 17.w,
                          decoration: BoxDecoration(
                              color:
                                  !isBuy ? Colors.red : AppAllColours.container,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.sp))),
                          child: Align(
                            alignment: Alignment.center,
                            child: CustomText(
                              label: 'SELL',
                              fontWeight: FontWeight.w600,
                              fontSize: 15.sp,
                              fontColour: isSell
                                  ? AppAllColours.whiteText
                                  : AppAllColours.text,
                            ),
                          )),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 15.sp,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () async {
                    setState(() {
                      isLimit = true;
                      orderType = "Limit";
                      marketEnable = false;
                    });
                    FocusScope.of(context).requestFocus(FocusNode());
                    price = "";
                    amount = "";
                    totalOne = "";
                    fee = "";
                    feec = "0";
                    feesc = "0";
                    totalsell = "";
                    marketAmount = "";
                    priceController.clear();
                    feeController.clear();
                    totalController.clear();
                    amountController.clear();
                    marketAmountController.clear();
                    is7 = false;
                    is5 = false;
                    is2 = false;
                    is10 = false;
                  },
                  child: SizedBox(
                    height: 4.h,
                    width: 22.w,
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: CustomText(
                            label: 'Limit',
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                            fontColour: isLimit
                                ? AppAllColours.text
                                : AppAllColours.hintText,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 10.sp),
                          child: Container(
                            height: 5.sp,
                            color: isLimit
                                ? AppAllColours.blackLine
                                : AppAllColours.hintText,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    setState(() {
                      isLimit = false;
                      orderType = "Market";
                      if (isLimit) {
                        marketEnable = false;
                      }
                      marketEnable = true;
                      FocusScope.of(context).requestFocus(FocusNode());
                      price = "";
                      amount = "";
                      totalOne = "";
                      fee = "";
                      feec = "0";
                      feesc = "0";
                      totalsell = "";
                      marketAmount = "";
                      priceController.clear();
                      feeController.clear();
                      totalController.clear();
                      amountController.clear();
                      marketAmountController.clear();
                      is7 = false;
                      is5 = false;
                      is2 = false;
                      is10 = false;
                    });
                  },
                  child: SizedBox(
                      height: 4.h,
                      width: 22.w,
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: CustomText(
                              label: 'Market',
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              fontColour: !isLimit
                                  ? AppAllColours.text
                                  : AppAllColours.hintText,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Container(
                              height: 5.sp,
                              color: !isLimit
                                  ? AppAllColours.blackLine
                                  : AppAllColours.hintText,
                            ),
                          )
                        ],
                      )),
                ),
              ],
            ),
            Visibility(
              visible: !marketEnable,
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: 15.sp,
                  ),
                  TextFormField(
                    textAlign: TextAlign.start,
                    controller: priceController,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: AppAllColours.text,
                    ),
                    keyboardType: TextInputType.number,
                    cursorColor: AppAllColours.blackLine,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Price is required";
                      } else if (value.trim().toString() == "") {
                        return "Price is required";
                      }
                      return null;
                    },
                    onChanged: (val) {
                      if (val.isNotEmpty & amountController.text.isNotEmpty) {
                      } else {
                        setState(() {
                          amountController.clear();
                          totalController.clear();
                          totalOne = '0';
                          feec = '0';
                          is7 = false;
                          is5 = false;
                          is2 = false;
                          is10 = false;
                          totalsell = '0';
                          feesc = '0';
                        });
                      }
                    },
                    decoration: InputDecoration(
                        suffixText: coinTwo,
                        suffixStyle: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: 'Manrope',
                          color: AppAllColours.text,
                          fontWeight: FontWeight.w700,
                        ),
                        filled: true,
                        fillColor: AppAllColours.container,
                        hintText: "Enter Price",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.5.sp,
                          color: AppAllColours.hintText,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(10.sp)),
                          borderSide: BorderSide.none,
                        ),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 15.sp, vertical: 15.sp)),
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  TextFormField(
                    controller: amountController,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: AppAllColours.text,
                    ),
                    keyboardType: TextInputType.number,
                    cursorColor: AppAllColours.blackLine,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Amount is required";
                      } else if (value.trim().toString() == "") {
                        return "Amount is required";
                      }
                      return null;
                    },
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        if (isBuy == true) {
                          setState(() {
                            is7 = false;
                            is5 = false;
                            is2 = false;
                            is10 = false;
                            totalController.text = (double.parse(value) *
                                    double.parse(priceController.text))
                                .toString();
                          });
                        } else {
                          setState(() {
                            is7 = false;
                            is5 = false;
                            is2 = false;
                            is10 = false;
                            totalController.text = (double.parse(value) *
                                    double.parse(priceController.text))
                                .toString();
                          });
                        }
                      } else {
                        totalController.clear();
                        totalOne = '0';
                        feec = '0';
                      }
                    },
                    decoration: InputDecoration(
                        suffixText: coinOne,
                        suffixStyle: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: 'Manrope',
                          color: AppAllColours.text,
                          fontWeight: FontWeight.w700,
                        ),
                        filled: true,
                        fillColor: AppAllColours.container,
                        hintText: "Enter Amount",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.5.sp,
                          color: AppAllColours.hintText,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(10.sp)),
                          borderSide: BorderSide.none,
                        ),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 15.sp, vertical: 15.sp)),
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  TextFormField(
                    readOnly: true,
                    controller: totalController,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: AppAllColours.text,
                    ),
                    keyboardType: TextInputType.number,
                    cursorColor: AppAllColours.blackLine,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Total is required";
                      } else if (value.trim().toString() == "") {
                        return "Total is required";
                      }
                      return null;
                    },
                    onChanged: (value) {
                      setState(() {
                        if (value.isEmpty) {
                          totalOne = "";
                        } else {
                          totals =
                              dp(double.parse(value) / double.parse(price), 8)
                                  .toString();

                          amountController.text = totals.toString();
                          totalsells =
                              dp(double.parse(value) / double.parse(price), 8)
                                  .toString();
                          amountController.text = totalsells.toString();
                          print("pssss$feess");
                          feec = dp(
                                  double.parse(value) *
                                      (double.parse(feess) / 100),
                                  2)
                              .toString();
                          feesc = dp(
                                  double.parse(value) *
                                      (double.parse(feessell) / 100),
                                  2)
                              .toString();
                          totalOne = dp(
                                  (double.parse(value) + double.parse(feec)) *
                                      double.parse(kesprice),
                                  2)
                              .toString();
                          totalsell = dp(
                                  (double.parse(totalsells)) *
                                      double.parse(kesprice),
                                  2)
                              .toString();
                          feeController.text = feess.toString();
                        }
                      });
                    },
                    decoration: InputDecoration(
                        suffixText: coinTwo,
                        suffixStyle: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: 'Manrope',
                          color: AppAllColours.text,
                          fontWeight: FontWeight.w700,
                        ),
                        filled: true,
                        fillColor: AppAllColours.container,
                        hintText: "Enter Total",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.5.sp,
                          color: AppAllColours.hintText,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(10.sp)),
                          borderSide: BorderSide.none,
                        ),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 15.sp, vertical: 15.sp)),
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            is7 = false;
                            is5 = false;
                            is2 = true;
                            is10 = false;
                          });

                          if (orderType == "Limit") {
                            if (priceController.text.isEmpty) {
                              CustomToast.show(
                                msg: "Please fill price",
                                context: context,
                              );
                            } else {
                              limitPercentageCalculationFunction(25);
                            }
                          } else {
                            marketPercentageCalculationFunction(25);
                          }
                        },
                        child: Container(
                          height: 4.h,
                          width: 10.w,
                          decoration: BoxDecoration(
                              color: is2
                                  ? AppAllColours.hintText
                                  : AppAllColours.container),
                          child: Center(
                              child: CustomText(
                            label: "25%",
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            fontColour: AppAllColours.text,
                          )),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            is7 = false;
                            is5 = true;
                            is2 = false;
                            is10 = false;
                          });

                          if (orderType == "Limit") {
                            if (priceController.text.isEmpty) {
                              showSuccessAlertDialog(
                                  'Alert', 'Please fill price');
                            } else {
                              limitPercentageCalculationFunction(50);
                            }
                          } else {
                            marketPercentageCalculationFunction(50);
                          }
                        },
                        child: Container(
                          height: 4.h,
                          width: 10.w,
                          decoration: BoxDecoration(
                              color: is5
                                  ? AppAllColours.hintText
                                  : AppAllColours.container),
                          child: Center(
                              child: CustomText(
                            label: "50%",
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            fontColour: AppAllColours.text,
                          )),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            is7 = true;
                            is5 = false;
                            is2 = false;
                            is10 = false;
                          });

                          if (orderType == "Limit") {
                            if (priceController.text.isEmpty) {
                              showSuccessAlertDialog(
                                  'Alert', 'Please fill price');
                            } else {
                              limitPercentageCalculationFunction(75);
                            }
                          } else {
                            marketPercentageCalculationFunction(75);
                          }
                        },
                        child: Container(
                          height: 4.h,
                          width: 10.w,
                          decoration: BoxDecoration(
                              color: is7
                                  ? AppAllColours.hintText
                                  : AppAllColours.container),
                          child: Center(
                              child: CustomText(
                            label: "75%",
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            fontColour: AppAllColours.text,
                          )),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            is7 = false;
                            is5 = false;
                            is2 = false;
                            is10 = true;
                          });

                          if (orderType == "Limit") {
                            if (priceController.text.isEmpty) {
                              showSuccessAlertDialog(
                                  'Alert', 'Please fill price');
                            } else {
                              limitPercentageCalculationFunction(100);
                            }
                          } else {
                            marketPercentageCalculationFunction(100);
                          }
                        },
                        child: Container(
                          height: 4.h,
                          width: 10.w,
                          decoration: BoxDecoration(
                              color: is10
                                  ? AppAllColours.hintText
                                  : AppAllColours.container),
                          child: Center(
                              child: CustomText(
                            label: "100%",
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            fontColour: AppAllColours.text,
                          )),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Visibility(
              visible: marketEnable,
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: 15.sp,
                  ),
                  TextFormField(
                    readOnly: true,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: AppAllColours.text,
                    ),
                    keyboardType: TextInputType.number,
                    cursorColor: AppAllColours.blackLine,
                    decoration: InputDecoration(
                        suffixText: coinTwo,
                        suffixStyle: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: 'Manrope',
                          color: AppAllColours.text,
                          fontWeight: FontWeight.w700,
                        ),
                        filled: true,
                        fillColor: AppAllColours.container,
                        hintText: liveBalance,
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.5.sp,
                          color: AppAllColours.hintText,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(10.sp)),
                          borderSide: BorderSide.none,
                        ),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 15.sp, vertical: 15.sp)),
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  TextFormField(
                    controller: marketAmountController,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: AppAllColours.text,
                    ),
                    keyboardType: TextInputType.number,
                    cursorColor: AppAllColours.blackLine,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Amount is required";
                      } else if (value.trim().toString() == "") {
                        return "Amount is required";
                      }
                      return null;
                    },
                    onChanged: (value) {
                      marketAmount = value;
                      setState(() {
                        if (value.isEmpty) {
                          totalOne = "0";
                          totalsell = '0';
                          feec = '0';
                          feesc = '0';
                          totalKes = '0';
                          // fee = "";
                        } else {}
                      });
                    },
                    decoration: InputDecoration(
                        suffixText: coinTwo,
                        suffixStyle: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: 'Manrope',
                          color: AppAllColours.text,
                          fontWeight: FontWeight.w700,
                        ),
                        filled: true,
                        fillColor: AppAllColours.container,
                        hintText: "Enter Price",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.5.sp,
                          color: AppAllColours.hintText,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(10.sp)),
                          borderSide: BorderSide.none,
                        ),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 15.sp, vertical: 15.sp)),
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            is7 = false;
                            is5 = false;
                            is2 = true;
                            is10 = false;
                          });

                          if (orderType == "Limit") {
                            if (priceController.text.isEmpty) {
                              showSuccessAlertDialog(
                                  'Alert', 'Please fill price');
                            } else {
                              limitPercentageCalculationFunction(25);
                            }
                          } else {
                            marketPercentageCalculationFunction(25);
                          }
                        },
                        child: Container(
                          height: 4.h,
                          width: 10.w,
                          decoration: BoxDecoration(
                              color: is2
                                  ? AppAllColours.hintText
                                  : AppAllColours.container),
                          child: Center(
                              child: CustomText(
                            label: "25%",
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            fontColour: AppAllColours.text,
                          )),
                        ),
                        //  color: isBuy ? AppColors.green : AppColors.grey,
                        // minWidth: 20,
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            is7 = false;
                            is5 = true;
                            is2 = false;
                            is10 = false;
                          });

                          if (orderType == "Limit") {
                            if (priceController.text.isEmpty) {
                              showSuccessAlertDialog(
                                  'Alert', 'Please fill price');
                            } else {
                              limitPercentageCalculationFunction(50);
                            }
                          } else {
                            marketPercentageCalculationFunction(50);
                          }
                        },
                        child: Container(
                          height: 4.h,
                          width: 10.w,
                          decoration: BoxDecoration(
                              color: is5
                                  ? AppAllColours.hintText
                                  : AppAllColours.container),
                          child: Center(
                              child: CustomText(
                            label: "50%",
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            fontColour: AppAllColours.text,
                          )),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            is7 = true;
                            is5 = false;
                            is2 = false;
                            is10 = false;
                          });

                          if (orderType == "Limit") {
                            if (priceController.text.isEmpty) {
                              showSuccessAlertDialog(
                                  'Alert', 'Please fill price');
                            } else {
                              limitPercentageCalculationFunction(75);
                            }
                          } else {
                            marketPercentageCalculationFunction(75);
                          }
                        },
                        child: Container(
                          height: 4.h,
                          width: 10.w,
                          decoration: BoxDecoration(
                              color: is7
                                  ? AppAllColours.hintText
                                  : AppAllColours.container),
                          child: Center(
                              child: CustomText(
                            label: "75%",
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            fontColour: AppAllColours.text,
                          )),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            is7 = false;
                            is5 = false;
                            is2 = false;
                            is10 = true;
                          });

                          if (orderType == "Limit") {
                            if (priceController.text.isEmpty) {
                              showSuccessAlertDialog(
                                  'Alert', 'Please fill price');
                            } else {
                              limitPercentageCalculationFunction(100);
                            }
                          } else {
                            marketPercentageCalculationFunction(100);
                          }
                        },
                        child: Container(
                          height: 4.h,
                          width: 10.w,
                          decoration: BoxDecoration(
                              color: is10
                                  ? AppAllColours.hintText
                                  : AppAllColours.container),
                          child: Center(
                              child: CustomText(
                            label: "100%",
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            fontColour: AppAllColours.text,
                          )),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 15.sp,
            ),
            CustomSmallSizeButton(
              width: 40.w,
              color: AppAllColours.buttonBg,
              label: isBuy ? 'Login'.toUpperCase() : 'Login'.toUpperCase(),
              onTap: () async {
                showSuccessAlertDialog(
                    'Alert', "Signin to perform further actions");
              },
            ),
          ],
        );
      },
    );
  }

  Widget socketUI() {
    return loading
        ? Container()
        : Column(
            children: [
              Column(
                children: [
                  SizedBox(
                    height: 10.sp,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        label: "Price",
                        fontWeight: FontWeight.w500,
                        fontSize: 17.sp,
                        fontColour: AppAllColours.text,
                      ),
                      CustomText(
                        label: "Amount",
                        fontWeight: FontWeight.w500,
                        fontSize: 17.sp,
                        fontColour: AppAllColours.text,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  SizedBox(
                    height: SizeConfig.blockSizeVertical * 22,
                    child: binanceLiquidity
                        ? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            controller: _controller,
                            shrinkWrap: true,
                            itemCount: buyList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isBuy = false;
                                    isSell = true;
                                    priceController = TextEditingController(
                                        text: buyList[index][0]);
                                    marketAmountController =
                                        TextEditingController(
                                            text: buyList[index][1]);
                                    amountController = TextEditingController(
                                        text: buyList[index][1]);
                                    price = priceController.text;
                                    amount = amountController.text;
                                    marketAmount = marketAmountController.text;
                                    totals = dp(
                                            double.parse(price) *
                                                double.parse(amount),
                                            4)
                                        .toString();
                                    totalController.text = totals.toString();
                                    print("tttt$totals");
                                    totalsells = dp(
                                            double.parse(price) *
                                                double.parse(amount),
                                            4)
                                        .toString();
                                    totalController.text =
                                        totalsells.toString();
                                    feec = dp(
                                            double.parse(totals) *
                                                (double.parse(feess) / 100),
                                            2)
                                        .toString();
                                    feesc = dp(
                                            double.parse(totals) *
                                                (double.parse(feessell) / 100),
                                            2)
                                        .toString();
                                    print("pssss$feec");
                                    print("kesss$kesprice");
                                    totalOne = dp(
                                            (double.parse(totals) +
                                                    double.parse(feec)) *
                                                double.parse(kesprice),
                                            2)
                                        .toString();

                                    totalsell = dp(
                                            (double.parse(totalsells) +
                                                    double.parse(feesc)) *
                                                double.parse(kesprice),
                                            2)
                                        .toString();
                                    print("ttttkes$totalOne");
                                    feeController.text = feess.toString();
                                  });
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    CustomText(
                                        label: double.parse(buyList[index][0])
                                            .toStringAsFixed(3),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5.sp,
                                        fontColour: Colors.green),
                                    CustomText(
                                        label: double.parse(buyList[index][1])
                                            .toStringAsFixed(3),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5.sp,
                                        fontColour: Colors.green),
                                  ],
                                ),
                              );
                            })
                        : ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                controller: _controller,
                                shrinkWrap: true,
                                itemCount: buyNonTradeList.isNotEmpty
                                    ? buyNonTradeList.length
                                    : 0,
                                itemBuilder: (BuildContext context, int index) {
                                  String as =
                                      buyNonTradeList[index].price.toString();
                                  print("buy4444$as");
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isBuy = false;
                                        isSell = true;
                                        priceController = TextEditingController(
                                            text: buyNonTradeList[index]
                                                .price
                                                .toString());
                                        marketAmountController =
                                            TextEditingController(
                                                text: buyNonTradeList[index]
                                                    .total
                                                    .toString());
                                        amountController =
                                            TextEditingController(
                                                text: buyNonTradeList[index]
                                                    .total
                                                    .toString());
                                        price = priceController.text;
                                        amount = amountController.text;
                                        marketAmount =
                                            marketAmountController.text;
                                        totals = dp(
                                                double.parse(price) *
                                                    double.parse(amount),
                                                4)
                                            .toString();
                                        totalController.text =
                                            totals.toString();
                                        print("tttt$totals");
                                        totalsells = dp(
                                                double.parse(price) *
                                                    double.parse(amount),
                                                4)
                                            .toString();
                                        totalController.text =
                                            totalsells.toString();
                                        feec = dp(
                                                double.parse(totals) *
                                                    (double.parse(feess) / 100),
                                                2)
                                            .toString();
                                        feesc = dp(
                                                double.parse(totals) *
                                                    (double.parse(feessell) /
                                                        100),
                                                2)
                                            .toString();
                                        print("pssss$feec");
                                        print("kesss$kesprice");
                                        totalOne = dp(
                                                (double.parse(totals) +
                                                        double.parse(feec)) *
                                                    double.parse(kesprice),
                                                2)
                                            .toString();

                                        totalsell = dp(
                                                (double.parse(totalsells) +
                                                        double.parse(feesc)) *
                                                    double.parse(kesprice),
                                                2)
                                            .toString();
                                        print("ttttkes$totalOne");
                                        feeController.text = feess.toString();
                                      });
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        CustomText(
                                            label: buyNonTradeList[index]
                                                .price
                                                .toString(),
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14.5.sp,
                                            fontColour: Colors.green),
                                        CustomText(
                                            label: buyNonTradeList[index]
                                                .total
                                                .toString(),
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14.5.sp,
                                            fontColour: Colors.green),
                                      ],
                                    ),
                                  );
                                }),
                  )
                ],
              ),
              SizedBox(
                height: 10.sp,
              ),
              Column(
                children: [
                  SizedBox(
                    height: SizeConfig.blockSizeVertical * 22,
                    child: binanceLiquidity
                        ? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            controller: _controller,
                            shrinkWrap: true,
                            itemCount: sellList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return GestureDetector(
                                onTap: () {
                                  print("mivvvvvvv");
                                  setState(() {
                                    isBuy = true;
                                    isSell = false;
                                    priceController = TextEditingController(
                                        text: sellList[index][0]);
                                    marketAmountController =
                                        TextEditingController(
                                            text: sellList[index][1]);
                                    amountController = TextEditingController(
                                        text: sellList[index][1]);
                                    price = priceController.text;
                                    amount = amountController.text;
                                    marketAmount = marketAmountController.text;
                                    totals = dp(
                                            double.parse(price) *
                                                double.parse(amount),
                                            4)
                                        .toString();
                                    totalController.text = totals.toString();
                                    print("tttt$totals");
                                    totalsells = dp(
                                            double.parse(price) *
                                                double.parse(amount),
                                            4)
                                        .toString();
                                    totalController.text =
                                        totalsells.toString();
                                    feec = dp(
                                            double.parse(totals) *
                                                (double.parse(feess) / 100),
                                            2)
                                        .toString();
                                    feesc = dp(
                                            double.parse(totals) *
                                                (double.parse(feessell) / 100),
                                            2)
                                        .toString();
                                    print("pssss$feec");
                                    print("kesss$kesprice");
                                    totalOne = dp(
                                            (double.parse(totals) +
                                                    double.parse(feec)) *
                                                double.parse(kesprice),
                                            2)
                                        .toString();

                                    totalsell = dp(
                                            (double.parse(totalsells) +
                                                    double.parse(feesc)) *
                                                double.parse(kesprice),
                                            2)
                                        .toString();
                                    print("ttttkes$totalOne");
                                    feeController.text = feess.toString();
                                  });
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    CustomText(
                                        label: double.parse(sellList[index][0])
                                            .toStringAsFixed(3),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5.sp,
                                        fontColour: Colors.red),
                                    CustomText(
                                        label: double.parse(sellList[index][1])
                                            .toStringAsFixed(3),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5.sp,
                                        fontColour: Colors.red),
                                  ],
                                ),
                              );
                            })
                        : ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                controller: _controller,
                                shrinkWrap: true,
                                itemCount: sellNonTradeList.isNotEmpty
                                    ? sellNonTradeList.length
                                    : 0,
                                itemBuilder: (BuildContext context, int index) {
                                  String as =
                                      sellNonTradeList[index].price.toString();
                                  print("selll4444$as");
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isBuy = false;
                                        isSell = true;
                                        priceController = TextEditingController(
                                            text: sellNonTradeList[index]
                                                .price
                                                .toString());
                                        marketAmountController =
                                            TextEditingController(
                                                text: sellNonTradeList[index]
                                                    .total
                                                    .toString());
                                        amountController =
                                            TextEditingController(
                                                text: sellNonTradeList[index]
                                                    .total
                                                    .toString());
                                        price = priceController.text;
                                        amount = amountController.text;
                                        marketAmount =
                                            marketAmountController.text;
                                        totals = dp(
                                                double.parse(price) *
                                                    double.parse(amount),
                                                4)
                                            .toString();
                                        totalController.text =
                                            totals.toString();
                                        print("tttt$totals");
                                        totalsells = dp(
                                                double.parse(price) *
                                                    double.parse(amount),
                                                4)
                                            .toString();
                                        totalController.text =
                                            totalsells.toString();
                                        feec = dp(
                                                double.parse(totals) *
                                                    (double.parse(feess) / 100),
                                                2)
                                            .toString();
                                        feesc = dp(
                                                double.parse(totals) *
                                                    (double.parse(feessell) /
                                                        100),
                                                2)
                                            .toString();
                                        print("pssss$feec");
                                        print("kesss$kesprice");
                                        totalOne = dp(
                                                (double.parse(totals) +
                                                        double.parse(feec)) *
                                                    double.parse(kesprice),
                                                2)
                                            .toString();

                                        totalsell = dp(
                                                (double.parse(totalsells) +
                                                        double.parse(feesc)) *
                                                    double.parse(kesprice),
                                                2)
                                            .toString();
                                        print("ttttkes$totalOne");
                                        feeController.text = feess.toString();
                                      });
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        CustomText(
                                            label: sellNonTradeList[index]
                                                .price
                                                .toString(),
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14.5.sp,
                                            fontColour: Colors.green),
                                        CustomText(
                                            label: sellNonTradeList[index]
                                                .total
                                                .toString(),
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14.5.sp,
                                            fontColour: Colors.green),
                                      ],
                                    ),
                                  );
                                }),
                  )
                ],
              ),
            ],
          );
  }

  double dp(double val, int places) {
    double mod = pow(10.0, places).toDouble();
    return ((val * mod).round().toDouble() / mod);
  }

  getOrderBookFromApi(String coinOne, String coinTwo) {
    setState(() {
      loading = true;
    });
    api.getOrderBook(coinOne, coinTwo).then((OrderBookData res) {
      setState(() {
        // OrderBookData has response with buy/sell; tradeList expects CompletedOrder format
        tradeList = [];
        balanceFee = res.response?.currentPrice?.toString() ?? '0';
        print("Balance Fee ------>$balanceFee");
      });
    }).catchError((Object error) {
      print("Error---=====$error");
      setState(() {
        loading = false;
      });
    });
  }

  getOrderBookNonLiquidityApi(String coinPair, String coinTwo) async {
    setState(() {
      loading = true;
    });
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    String? userid = sharedPreferences.getString('userid');
    api
        .fetchNonLiqOrderData(coinPair, userid ?? '')
        .then((Getnonliqorderbookmodel res) {
      setState(() {
        final resp = res.response;
        if (resp != null) {
          liveBalanceTwo = resp.currentPrice?.toString() ?? '0';
          totalVolumeTwo = resp.volume?.toString() ?? '0';
          liveValueTwo = resp.pair ?? '';
          buyNonTradeList = resp.buy ?? [];
          sellNonTradeList = resp.sell ?? [];
          openNonTradeList = []; // NonLiqResponse has no openOrders
        }
        if (buyNonTradeList.isNotEmpty) {
          print(buyNonTradeList.first.price.toString());
        }
        loading = false;
      });
    }).catchError((Object error) {
      print("Error=====$error");
      setState(() {
        loading = false;
      });
    });
  }

  ///Alert Box
  showSuccessAlertDialog(String title, String message) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.sp)),
            ),
            insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.sp),
                color: AppAllColours.backgroundColor,
              ),
              height: 20.h,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.all(12.sp),
                    child: Align(
                      alignment: Alignment.center,
                      child: CustomText(
                        label: title,
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        fontColour: AppAllColours.text,
                      ),
                    ),
                  ),
                  Divider(
                    color: AppAllColours.blackLine,
                    thickness: 2.sp,
                  ),
                  Padding(
                    padding: EdgeInsets.all(15.sp),
                    child: Align(
                      alignment: Alignment.center,
                      child: CustomText(
                        label: message,
                        fontWeight: FontWeight.normal,
                        fontSize: 16.sp,
                        fontColour: AppAllColours.text,
                      ),
                    ),
                  ),
                  SizedBox(height: 15.sp),
                  Padding(
                    padding: EdgeInsets.only(left: 15.sp, right: 15.sp),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            Navigator.of(context).pop(true);
                          },
                          child: Container(
                            height: 4.h,
                            width: 25.w,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12.sp)),
                              border: Border.all(
                                color: AppAllColours.text,
                                width: 5.sp,
                              ),
                            ),
                            child: Align(
                              alignment: Alignment.center,
                              child: CustomText(
                                label: "Ok",
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                fontColour: AppAllColours.text,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  Future<void> marketPercentageCalculationFunction(double percentage) async {
    if (isBuy == true) {
      setState(() {
        totalController.text =
            ((double.parse(liveBalance.toString()) / 100) * percentage)
                .toString();
        amountController.text = ((double.parse(totalController.text)) /
                double.parse(priceController.text))
            .toString();
      });
    } else {
      setState(() {
        totalController.text =
            ((double.parse(liveBalance.toString()) / 100) * percentage)
                .toString();
        amountController.text = ((double.parse(totalController.text)) /
                double.parse(priceController.text))
            .toString();
      });
    }
  }

  Future<void> limitPercentageCalculationFunction(double percentage) async {
    if (isBuy == true) {
      setState(() {
        totalController.text =
            ((double.parse(liveBalance.toString()) / 100) * percentage)
                .toString();
        amountController.text = ((double.parse(totalController.text)) /
                double.parse(priceController.text))
            .toString();
      });
    } else {
      setState(() {
        totalController.text =
            ((double.parse(liveBalance.toString()) / 100) * percentage)
                .toString();

        totalsell =
            (double.parse(totalController.text) * double.parse(kesprice))
                .toString();
      });
    }
  }

  ///Coinlist
  getCoinData() {
    api.fetchLiveData().then((Live res) {
      if (res.status == true && res.response != null && res.response!.isNotEmpty) {
        if (mounted) {
          final marketData = res.response!;
          setState(() {
            coinList = marketData;
            marketlist = marketData[0];
          });
          if (widget.pair == '') {
            setState(() {
              marketlist = marketData[0];
              coinList = marketData;
              feess = (coinList.first.buyTradeFee ?? '0').toString();
              feessell = (coinList.first.sellTradeFee ?? '0').toString();
              print("Fees==>$feess");
              coinOne = coinList[0].coinone.toString();
              coinImg = coinList[0].image.toString();
              coinId = coinList[0].id.toString();
              coinTwo = coinList[0].cointwo.toString();
              pairId = coinList[0].type.toString();
              coinValue = coinList[0].the24Hrchange.toString();
              coinPrice = coinList[0].lastPrice.toString();
              socketCall();
              getOrderBookFromApi(coinOne, coinTwo);
              print("liqui$pairId");
              for (var i = 0; i < coinList.length; i++) {
                var coin1 = coinList[i].coinone.toString();
                var coin2 = coinList[i].cointwo.toString();
                // ignore: unused_local_variable
                var pair = '$coin1/$coin2';
              }
              a = [];
              b = [];
            });
          } else {
            for (var data in coinList) {
              if ((data.coinone ?? '') == widget.pair) {
                setState(() {
                  // marketlist = coinList[index];
                  print(
                      "market is ==>${marketlist.coinone}${marketlist.cointwo}");
                  pairId = data.lastPrice.toString();
                  coinOne = data.coinone ?? '';
                  coinTwo = data.cointwo ?? '';
                  coinValue = data.the24Hrchange.toString();
                  coinPrice = data.lastPrice.toString();
                  coinImg = data.image.toString();
                  feess = (data.buyTradeFee ?? '0').toString();
                  feessell = (data.sellTradeFee ?? '0').toString();
                  print("atttttt$feessell");
                  type = data.type.toString();
                  balanceFee = (data.minPriceMovement ?? '0').toString();
                  socketCall();
                  priceController = TextEditingController(text: "");
                  amountController = TextEditingController(text: "");
                  marketAmountController = TextEditingController(text: "");
                  totalController = TextEditingController(text: "");
                  totalOne = "";
                  fee = "";
                  totals = "";
                  feec = "";
                  totalController = TextEditingController(text: "");
                  totalsell = "";
                  totalsells = "";
                  fee = "";
                  feesc = (data.sellTradeFee ?? '0').toString();
                  totalController = TextEditingController(text: "");
                  totalsell = "";
                  totalsells = "";
                  fee = "";
                  feesc = "";
                  socketCall();
                  getOrderBookFromApi(coinOne, coinTwo);
                  if (double.parse(balanceFee.toString()) == 0) {
                    setState(() {
                      feeValue = true;
                    });
                  } else {
                    setState(() {
                      feeValue = false;
                    });
                  }
                  print("${balanceFee}mith");
                  print("${coinOne}kmith");
                  print("${feeValue}smith");

                  loading = true;
                  offset = '0';

                  buyList.clear();

                  coinPair = "$coinOne" "_$coinTwo";

                  a = [];
                  b = [];
                  binanceWebIOSocketManager.sink.close();
                  binanceWebIOSocketManager.sink.close();

                  var jsonData =
                      '{ "market" : "$coinPair", "mobile" : "true" }';
                  print(jsonData);
                });
                socketCall();
              }
            }
          }
        }
      } else {
        if (mounted) {
          setState(() {
            loading = false;
          });
        }
      }
    }).catchError((Object error) {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
      print(error.toString());
    });
  }

  socketCall() {
    binance = true;
    // Unified socket logic
    binanceWebIOSocketManager =
        IOWebSocketChannel.connect('wss://stream.binance.com:9443/ws');
    listerBinanceSocket();
    loading = true;
    chatTicker();
    chat();
  }

  listerBinanceSocket() {
    String c = coinOne.toLowerCase();
    String ca = coinTwo.toLowerCase();
    var jsonData =
        '{"method": "SUBSCRIBE","params": ["$c$ca@depth@1000ms"],"id": 1}';
    print('Android $jsonData');

    binanceWebIOSocketManager.sink.add(jsonData);
    binanceWebIOSocketManager.stream.listen((dynamic message) {
      if (message != null) {
        loading = false;
        bookVisible = true;
        Map<String, dynamic> userMap = Map<String, dynamic>.from(jsonDecode(message) as Map);
        if (userMap["result"] == null && userMap["e"].toString() != "") {
          var user = SocketData.fromJson(userMap);
          List<List<String>> sample = user.a ?? [];
          if (a.length > 10) {
            a.removeRange(0, a.length);
          }
          for (int index = 0; index < sample.length; index++) {
            String as = sample[index].toString();
            String amountValue =
                as.split(" ")[1].toString().replaceAll("]", " ");
            if (double.parse(amountValue) > 0) {
              a.insert(0, sample[index]);
              print("v111$a");
            }
          }

          List<List<String>> sampleSell = user.b ?? [];
          if (b.length > 10) {
            b.removeRange(0, b.length);
          }
          for (int index = 0; index < sampleSell.length; index++) {
            String as = sampleSell[index].toString();
            String amountValue =
                as.split(" ")[1].toString().replaceAll("]", " ");
            if (double.parse(amountValue) > 0) {
              b.insert(0, sampleSell[index]);
              print("v222$a");
            }
          }
        }
        if (mounted) {
          setState(() {});
        }
      } else {
        setState(() {
          loading = false;
          bookVisible = true;
        });
      }
    });
  }

  void chat() async {
    setState(() {
      loading = false;
    });
    String c = coinOne.toLowerCase();
    String ca = coinTwo.toLowerCase();
    chatSocket.sink.close();

    chatSocket =
        WebSocketChannel.connect(Uri.parse('wss://stream.binance.com:9443/ws'));
    var params =
        '{"method": "SUBSCRIBE","params": ["$c$ca@depth@1000ms"],"id":1}';
    print("chat555$params");
    chatSocket.sink.add(params);
    chatSocket.stream.listen((chatevent) {
      setState(() {
        if (chatevent != null) {
          buyList.clear();
          sellList.clear();
          final BinanceOrderbookModel dataModel =
              BinanceOrderbookModel.fromJson(jsonDecode(chatevent as String));

          buyList.addAll(dataModel.a ?? []);
          sellList.addAll(dataModel.b ?? []);

          loading = false;
        } else {
          chatSocket.sink.close();
        }
      });
    });
  }

  void chatTicker() async {
    setState(() {
      loading = false;
    });
    String c = coinOne.toLowerCase();
    String ca = coinTwo.toLowerCase();
    chatTickerSocket.sink.close();
    loading = false;
    chatTickerSocket =
        WebSocketChannel.connect(Uri.parse('wss://stream.binance.com:9443/ws'));
    var params = '{"method": "SUBSCRIBE","params": ["$c$ca@ticker"],"id":1}';
    print("chat555$params");
    chatTickerSocket.sink.add(params);
    chatTickerSocket.stream.listen((chatevent) {
      if (chatevent != null) {
        final TickerSocket dataModel =
            TickerSocket.fromJson(jsonDecode(chatevent as String));
        liveBalance = dataModel.tickerSocketC.toString();
        liveValue = dataModel.p.toString();
        totalVolume = dataModel.v.toString();
        if (marketAmountController.text.isNotEmpty) {
          print("fee1$feec");
          print("fee2$kesprice");
          totalOne = (((double.parse(liveBalance.toString()) *
                          double.parse(marketAmountController.text)) +
                      double.parse(feec.toString())) *
                  double.parse(kesprice.toString()))
              .toString();
        }
      } else {
        chatTickerSocket.sink.close();
      }
    });
  }

  buyTradeCancel(String tid) {
    api.buyTradeCancel(tid).then((CancelOrder res) {
      loading = false;
      setState(() {
        if (res.status == true) {
          loading = true;
          showSuccessAlertDialog('cryptoandcoapp', "Trade Order Cancelled");
        } else {
          loadMore = true;
          showSuccessAlertDialog('Alert', res.message.toString());
        }
      });
      print(" ${res.response?.length ?? 0}");
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }
}
