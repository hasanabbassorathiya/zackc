// ignore_for_file: file_names, must_be_immutable, non_constant_identifier_names, prefer_typing_uninitialized_variables, avoid_print, prefer_collection_literals, unrelated_type_equality_checks, avoid_function_literals_in_foreach_calls, prefer_interpolation_to_compose_strings

import 'dart:async';
import 'dart:convert';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/New_Modules/before_login/login_display_page.dart';
import 'package:cryptoandcoapp/api/model/Market_list_data.dart';
import 'package:cryptoandcoapp/api/model/tickersocket.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/New_Modules/Home_Pages/Tradenew.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/live_data.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class BothDashboardView extends StatefulWidget {
  void Function(int, String, bool, String, bool) changePage;
  final bool login;

  BothDashboardView({super.key, required this.changePage, required this.login});

  @override
  BothDashboardViewState createState() => BothDashboardViewState();
}

class BothDashboardViewState extends State<BothDashboardView>
    with SingleTickerProviderStateMixin {
  ApiUtils api = ApiUtils();
  bool loading = false;
  String liveBalance = "0";
  String liveValue = "";
  String coin1 = "";
  String coin2 = "";
  String mobileType = "";
  late InAppWebViewController webViewController;

  late String offset;
  List<Marketlist> liveDataVal = [];
  WebSocketChannel? chatTicketSocket;
  // WebsocketManager binanceWebSocketManager = WebsocketManager('wss://stream.binance.com:9443/ws'); // Deprecated
  IOWebSocketChannel binanceWebIOSocketManager =
      IOWebSocketChannel.connect('wss://stream.binance.com:9443/ws');
  late StreamController streamController;
  final ScrollController _scrollController = ScrollController();
  late List<LiveMarketPrice> marketDataVal;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).whenComplete(() {
      loading = true;
      print(widget.login);
      marketDataVal = [];
      getMarketList();
      streamController = StreamController.broadcast();
      offset = '0';
    });
  }

  @override
  void dispose() {
    // binanceWebSocketManager.close();
    binanceWebIOSocketManager.sink.close();
    if (mobileType != "Ios") {
      chatTicketSocket?.sink.close();
      streamController.sink.close();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  padding: EdgeInsets.all(15.sp),
                  child: HomeUI(context),
                ),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  HomeUI(context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(15.sp),
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.all(Radius.circular(20.sp)), // More rounded
            gradient: AppAllColours.darkCardGradient, // Gradient Background
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                // Wrap in Expanded to avoid overflow
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: CustomText(
                          label: "Exchange your Crypto \nassets in secured way",
                          fontWeight: FontWeight.w700, // Bolder
                          fontSize: 18.sp, // Slightly larger
                          fontColour: AppAllColours
                              .whiteText, // Better contrast on gradient
                        ),
                      ),
                      SizedBox(
                        height: 15.sp,
                      ),
                      widget.login
                          ? CustomSmallSizeButton(
                              width: 40.w,
                              color: AppAllColours.buttonBg,
                              label: "Start Trade >",
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (ctx) =>
                                        const LoginDisplayPage()));
                              },
                            )
                          : CustomSmallSizeButton(
                              width: 40.w,
                              color: AppAllColours.buttonBg,
                              label: "Start Trade >",
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (ctx) =>
                                        PreTradeScreen(tap: true)));
                              },
                            ),
                      SizedBox(
                        height: 1.h,
                      ),
                    ]),
              ),
              // ignore: extra_positional_arguments_could_be_named
              SvgPicture.asset(
                AppBeforeLoginImages.dashboardTopIcon,
                height: 12.h,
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
            label: 'Markets',
            fontWeight: FontWeight.w600,
            fontSize: 17.sp,
            fontColour: AppAllColours.text,
          ),
        ),
        SizedBox(
          height: 15.sp,
        ),
        Container(
          decoration: BoxDecoration(
            color: AppAllColours.container,
            borderRadius: BorderRadius.circular(20.sp), // More rounded
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(15.sp),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      label: 'Name',
                      fontWeight: FontWeight.w400,
                      fontSize: 16.5.sp,
                      fontColour: AppAllColours.hintText,
                    ),
                    CustomText(
                      label: "Last Price",
                      fontWeight: FontWeight.w400,
                      fontSize: 16.5.sp,
                      fontColour: AppAllColours.hintText,
                    ),
                    CustomText(
                      label: "24h Change",
                      fontWeight: FontWeight.w400,
                      fontSize: 16.5.sp,
                      fontColour: AppAllColours.hintText,
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                height: 4.sp,
                color: AppAllColours.hintText,
              ),
              liveDataVal.isEmpty
                  ? Container()
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: liveDataVal.length,
                      controller: _scrollController,
                      itemBuilder: (BuildContext context, int index) {
                        return StreamBuilder(
                          stream: streamController.stream,
                          builder: (context, snap) {
                            if (snap.hasData) {
                              final data = jsonDecode(snap.data as String)
                                  as Map<String, dynamic>;
                              if (data.isNotEmpty && data.containsKey('s')) {
                                if (data['s'] ==
                                    liveDataVal[index].coinone.toString() +
                                        liveDataVal[index].cointwo.toString()) {
                                  liveDataVal[index].lastPrice =
                                      data['c'].toString();
                                  liveDataVal[index].the24Hrchange =
                                      data['P'].toString();
                                }
                              }
                            }
                            return Container(
                              padding: EdgeInsets.all(15.sp),
                              margin: EdgeInsets.only(
                                  bottom: 10.sp), // Spacing between items
                              decoration: BoxDecoration(
                                color: AppAllColours.container,
                                borderRadius: BorderRadius.circular(16.sp),
                                border: Border.all(
                                    color: AppAllColours.containerLight,
                                    width: 1), // Subtle border
                              ),
                              child: SingleChildScrollView(
                                physics: const NeverScrollableScrollPhysics(),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        Image.network(
                                          liveDataVal[index].image.toString(),
                                          height: 16.5.sp,
                                        ),
                                        SizedBox(width: 10.sp),
                                        CustomText(
                                          label:
                                              "${liveDataVal[index].coinone}/${liveDataVal[index].cointwo}",
                                          fontWeight: FontWeight.w400,
                                          fontSize: 15.sp,
                                          fontColour: AppAllColours.text,
                                        ),
                                      ],
                                    ),
                                    CustomText(
                                      label: double.parse(liveDataVal[index]
                                              .lastPrice
                                              .toString())
                                          .toStringAsFixed(3),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15.5.sp,
                                      fontColour: AppAllColours.text,
                                      align: TextAlign.start,
                                    ),
                                    Container(
                                      padding: EdgeInsets.only(
                                          left: 5.sp, right: 5.sp),
                                      height: 3.5.h,
                                      width: 18.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8.sp)),
                                        color: liveDataVal[index]
                                                .the24Hrchange
                                                .toString()
                                                .contains('-')
                                            ? AppAllColours.red.withOpacity(
                                                0.2) // Softer background
                                            : AppAllColours.green.withOpacity(
                                                0.2), // Softer background
                                      ),
                                      child: Center(
                                          child: CustomText(
                                        label: liveDataVal[index]
                                                .the24Hrchange
                                                .toString() +
                                            r'%',
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15.5.sp,
                                        fontColour: liveDataVal[index]
                                                .the24Hrchange
                                                .toString()
                                                .contains('-')
                                            ? AppAllColours.red
                                            : AppAllColours
                                                .green, // Colored text instead of white
                                        align: TextAlign.start,
                                      )),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ],
          ),
        ),
      ],
    );
  }

  getMarketList() {
    api.fetchLiveData().then((Live res) {
      setState(() {
        loading = false;
        liveDataVal = res.response ?? [];
        print(liveDataVal.toString());
        List<String> pairId = [];
        for (var data in liveDataVal) {
          if (liveDataVal.isNotEmpty) {
            coin1 = liveDataVal[0].coinone ?? '';
            coin2 = liveDataVal[0].cointwo ?? '';
          }
          final c1 = (data.coinone ?? data.pair?.split("/").first ?? '')
              .toString()
              .toLowerCase();
          final c2 = (data.cointwo ?? data.pair?.split("/").last ?? '')
              .toString()
              .toLowerCase();
          pairId.add('"$c1$c2@ticker"');
        }
        if (pairId.isNotEmpty) chatTicket(pairId.join(","));
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

  void chatTicket(String coin) async {
    setState(() {
      loading = false;
    });
    chatTicketSocket?.sink.close();
    loading = false;
    final socket =
        WebSocketChannel.connect(Uri.parse('wss://stream.binance.com:9443/ws'));
    chatTicketSocket = socket;
    var params = '{"method": "SUBSCRIBE","params":  [$coin],"id":1}';
    print("DashBoardParams$params");
    socket.sink.add(params);
    socket.stream.listen((chatevent) {
      if (chatevent != null) {
        final TickerSocket dataModel =
            TickerSocket.fromJson(jsonDecode(chatevent as String));
        liveBalance = dataModel.tickerSocketC.toString();
        liveValue = dataModel.p.toString();
        if (!streamController.isClosed) {
          streamController.sink.add(chatevent);
        }
      } else {
        socket.sink.close();
      }
    });
  }
}
