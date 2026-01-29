// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:convert';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/Market_list_data.dart';
import 'package:cryptoandcoapp/api/model/live_data.dart';
import 'package:cryptoandcoapp/api/model/tickersocket.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
class MarketViewBeforeLoginState extends StatefulWidget {
  final void Function(int, String, bool, String, bool) changePage;

  const MarketViewBeforeLoginState({
    super.key,
    required this.changePage,
  });

  @override
  State<MarketViewBeforeLoginState> createState() =>
      _MarketViewBeforeLoginStateState();
}

class _MarketViewBeforeLoginStateState
    extends State<MarketViewBeforeLoginState> {
  ApiUtils api = ApiUtils();
  bool loading = false;
  late WebSocketChannel chatTickerSocket;
  // WebsocketManager binanceWebSocketManager = WebsocketManager('wss://stream.binance.com:9443/ws'); // Deprecated
  IOWebSocketChannel binanceWebIOSocketManager =
      IOWebSocketChannel.connect('wss://stream.binance.com:9443/ws');
  String mobileType = "";
  String liveBalance = "";
  String liveValue = "";
  late String offset;
  late StreamController streamController;
  late List<LiveMarketPrice> marketDataVal;
  late String coin1;
  late String coin2;
  List<Marketlist> liveDataVal = [];
  late AppLifecycleState lifecycleState;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      loading = true;
      marketDataVal = [];
      getMarketList();
      streamController = StreamController.broadcast();
      offset = '0';
    });
    super.initState();
  }

  @override
  void dispose() {
    // binanceWebSocketManager.close();
    binanceWebIOSocketManager.sink.close();
    if (mobileType == "Ios") {
    } else {
      chatTickerSocket.sink.close();
      streamController.sink.close();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing: loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: marketUI(),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    ));
  }

  marketUI() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: liveDataVal.length,
      controller: _scrollController,
      itemBuilder: (BuildContext context, int index) {
        return StreamBuilder(
          stream: streamController.stream,
          builder: (context, snap) {
            if (snap.hasData) {
              final data =
                  jsonDecode(snap.data as String) as Map<String, dynamic>;
              if (data.isNotEmpty && data.containsKey('s')) {
                if (data['s'] ==
                    liveDataVal[index].coinone.toString() +
                        liveDataVal[index].cointwo.toString()) {
                  liveDataVal[index].lastPrice = data['c'].toString();
                  liveDataVal[index].the24Hrchange = data['P'].toString();
                }
              }
            }
            return Padding(
              padding: EdgeInsets.only(bottom: 10.sp),
              child: Container(
                padding: EdgeInsets.all(15.sp),
                decoration: BoxDecoration(
                  color: index.isEven
                      ? AppAllColours.container
                      : Colors.transparent,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 5.h,
                          width: 10.w,
                          padding: EdgeInsets.all(10.sp),
                          decoration: BoxDecoration(
                            color: index.isEven
                                ? AppAllColours.backgroundColor
                                : AppAllColours.container,
                            borderRadius: BorderRadius.circular(10.sp),
                            border: Border.all(
                                color: AppAllColours.blackLine, width: 1.sp),
                          ),
                          child: Image.network(
                            liveDataVal[index].image.toString(),
                            width: 22.sp,
                            height: 22.sp,
                          ),
                        ),
                        SizedBox(
                          width: 15.sp,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              label: liveDataVal[index].coinone.toString(),
                              fontWeight: FontWeight.w800,
                              fontSize: 16.sp,
                              fontColour: AppAllColours.text,
                            ),
                            SizedBox(
                              height: 5.sp,
                            ),
                            CustomText(
                              label:
                                  "${liveDataVal[index].coinone} / ${liveDataVal[index].cointwo}",
                              fontWeight: FontWeight.w700,
                              fontSize: 15.5.sp,
                              fontColour: AppAllColours.hintText,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CustomText(
                          label: double.parse(
                                  liveDataVal[index].lastPrice.toString())
                              .toStringAsFixed(3),
                          fontWeight: FontWeight.w800,
                          fontSize: 16.sp,
                          fontColour: AppAllColours.text,
                        ),
                        SizedBox(
                          height: 5.sp,
                        ),
                        CustomText(
                          label: liveDataVal[index].the24Hrchange.toString() +
                              r'%',
                          fontWeight: FontWeight.w800,
                          fontSize: 16.sp,
                          fontColour: liveDataVal[index]
                                  .the24Hrchange
                                  .toString()
                                  .contains('-')
                              ? Colors.red
                              : Colors.green,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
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
          coin1 = liveDataVal[0].coinone ?? '';
          coin2 = liveDataVal[0].cointwo ?? '';
          pairId.add(
              '"${(data.coinone ?? '').toLowerCase()}${(data.cointwo ?? '').toLowerCase()}@ticker"');
        }
        chatTicker(pairId.join(","));
      });
    }).catchError((Object error) => print(error.toString()));
  }

  void chatTicker(String coin) async {
    setState(() {
      loading = false;
    });
    chatTickerSocket.sink.close();
    loading = false;
    chatTickerSocket =
        WebSocketChannel.connect(Uri.parse('wss://stream.binance.com:9443/ws'));
    var params = '{"method": "SUBSCRIBE","params":  [$coin],"id":1}';
    print("chat555$params");
    chatTickerSocket.sink.add(params);
    chatTickerSocket.stream.listen((chatevent) {
      if (chatevent != null) {
        final TickerSocket dataModel =
            TickerSocket.fromJson(jsonDecode(chatevent as String));
        liveBalance = dataModel.tickerSocketC.toString();
        liveValue = dataModel.p.toString();
        if (streamController.isClosed == false) {
          streamController.sink.add(chatevent);
        }
      } else {
        chatTickerSocket.sink.close();
      }
    });
  }
}
