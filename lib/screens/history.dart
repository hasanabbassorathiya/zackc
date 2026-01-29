// ignore_for_file: avoid_print, non_constant_identifier_names, prefer_const_constructors

import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/Deposit_History.dart';
import 'package:cryptoandcoapp/api/model/Withdraw_History.dart';
import 'package:cryptoandcoapp/api/model/cancel_trade%20model.dart';
import 'package:cryptoandcoapp/api/model/depositcoinhistory.dart';
import 'package:cryptoandcoapp/api/model/live_data.dart';
import 'package:cryptoandcoapp/api/model/tradehistorylistdata.dart';
import 'package:cryptoandcoapp/custom/colors.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/custom/custom_widget.dart';
import 'package:cryptoandcoapp/custom/custombuttons.dart';
import 'package:cryptoandcoapp/custom/loadmore_widget.dart';
import 'package:cryptoandcoapp/widgets/darkcolor.dart';
import 'package:cryptoandcoapp/widgets/lightcolor.dart';
import 'package:cryptoandcoapp/widgets/theme_model.dart';
import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../api/model/TradeHistorydataModell.dart';
import '../api/model/WalletBalance.dart';
import '../api/model/depositfiatModel.dart';
import '../api/model/depositcoinhistory.dart';
import '../api/model/openhistoryModel.dart';
import '../api/model/Withdraw_History.dart';
import '../api/model/orderHistory.dart';
import '../api/model/searchHistory.dart';

class History extends StatefulWidget {
  const History({super.key});


  @override
  State<StatefulWidget> createState() {
    return HistoryState();
  }


}

class HistoryState extends State<History> with SingleTickerProviderStateMixin {

  List<WithdrawHistoryResponse> withHistoryList = [];
  List<WithdrawHistoryResponse> withHistorycoinList = [];
  List<OpenHistoryResponse> opencoinList = [];
  List<OrderHistoryResponse> ordercoinList = [];
  List<TradeHistoryDataResponse> tradecoinList = [];
  List<SearchResponseList> tradecoinsearchList = [];
  List<SearchResponseList> ordercoinsearchList = [];
  List<DepositHistoryData> historyList = [];
  List<DepositCoinResponse> historycoinList = [];
  List<FiatDepositResponse> historyfiatList = [];
  List<TradeBuyHistroyData> tradeList = [];
  List<TradeBuyHistroyData> sellTradeList = [];
  bool loadMore = true;
  bool depositui = true;
  bool withdrawui =   false;
  bool openui = false;
  bool orderui = false;
  bool tradeui = false;
  bool hcoin = true;
  bool hwcoin = true;
  bool hfiat = false;
  bool hwfiat = false;
  List<Marketlist> coinList;
  List<WalletResponse> coinAllList = [];
  List<String> removeDupe;
  List<String> historyCoinDropValues;
  List<String> coinDropValues;
  String profileImage = '';
  List<String> orderDropValues = ["Buy", "Sell"];
  String orderType, coinType, coinTwo = "BTC", coinPair, order, historyCoinType;
  ApiUtils api = ApiUtils();
  bool loading = false;
  bool filtericon = false;
  bool marketEnable = false;
  bool searchhy = false;
  String limit = '10';
  String offset = '0';
  late ThemeModel viewModel;
  dynamic activeTab = "";
  String tid;
  String coinOne = '';
  String coinName = '';
  bool view = false;
  List<String> idtypeValues = [
    "Deposit History",
    "Withdraw History",
    "Open Order",
    "Order History",
    "Trade History",
  ];
  TextEditingController editingControllerIdtype = TextEditingController();
  final ScrollController scrollListController = ScrollController();

  @override
  void initState() {
    super.initState();
    loading = true;
    depositui = true;
    searchhy = false;
    tradeList = [];
    sellTradeList = [];
    coinList = [];
    coinAllList = [];
    coinDropValues = [];
    orderType = orderDropValues.first;
    historyList = [];
    historycoinList = [];
    withHistoryList = [];
    removeDupe = [];
    historyCoinDropValues = [];
    getHistory("deposit", "BTC", );
    getHistory2("withdraw", "ETH", );
    getCoinData();
    getTradeData();
    // getTradeData();
  }


  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
          statusBarColor:DarkColor.app_background,
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light),
    );

    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeModel())],
      child: Consumer<ThemeModel>(
        builder: (context, model1, _) {
          //loginModel = model;
          viewModel = model1;
          return   SafeArea(
              child: Scaffold(
                  appBar: PreferredSize(
                    preferredSize: Size.fromHeight(15.h),
                    child: Container(
                      height: 10.h,
                      decoration: BoxDecoration(
                        color:  model1.isDark ? LightColor.app_background : DarkColor.app_background,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(12.sp),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    icon:SvgPicture.asset('assets/basic/back.svg', height: 22.sp,)
                                ),
                                Text(
                                  "History",
                                  style:  GoogleFonts.lexendDeca(
                                      fontWeight: FontWeight.bold,
                                      color:AppColors.underline,
                                      fontSize: 18.sp),
                                ),
                                filtericon ?  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        showTicket(model1); //csk
                                      });
                                    },
                                    icon:SvgPicture.asset('assets/basic/filter.svg',
                                      height: 30.sp,
                                    )
                                )
                                : SizedBox(width: 10.0,)
                                ,
                               ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  backgroundColor:DarkColor.app_background,
                  body: Stack(
                    children: <Widget>[
                      AbsorbPointer(
                        absorbing: loading,
                        child: Opacity(
                          opacity: loading ? 0.5 : 1.0,
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            child: Padding(
                              padding: EdgeInsets.all(15.sp),
                              child: HistorytUI(model1),
                            ),
                          ),
                        ),
                      ),
                      CustomLoader(isloading: loading)
                    ],
                  ),));
         },
      ),
    );
  }


  HistorytUI(model1){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            showIdTypeList(model1);
          },
          child: AbsorbPointer(
            child: TextFormField(
              enableInteractiveSelection: true,
              textInputAction: TextInputAction.done,
              controller: editingControllerIdtype,
              style: GoogleFonts.lexendDeca(
                fontSize: 16.sp,
                color: DarkColor.white,
              ),
              cursorColor:  DarkColor.white,
              validator: (value) {
                return null;
              },
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.arrow_drop_down,
                color: AppColors.underline,
                  size: 20.sp,
                ),
                  filled: true,
                  fillColor: DarkColor.filltext,
                  hintText:
                  "Deposit History",
                  hintStyle: GoogleFonts.lexendDeca(
                    fontSize: 15.sp,
                    color: AppColors.underline,
                  ),
                  border: const OutlineInputBorder(
                    // width: 0.0 produces a thin "hairline" border
                    borderRadius: BorderRadius.all(Radius.circular(15.0)),
                    borderSide: BorderSide.none,
                  ),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 17.sp)),
            ),
          ),
        ),
        SizedBox(
          height: 20.sp,
        ),
        Visibility(
          visible: depositui,
          child:  depositUI(model1),),
        Visibility(
          visible: withdrawui,
          child:  withdrawUI(model1),),
     //   buyUI(model1)
        Visibility(
          visible: openui,
          child:  buyUI(model1),),
        Visibility(
          visible: orderui,
          child:  orderUI(model1),),
        Visibility(
          visible: tradeui,
          child:  tradeUI(model1),),
       ],
    );
  }

  showIdTypeList(model1) {
    return showDialog(
        barrierDismissible: true,
        context: context,
        builder: (context) {
          return AlertDialog(
            contentPadding: EdgeInsets.all(0.sp),
            shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.all(Radius.circular(15.sp))), //this right here
            content: Container(
              decoration:  BoxDecoration(
                gradient:  LinearGradient(
                    colors: model1.isDark
                        ? [
                      LightColor.app_background1,
                      LightColor.app_background
                    ]
                        : [
                      DarkColor.app_background,
                      DarkColor.app_background,
                    ],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    stops: const [0.0, 1.0],
                    tileMode: TileMode.clamp),
              ),
              height: 45.h,
              width: MediaQuery.of(context).size.width,
              child: Padding(
                padding: EdgeInsets.only(left: 0.sp),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    _idtypeList(model1),
                  ],
                ),
              ),
            ),
          );
        }
    );
  }

  Widget _idtypeList(model1) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: idtypeValues.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Text(
            idtypeValues[index],
            style: TextStyle(
              color: AppColors.text1_color,
            ),
          ),
          onTap: () {
            setState(() {
              editingControllerIdtype =
                  TextEditingController(text: idtypeValues[index]);

              if( idtypeValues[index].toString() == "Deposit History"){
                setState(() {
                  filtericon = false;
                  depositui = true;
                  withdrawui = false;
                  openui = false;
                  orderui = false;
                  tradeui = false;
                  searchhy = false;
                });
                print("deposit");
                getHistory("deposit", "BTC", );
              }
              else if(idtypeValues[index].toString() == "Withdraw History"){
                print("withdraw");
                setState(() {
                  filtericon = false;
                  depositui = false;
                  withdrawui = true;
                  openui = false;
                  orderui = false;
                  tradeui = false;
                  searchhy = false;
                });
                getHistory2("withdraw",  "BTC", );
              }
              else if(idtypeValues[index].toString() == "Open Order"){
                print("trade");
                setState(() {
                  filtericon = true;
                  depositui = false;
                  withdrawui = false;
                  openui = true;
                  orderui = false;
                  tradeui = false;
                  searchhy = false;
                });
                getHistoryopen("","");
              }
              else if(idtypeValues[index].toString() == "Order History"){
                print("trade");
                setState(() {
                  filtericon = true;
                  depositui = false;
                  withdrawui = false;
                  openui = false;
                  orderui = true;
                  tradeui = false;
                  searchhy = false;
                });
                getorderHistory("","");
              }
              else if(idtypeValues[index].toString() == "Trade History"){
                print("trade");
                setState(() {
                  filtericon = true;
                  depositui = false;
                  withdrawui = false;
                  openui = false;
                  orderui = false;
                  tradeui = true;
                  searchhy = false;
                });
                gettradeHistory("","");
              }
            });

            Navigator.pop(context);
          },
        );
      },
    );
  }

  //csk

  showTicket(model1) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (context, setState) {
              return AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    side: BorderSide(color: DarkColor.white,width: 3.sp),
                  ),
                  backgroundColor: DarkColor.app_background,
                  contentPadding: EdgeInsets.zero,
                  title:Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(height: 20.sp,),
                      Text('Search History',
                        style: GoogleFonts.lexendDeca(
                          fontSize: 18.sp,
                          color: AppColors.text1_color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Align(
                          alignment: Alignment.topRight,
                          child: SvgPicture.asset('assets/others/close.svg',
                            color: AppColors.black,
                            height: 16.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 10.sp,
                      ),
                       Padding(
                         padding:  EdgeInsets.all(15.sp),
                         child: Column(
                           children: [
                             Container(
                                 height: 7.h,
                                 width: 100.w,
                                 decoration: BoxDecoration(
                                     color:  model1.isDark
                                         ? LightColor.white
                                         : DarkColor.filltext,
                                     borderRadius: const BorderRadius.all(Radius.circular(10.0))
                                 ),
                                 child: Padding(
                                   padding: EdgeInsets.only(left: 15.sp),
                                   child: DropdownButtonHideUnderline(
                                       child: DropdownButton(
                                         dropdownColor: model1.isDark
                                             ? LightColor.white
                                             : DarkColor.filltext,
                                         hint: Text(
                                           "Pair",
                                           style: GoogleFonts.lexendDeca(
                                             fontSize: 15.sp,
                                             color: model1.isDark
                                                 ? LightColor.black
                                                 : DarkColor.white,
                                           ),
                                         ),
                                         value: coinType,
                                         isDense: true,
                                         iconSize: 25.sp,
                                         onChanged: (String value) {
                                           print("kkkkkw$value");
                                           setState(() {
                                             coinType = value;
                                           });
                                           final split = coinType.split('/');
                                           final Map<int, String> values = {
                                             for (int i = 0; i < split.length; i++)
                                               i: split[i]
                                           };
                                           print("kkkkk$values");
                                           String c1 = values[0];
                                           String c2 = values[1];
                                           coinPair = "${c1}_$c2";
                                           print(coinPair.toString());
                                           tradeList.clear(); //print(coinPair);
                                           offset = '0';
                                           // getTradeHistory("buy");
                                           //  loading = true;
                                         },
                                         items: coinDropValues.map((value) {
                                           return DropdownMenuItem<String>(
                                             value: value,
                                             child: Text(
                                               value,
                                               style: GoogleFonts.lexendDeca(
                                                 fontSize: 15.sp,
                                                 color: model1.isDark
                                                     ? LightColor.black
                                                     : DarkColor.white,
                                               ),
                                             ),
                                           );
                                         }).toList(),
                                       )),
                                 )),
                             Padding(
                               padding: const EdgeInsets.only(left: 5.0,right: 5.0),
                               child: Container(
                                 margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                                 height: 2.sp,
                                 color: DarkColor.line,),
                             ),
                             Container(
                                 height: 7.h,
                                 width: 100.w,
                                 decoration: BoxDecoration(
                                     color:  model1.isDark
                                         ? LightColor.white
                                         : DarkColor.filltext,
                                     borderRadius: const BorderRadius.all(Radius.circular(10.0))
                                 ),
                                 child: Padding(
                                   padding: EdgeInsets.only(left: 15.sp),
                                   child: DropdownButtonHideUnderline(
                                       child: DropdownButton(
                                         dropdownColor: model1.isDark
                                             ? LightColor.white
                                             : DarkColor.filltext,
                                         hint: Text(
                                           "Sides",
                                           style: GoogleFonts.lexendDeca(
                                             fontSize: 15.sp,
                                             color: model1.isDark
                                                 ? LightColor.black
                                                 : DarkColor.white,
                                           ),
                                         ),
                                         value: orderType,
                                         isDense: true,
                                         iconSize: 25.sp,
                                         onChanged: (String newValue) {
                                           setState(() {
                                             orderType = newValue;
                                           });
                                           tradeList.clear();
                                           offset = '0';
                                           getTradeHistory(orderType);
                                           loading = true;
                                         },
                                         items: orderDropValues.map((value) {
                                           return DropdownMenuItem<String>(
                                             value: value,
                                             child: Text(
                                               value,
                                               style: GoogleFonts.lexendDeca(
                                                 fontSize: 15.sp,
                                                 color: model1.isDark
                                                     ? LightColor.black
                                                     : DarkColor.white,
                                               ),
                                             ),
                                           );
                                         }).toList(),
                                       )),
                                 )),
                             SizedBox(
                               height: 20.sp,),
                             tradeui ?
                             CustomLargeButton(
                               width:80.w ,
                               label: "Submit",
                               onTap: (){
                                 setState(() {
                                   Navigator.of(context).pop(true);
                                   //loading = true;
                                   searchhy = true;


                                   setState(() {
                                     loading = true;
                                     filtericon = true;
                                     depositui = false;
                                     withdrawui = false;
                                     openui = false;
                                     orderui = true;
                                     tradeui = false;
                                     searchhy = false;
                                     searchorderHistory(coinPair,orderType,model1);
                                   });

                                   //searchorderHistory

                                   // getTradeHistory(orderType);
                                 });
                               },
                               color: DarkColor.buttony,
                             ) :
                             CustomLargeButton(
                               width:80.w ,
                               label: "Submit",
                               onTap: (){
                                 setState(() {
                                   Navigator.of(context).pop(true);
                                   //loading = true;
                                   searchhy = true;


                                   setState(() {
                                     loading = true;
                                     filtericon = true;
                                     depositui = false;
                                     withdrawui = false;
                                     openui = false;
                                     orderui = false;
                                     tradeui = true;
                                     searchhy = false;
                                     searchHistory(coinPair,orderType,model1);
                                   });



                                   //searchorderHistory

                                  // getTradeHistory(orderType);
                                 });
                               },
                               color: DarkColor.buttony,
                             ),
                           ],
                         ),
                       ),
                       SizedBox(
                        height: 15.sp,
                      ),
                    ],
                  ),
                  );
            },
          );
        });
  }


  depositUI(model1) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints viewConstraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(child: pairSelectionUI(model1, "deposit")),
            SizedBox(
              height: 20.sp,
            ),
            Visibility(
              visible: hcoin,
              child: historycoinList.isNotEmpty
                  ? LoadMore(
                isFinish: loadMore,
                onLoadMore: _loadMore,
                child: ListView.builder(
                    shrinkWrap: true,
                    controller: scrollListController,
                    itemCount: historycoinList.length,
                    itemBuilder: (BuildContext context, int index) {
                      var date =
                      historycoinList[index].createdAt.toString();
                      dynamic status =
                      historycoinList[index].status.toString();
                      var amount =
                      historycoinList[index].deposit.toString();
                      //var image = historycoinList[index].proof.toString();

                      if (status == "0") {
                        status = "Pending";
                      } else if (status == "1") {
                        status = "Approved";
                      } else if (status == "2") {
                        status = "Rejected";
                      }
                      return Padding(
                        padding: EdgeInsets.all(12.sp),
                        child: Row(
                          children: [
                            Container(
                                decoration: BoxDecoration(
                                  color: DarkColor.red,
                                  borderRadius:
                                  BorderRadius.circular(
                                      10.sp),
                                ),
                                child: Padding(
                                    padding: EdgeInsets.all(12.sp),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          height: 10.sp,
                                        ),
                                        Text(
                                          'Url',
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 17.sp,
                                            fontWeight: FontWeight.bold,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.v,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10.sp,
                                        ),
                                        Text(
                                          historycoinList[index].url.toString(),
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 16.sp,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.white,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 15.sp,
                                        ),
                                        Text(
                                          'Deposit Amount',
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 17.sp,
                                            fontWeight: FontWeight.bold,

                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.v,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10.sp,
                                        ),
                                        Text(amount,
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 16.sp,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.white,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 15.sp,
                                        ),
                                        Text('Txn Id',
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 17.sp,
                                            fontWeight: FontWeight.bold,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.v,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10.sp,
                                        ),
                                        Text(historycoinList[index].txid.toString(),
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 16.sp,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.white,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 15.sp,
                                        ),
                                        Text('From Address ',
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 17.sp,
                                            fontWeight: FontWeight.bold,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.v,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10.sp,
                                        ),
                                        Text(historycoinList[index].sender.toString(),
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 16.sp,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.white,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 15.sp,
                                        ),
                                        Text('To Address  ',
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 17.sp,
                                            fontWeight: FontWeight.bold,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.v,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10.sp,
                                        ),
                                        Text(historycoinList[index].receiver.toString() ?? "-",
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 16.sp,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.white,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 15.sp,
                                        ),
                                        Text('Amount',
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 17.sp,
                                            fontWeight: FontWeight.bold,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.v,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10.sp,
                                        ),
                                        Text(historycoinList[index].deposit.toString(),
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 16.sp,
                                            color: model1.isDark
                                                ? LightColor.black
                                                : DarkColor.white,
                                          ),
                                        ),
                                        Divider(
                                          color: model1.isDark
                                              ? LightColor.textfieldborder
                                              : DarkColor.textfieldborder,
                                          height: 1.h,
                                          thickness: 4.sp,
                                        ),
                                        SizedBox(
                                          height: 15.sp,
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(date,
                                              style: GoogleFonts.lexendDeca(
                                                fontSize: 17.sp,
                                                fontWeight: FontWeight.bold,
                                                color: model1.isDark
                                                    ? LightColor.black
                                                    : DarkColor.v,
                                              ),
                                            ),
                                            Text(
                                              status.toString(),
                                              style: GoogleFonts.lexendDeca(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color:status=='Rejected'?Colors.red:Colors.green),
                                            ),
                                          ],
                                        ),
                                      ],
                                    )))
                          ],
                        ),
                      );
                    }),
              )
                  : Column(
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    'No Records Found',
                    style: TextStyle(
                        color:  DarkColor.white,
                        fontSize: 15.sp,
                        fontFamily: 'FontRegular'),
                  ),
                ],
              ),
            ),
            Visibility(
              visible: hfiat,
              child: historyfiatList.isNotEmpty
                  ? LoadMore(
                isFinish: loadMore,
                onLoadMore: _loadMore,
                child: ListView.builder(
                    controller: scrollListController,
                    shrinkWrap: true,
                    itemCount: historyfiatList.length,
                    itemBuilder: (BuildContext context, int index) {
                      var data = historyfiatList[index];
                      dynamic status =
                      historyfiatList[index].status.toString();
                      if (status == "0") {
                        status = "Pending";
                      } else if (status == "1") {
                        status = "Approved";
                      } else if (status == "2") {
                        status = "Rejected";
                      }
                      return Padding(
                        padding:  EdgeInsets.only(bottom: 20.sp),
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.sp),
                              color: DarkColor.filltext),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.all(15.sp),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    HistoryColumnWidget(
                                        data: data.createdAt,
                                        label: 'Date :',
                                        model1: model1),
                                    SizedBox(
                                      height: 10.sp,
                                    ),
                                    HistoryColumnWidget(
                                        data: data.paymentMethod,
                                        label: 'Payment Method :',
                                        model1: model1),
                                    SizedBox(
                                      height: 10.sp,
                                    ),
                                    HistoryColumnWidget(
                                        data: data.depositAmount,
                                        label: 'Deposit Amount :',
                                        model1: model1),
                                    SizedBox(
                                      height: 10.sp,
                                    ),
                                    HistoryColumnWidget(
                                        data: data.depositFee,
                                        label: 'Deposit Fee :',
                                        model1: model1),
                                    SizedBox(
                                      height: 10.sp,
                                    ),
                                    HistoryColumnWidget(
                                        data: data.totalReceive,
                                        label: 'Total Receive :',
                                        model1: model1),
                                    SizedBox(
                                      height: 15.sp,
                                    ),
                                    Text(
                                      'Proof Preview',
                                      style: GoogleFonts.lexendDeca(
                                        fontSize: 16.sp,
                                        color: DarkColor.white,
                                      ),
                                    ),
                                    SizedBox(height: 20.sp),
                                    Image.network(
                                      data.uploadProof,
                                      height: 20.h,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10.sp,
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                                height: 5.sp,
                                color: DarkColor.line,),
                              SizedBox(
                                height: 10.sp,
                              ),
                              Padding(
                                padding:  EdgeInsets.all(15.sp),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Status :',
                                      style: GoogleFonts.lexendDeca(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                        color: DarkColor.white,
                                      ),
                                      textAlign: TextAlign.left,
                                    ),
                                    Text(
                                      status.toString(),
                                      style: GoogleFonts.lexendDeca(
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.bold,
                                          color:status=='Rejected'?Colors.red:Colors.green
                                      ),
                                      textAlign:
                                      TextAlign.left,
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),
                        ),
                      );
                    }),
              )
                  : Column(
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    'No Records Found',
                    style: TextStyle(
                        color:DarkColor.white,
                        fontSize: 16.sp,
                        fontFamily: 'FontRegular'),
                  ),
                ],
              ),
            )
          ],
        );
      },
    );
  }

  withdrawUI(model1) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints viewConstraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(child: pairSelectionUI(model1, "withdraw")),
            SizedBox(
              height: 20.sp,
            ),
            withHistorycoinList.isNotEmpty
                ? LoadMore(
              isFinish: loadMore,
              onLoadMore: _loadMore,
              child: ListView.builder(
                  shrinkWrap: true,
                  controller: scrollListController,
                  itemCount: withHistorycoinList.length,
                  itemBuilder: (BuildContext context, int index) {
                    final data = withHistorycoinList[index];
                    return Padding(
                      padding:  EdgeInsets.only(bottom: 20.sp),
                      child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.sp),
                              color: DarkColor.filltext),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding:  EdgeInsets.all(15.sp),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    HistoryColumnWidget(
                                        data:
                                        data.withdrawAddress ??
                                            '---',
                                        label: 'Withdraw Address',
                                        model1: model1),
                                    HistoryColumnWidget(
                                        data: data.memo,
                                        label: 'Memo',
                                        model1: model1),
                                    HistoryColumnWidget(
                                        data: data
                                            .withdrawAmount,
                                        label:
                                        'Request Amount ',
                                        model1: model1),
                                    HistoryColumnWidget(
                                        data: data.fees,
                                        label: 'Fee',
                                        model1: model1),
                                    HistoryColumnWidget(
                                        data: data.remainingAmount,
                                        label:
                                        'Remaining Amount ',
                                        model1: model1),
                                    HistoryColumnWidget(
                                        label: 'Date :',
                                        data: data.createdAt,
                                        model1: model1),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10.sp,
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                                height: 5.sp,
                                color: DarkColor.line,),
                              SizedBox(
                                height: 10.sp,
                              ),
                              Padding(
                                padding:  EdgeInsets.all(15.sp),
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    data.status,
                                    style: GoogleFonts.lexendDeca(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                        color:data.status.toString()=='Rejected'?Colors.red:Colors.green
                                    ),
                                    textAlign: TextAlign.right,
                                  ),
                                ),
                              )
                            ],
                          )),
                    );
                  }),
            )
                : Column(
              children: [
                SizedBox(
                  height: 20.h,
                ),
                Text(
                  'No Records Found',
                  style: TextStyle(
                      color:   DarkColor.white,
                      fontSize: 16.sp,
                      fontFamily: 'FontRegular'),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  buyUI(model1) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints viewConstraints) {
        return SingleChildScrollView(
          physics: const ScrollPhysics(),
          child: opencoinList.isNotEmpty
              ? LoadMore(
                isFinish: loadMore,
                onLoadMore: _loadMore,
                child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: opencoinList.length,
                    itemBuilder: (BuildContext context, int index) {
                      final data = opencoinList[index];
                      return Padding(
                        padding:  EdgeInsets.only(bottom: 20.sp),
                        child: Row(
                          children: [
                            Flexible(
                              child: Container(
                                decoration: BoxDecoration(
                                  color:  DarkColor.filltext,
                                  borderRadius: BorderRadius.circular(10.sp),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(15.sp),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      HistoryColumnWidget(
                                          data:
                                          data.pair,
                                          label: 'Pair',
                                          model1: model1),
                                      HistoryColumnWidget(
                                          data: data.orderType,
                                          label: 'Type',
                                          model1: model1),
                                      HistoryColumnWidget(
                                          data: data.tradeType,
                                          label: 'Side',
                                          model1: model1),
                                      HistoryColumnWidget(
                                          data: data.price,
                                          label: 'Price',
                                          model1: model1),
                                      HistoryColumnWidget(
                                          data: data.volume,
                                          label: 'Amount',
                                          model1: model1),
                                      HistoryColumnWidget(
                                          data: data.total,
                                          label: 'Total',
                                          model1: model1),
                                      Divider(
                                        color:  model1.isDark
                                            ? LightColor.textfieldborder
                                            : DarkColor.textfieldborder,
                                        height: 1.h,
                                        thickness: 4.sp,
                                      ),
                                      SizedBox(
                                        height: 15.sp,
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            data.createdAt.toString(),
                                            style: GoogleFonts.lexendDeca(
                                              fontSize: 16.sp,
                                              color:   DarkColor.white,
                                            ),
                                          ),
                                          BouncingWidget(
                                            duration: const Duration(
                                                microseconds: 50),
                                            scaleFactor: 0.5,
                                            onPressed: () async {
                                              setState(() {
                                                loading = true;
                                                buyTradeCancel(opencoinList[index].orderId.toString(),model1);
                                                print("History Order Id${opencoinList[index].orderId}");
                                              });
                                            },
                                            child: Container(
                                              height: 4.5.h,
                                              width: 30.w,
                                              decoration: BoxDecoration(
                                                 color: DarkColor.buttony,
                                                borderRadius:
                                                BorderRadius.circular(25),
                                              ),
                                              child: Align(
                                                alignment: Alignment.center,
                                                child: Text(
                                                  "Cancel",
                                                  style: GoogleFonts.lexendDeca(
                                                      color:  DarkColor.app_background,
                                                      fontSize: 18.sp),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                     ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      );
                    }),
              )
              : Column(
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    'No Records Found',
                    style: TextStyle(
                        color: DarkColor.white,
                        fontSize: 16.sp,
                        fontFamily: 'FontRegular'),
                  ),
                ],
              ),
        );
      },
    );
  }

  orderUI(model1) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints viewConstraints) {
        return SingleChildScrollView(
          physics: const ScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 10.sp,
              ),
              // searchhy ?
              // ordercoinsearchList.isNotEmpty  ? GestureDetector(
              //   onTap: () {},
              //   child: LoadMore(
              //     isFinish: loadMore,
              //     onLoadMore: _loadMore,
              //     child: ListView.builder(
              //         physics: const NeverScrollableScrollPhysics(),
              //         shrinkWrap: true,
              //         itemCount: ordercoinsearchList.length,
              //         itemBuilder: (BuildContext context, int index) {
              //           final data = ordercoinsearchList[index];
              //           return Padding(
              //             padding:  EdgeInsets.only(bottom: 20.sp),
              //             child: Row(
              //               children: [
              //                 Flexible(
              //                   child: Container(
              //                     decoration: BoxDecoration(
              //                       color:DarkColor.filltext,
              //                       borderRadius: BorderRadius.circular(10.sp),
              //                     ),
              //                     child: Padding(
              //                       padding: EdgeInsets.all(15.sp),
              //                       child: Column(
              //                         crossAxisAlignment:
              //                         CrossAxisAlignment.start,
              //                         children: [
              //                           HistoryColumnWidget(
              //                               data:
              //                               data.pair,
              //                               label: 'Pair',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data: data.side,
              //                               label: 'Side',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data:
              //                               data.volume,
              //                               label: 'Filled',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data:
              //                               data.fee,
              //                               label: 'Fee',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data: data.price,
              //                               label: 'Price',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data: data.total,
              //                               label: 'Total',
              //                               model1: model1),
              //                           Divider(
              //                             color:  DarkColor.textfieldborder,
              //                             height: 1.h,
              //                             thickness: 4.sp,
              //                           ),
              //                           SizedBox(
              //                             height: 15.sp,
              //                           ),
              //                           Text(
              //                             data.createdAt.toString(),
              //                             style: GoogleFonts.lexendDeca(
              //                               fontSize: 15.sp,
              //                               color: DarkColor.white,
              //                             ),
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ),
              //                 )
              //               ],
              //             ),
              //           );
              //         }),
              //   ),
              // )
              //     : Column(
              //   children: [
              //     SizedBox(
              //       height: 20.h,
              //     ),
              //     Text(
              //       'No Records Found',
              //       style: TextStyle(
              //           color: DarkColor.white,
              //           fontSize: 16.sp,
              //           fontFamily: 'FontRegular'),
              //     ),
              //   ],
              // ):
              ordercoinList.isNotEmpty
                  ? LoadMore(
                    isFinish: loadMore,
                    onLoadMore: _loadMore,
                    child: ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: ordercoinList.length,
                        itemBuilder: (BuildContext context, int index) {
                          final data = ordercoinList[index];
                          return Padding(
                            padding:  EdgeInsets.only(bottom: 20.sp),
                            child: Row(
                              children: [
                                Flexible(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color:DarkColor.filltext,
                                      borderRadius:
                                      BorderRadius.circular(
                                          10.sp),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(15.sp),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          HistoryColumnWidget(
                                              data: data.pair,
                                              label: 'Pair',
                                              model1: model1),
                                          // HistoryColumnWidget(
                                          //     data: data.type,
                                          //     label: 'Type',
                                          //     model1: model1),
                                          HistoryColumnWidget(
                                              data: data.side,
                                              label: 'Side',
                                              model1: model1),
                                          HistoryColumnWidget(
                                              data: data.volume,
                                              label: 'Amount',
                                              model1: model1),
                                          HistoryColumnWidget(
                                              data: data.price,
                                              label: 'Price',
                                              model1: model1),
                                          HistoryColumnWidget(
                                              data: data.total,
                                              label: 'Total',
                                              model1: model1),
                                          Divider(
                                            color:  model1.isDark
                                                ? LightColor.textfieldborder
                                                : DarkColor.textfieldborder,
                                            height: 1.h,
                                            thickness: 4.sp,
                                          ),
                                          SizedBox(
                                            height: 15.sp,
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                data.createdAt.toString(),
                                                style: GoogleFonts.lexendDeca(
                                                  fontSize: 17.sp,
                                                  color:  DarkColor.white,
                                                ),
                                              ),
                                              // Text(
                                              //   data.status.toString(),
                                              //   style: GoogleFonts.lexendDeca(
                                              //       fontSize: 17.sp,
                                              //       color:data.status.toString() == "CANCELLED" ? AppColors.red : AppColors.green),
                                              // ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        }),
                  )
                  : Column(
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    'No Records Found',
                    style: TextStyle(
                        color:   DarkColor.white,
                        fontSize: 16.sp,
                        fontFamily: 'FontRegular'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }


  tradeUI(model1) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints viewConstraints) {
        return SingleChildScrollView(
          physics: const ScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 10.sp,
              ),
              // searchhy ?
              // tradecoinsearchList.isNotEmpty  ? GestureDetector(
              //   onTap: () {},
              //   child: LoadMore(
              //     isFinish: loadMore,
              //     onLoadMore: _loadMore,
              //     child: ListView.builder(
              //         physics: const NeverScrollableScrollPhysics(),
              //         shrinkWrap: true,
              //         itemCount: tradecoinsearchList.length,
              //         itemBuilder: (BuildContext context, int index) {
              //           final data = tradecoinsearchList[index];
              //           return Padding(
              //             padding:  EdgeInsets.only(bottom: 20.sp),
              //             child: Row(
              //               children: [
              //                 Flexible(
              //                   child: Container(
              //                     decoration: BoxDecoration(
              //                       color: AppColors.red,
              //                       borderRadius: BorderRadius.circular(10.sp),
              //                     ),
              //                     child: Padding(
              //                       padding: EdgeInsets.all(15.sp),
              //                       child: Column(
              //                         crossAxisAlignment:
              //                         CrossAxisAlignment.start,
              //                         children: [
              //                           HistoryColumnWidget(
              //                               data:
              //                               data.pair,
              //                               label: 'Pair',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data: data.side,
              //                               label: 'Side',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data:
              //                               data.volume,
              //                               label: 'Filled',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data:
              //                               data.fee,
              //                               label: 'Fee',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data: data.price,
              //                               label: 'Price',
              //                               model1: model1),
              //                           HistoryColumnWidget(
              //                               data: data.total,
              //                               label: 'Total',
              //                               model1: model1),
              //                           Divider(
              //                             color:  DarkColor.textfieldborder,
              //                             height: 1.h,
              //                             thickness: 4.sp,
              //                           ),
              //                           SizedBox(
              //                             height: 15.sp,
              //                           ),
              //                           Text(
              //                             data.createdAt.toString(),
              //                             style: GoogleFonts.lexendDeca(
              //                               fontSize: 15.sp,
              //                               color: DarkColor.white,
              //                             ),
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ),
              //                 )
              //               ],
              //             ),
              //           );
              //         }),
              //   ),
              // )
              //     : Column(
              //   children: [
              //     SizedBox(
              //       height: 20.h,
              //     ),
              //     Text(
              //       'No Records Found',
              //       style: TextStyle(
              //           color: AppColors.red,
              //           fontSize: 16.sp,
              //           fontFamily: 'FontRegular'),
              //     ),
              //   ],
              // ):

              tradecoinList.isNotEmpty
                  ? GestureDetector(
                onTap: () {},
                child: LoadMore(
                  isFinish: loadMore,
                  onLoadMore: _loadMore,
                  child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: tradecoinList.length,
                      itemBuilder: (BuildContext context, int index) {
                        final data = tradecoinList[index];
                        return Padding(
                          padding:  EdgeInsets.only(bottom: 20.sp),
                          child: Row(
                            children: [
                              Flexible(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:DarkColor.filltext,
                                    borderRadius: BorderRadius.circular(10.sp),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(15.sp),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        HistoryColumnWidget(
                                            data:
                                            data.pair,
                                            label: 'Pair',
                                            model1: model1),
                                        HistoryColumnWidget(
                                            data: data.side,
                                            label: 'Side',
                                            model1: model1),
                                        HistoryColumnWidget(
                                            data:
                                            data.filled,
                                            label: 'Filled',
                                            model1: model1),
                                        HistoryColumnWidget(
                                            data:
                                            data.fee,
                                            label: 'Fee',
                                            model1: model1),
                                        HistoryColumnWidget(
                                            data: data.price,
                                            label: 'Price',
                                            model1: model1),
                                        HistoryColumnWidget(
                                            data: data.total,
                                            label: 'Total',
                                            model1: model1),
                                        Divider(
                                          color:  DarkColor.textfieldborder,
                                          height: 1.h,
                                          thickness: 4.sp,
                                        ),
                                        SizedBox(
                                          height: 15.sp,
                                        ),
                                        Text(
                                          data.createdAt.toString(),
                                          style: GoogleFonts.lexendDeca(
                                            fontSize: 15.sp,
                                            color: DarkColor.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        );
                      }),
                ),
              )
                  : Column(
                    children: [
                      SizedBox(
                        height: 20.h,
                      ),
                      Text(
                        'No Records Found',
                        style: TextStyle(
                            color: DarkColor.white,
                            fontSize: 16.sp,
                            fontFamily: 'FontRegular'),
                      ),
                    ],
                  ),
            ],
          ),
        );
      },
    );
  }




  Widget pairSelectionUI(model1, String type) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(5.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                  onTap: () {
                    showPairList(model1, type);
                  },
                  child: Container(
                      height: 7.h,
                      // width: 100.w,
                      decoration: BoxDecoration(
                          color:  model1.isDark
                              ? LightColor.white
                              : DarkColor.filltext,
                          borderRadius: BorderRadius.all(Radius.circular(10.0))
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 10.sp,
                              ),
                              coinName.toString() == "" ?

                                  Container()
                                  :
                              Image.network(
                                coinName,
                                height: 22.sp,
                              ),
                              SizedBox(width: 15.sp),
                              Text(
                                coinTwo,
                                style: GoogleFonts.lexendDeca(
                                  fontSize: 17.sp,
                                  color: model1.isDark
                                      ? LightColor.black
                                      : DarkColor.white,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            Icons.arrow_drop_down_sharp,
                            color: model1.isDark
                                ? LightColor.black
                                : DarkColor.white,
                            size: 22.sp,
                          )
                        ],
                      ))),
            ],
          ),
        )
      ],
    );
  }

  showPairList(model1, type) {
    return showDialog(
        barrierDismissible: true,
        barrierColor: Colors.black12,
        context: context,
        builder: (context) {
          return AlertDialog(
            contentPadding: EdgeInsets.all(0.sp),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(15.sp))),
            content: Container(
              decoration:  BoxDecoration(
                gradient:  LinearGradient(
                    colors: model1.isDark
                        ? [
                      LightColor.app_background1,
                      LightColor.app_background
                    ]
                        : [
                      DarkColor.app_background,
                      DarkColor.app_background,
                    ],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    stops: const [0.0, 1.0],
                    tileMode: TileMode.clamp),
              ),
              height: 45.h,
              width: MediaQuery.of(context).size.width,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(
                      height: 15.sp,
                    ),
                    Text(
                      "Select Coin / Currency",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 17.sp,
                        color: AppColors.text1_color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 10.sp,
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                      height: 5.sp,
                      color:model1.isDark
                          ? LightColor.textfieldborder
                          : DarkColor.textfieldborder,),
                    SizedBox(
                      height: 15.sp,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 25.sp),
                      child: _pairListView(model1, type),
                    ),
                  ],
                ),
              ),
            ),


          );
        });
  }

  Widget _pairListView(model1, type) {
    return ListView.builder(
      physics: ScrollPhysics(),
      shrinkWrap: true,
      itemCount: coinAllList.length,
      itemBuilder: (context, index) {
        String item = coinAllList[index].token;
        return InkWell(
          onTap: () {
            Navigator.of(context).pop(true);
            setState(() {
              print("fiiii$coinTwo");
              historyList.clear();
              type.toString() == "deposit"
                  ?
              item.toString() == "USD" ?
              getfiatdepositHistory(
                "deposit", coinAllList[index].token, )
                  :
              getHistory(
                "deposit", coinAllList[index].token, )
                  :
              getHistory2(
                "withdraw", coinAllList[index].token,);
              loading = true;
              coinOne = coinAllList[index].token;
              coinTwo = coinAllList[index].token;
              coinName = coinAllList[index].image;
            });
          },
          child: Padding(
            padding: EdgeInsets.all(12.sp),
            child: Row(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(
                      width: 22.sp,
                    ),
                    coinAllList[index].image.contains('.svg')
                        ? SvgPicture.network(
                      coinAllList[index].image.toString(),
                      height: 25.sp,
                    )
                        : Image.network(
                      coinAllList[index].image.toString(),
                      height: 25.sp,
                    ),
                    SizedBox(
                      width: 25.sp,
                    ),
                    Text(
                      item,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: model1.isDark ? LightColor.black : DarkColor.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }



  Future<bool> _loadMore() async {
    await Future.delayed(const Duration(seconds: 0, milliseconds: 10));
    if (!loadMore) {
      setState(() {
        // offset = (int.parse(offset) + 10).toString();
      });
      // getTab(model1);
      // if (activeTab == 0) {
      //   getTradeHistory("buy");
      // } else if (activeTab == 1) {
      //   getTradeHistory("sell");
      // } else if (activeTab == 2) {
      //   getHistory("deposit", "BTC", viewModel);
      // } else if (activeTab == 3) {
      //   getHistory2("withdraw", "BTC", viewModel);
      // }
    }
    print("Offset = $offset");
    print("onLoadMore");
    return loadMore;
  }

  void getCoinData() {
    api.fetchWalletBalanceData().then((WalletBalData res) {
      if (mounted) {
        setState(() {
          //loading = false;
          coinAllList = res.response;
          coinOne = coinAllList.first.name;
          coinTwo = coinAllList.first.token;
          coinName = coinAllList.first.image;
          for (var i = 0; i < coinAllList.length; i++) {
            var coin = coinAllList[i].token.toString();
            //print('DATA $pair');
            historyCoinDropValues.add(
              coin,
            );
          }
          //print(removeDupe);
          historyCoinType = historyCoinDropValues.first;
          //print(coinType);
          withHistoryList.clear();
          historyList.clear();
          //getTab();
          //getTradeHistory("buy");
          // if(activeTab == 0){
          //   getTradeHistory("buy");
          // }else if(activeTab == 1){
          //   getTradeHistory("sell");
          // }
        });
      }
    }).catchError((Object error) {
      setState(() {
        loading = false;
      });
      print(error.toString());
    });
  }

  void getTradeData() {
    api.fetchLiveData().then((Live res) {
      if (mounted) {
        setState(() {
          //loading = false;
          coinList = res.response.market;
          for (var i = 0; i < coinList.length; i++) {
            var coin1 = coinList[i].coinone.toString();
            var coin2 = coinList[i].cointwo.toString();
            coinOne = coin1;
            coinTwo = coin2;
            var pair = '$coin1/$coin2';
            //print('DATA $pair');
            coinDropValues.add(pair);
            removeDupe.add(coin1);
          }
          //print(removeDupe);
          coinType = coinDropValues.first;
          //print(coinType);
          final split = coinType.split('/');
          final Map<int, String> values = {
            for (int i = 0; i < split.length; i++) i: split[i]
          };
          String c1 = values[0];
          String c2 = values[1];
          coinPair = "${c1}_$c2";
          print(coinPair);
          tradeList.clear();
       //   getTab(viewModel);
          //getTradeHistory("buy");
          // if(activeTab == 0){
          //   getTradeHistory("buy");
          // }else if(activeTab == 1){
          //   getTradeHistory("sell");
          // }
        });
      }
    }).catchError((Object error) {
      setState(() {
        loading = false;
      });
      print(error.toString());
    });
  }

  void getTradeHistory(String historyType) {
    if (orderType == 'Buy') {
      order = 'Buy';
    } else {
      order = 'Sell';
    }
    api.fetchTradeHistory(order, coinPair, limit, offset, historyType)
        .then((TradeBuyHistory res) {
      setState(() {
        if (res.success) {
          loadMore = true;
          // List<dynamic> result;
          // result = res.result.histroy;
          tid = res.result.history.first.id.toString();
          if (historyType == "buy") {
            tradeList = res.result.history;
            print("Buy List Mod = ${tradeList.length % 10}");
            if (tradeList.length % 10 == 0) {
              loadMore = false;
            } else {
              loadMore = true;
            }
          } else if (historyType == "sell") {

            sellTradeList = res.result.history ;
            print("Sell List Count  = ${sellTradeList.length}");
            if (sellTradeList.length % 10 == 0) {
              loadMore = false;
            } else {
              loadMore = true;
            }
          }
        } else {
          loadMore = true;
        }
        loading = false;
        print("Buy History = ${tradeList.length}");
        print("Sell History = ${sellTradeList.length}");
        print("loadMore = $loadMore");
      });
      print(" ${res.result.history.length}");
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }


  void getfiatdepositHistory(String historyType, String coin, ) {
    api.fetchfiatDepositHistory(coin, limit, offset).then((FiatDepositHistory res) {
      setState(() {
        if (res.status == true) {
          loadMore = true;
          print("usd deposit");
          setState(() {
            hcoin = false;
            hfiat = true;
            hwcoin = false;
            hwfiat = false;
          });
          // List<dynamic> result;
          // result = res.result.histroys;
          historyfiatList = res.response;
          print("List Mod = ${res.response}");
          // if (historycoinList.length % 10 == 0) {
          //   loadMore = false;
          // } else {
          //   loadMore = true;
          // }
        } else {
          setState(() {
            hcoin = false;
            hfiat = true;
            hwcoin = false;
            hwfiat = false;
          });
          // loadMore = true;
        }
        loading = false;
        print("Deposit History = ${historycoinList.length}");
        print("loadMore = $loadMore");
      });
      print(" ${res.response.length}");
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      // CustomWidget(context: context).showSuccessAlertDialog(
      //     'Alert', 'Server not responded!. Please try later', model1);
    });
  }

  void getHistory(String historyType, String coin, ) {
    print("kkkkkkkkkk");
    api.fetchDepositHistory(coin, limit, offset).then((DepositCoin res) {
      setState(() {
        if (res.status == true) {
          print("mvvvvvvv${res.response}" );
          loadMore = true;
          setState(() {
            hcoin = true;
            hfiat = false;
            hwcoin = false;
            hwfiat = false;
          });
          // List<dynamic> result;
          // result = res.result.histroys;
          historycoinList = res.response;
          print("List Mod = ${res.response}");
          // if (historycoinList.length % 10 == 0) {
          //   loadMore = false;
          // } else {
          //   loadMore = true;
          // }
        } else {
          setState(() {
            hcoin = true;
            hfiat = false;
            hwcoin = false;
            hwfiat = false;
          });
          // loadMore = true;
        }
        loading = false;
        print("Deposit History = ${historycoinList.length}");
        print("loadMore = $loadMore");
      });
      print(" ${res.response.length}");
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      // CustomWidget(context: context).showSuccessAlertDialog(
      //     'Alert', 'Server not responded!. Please try later', model1);
    });
  }


  void getHistory2(String historyType, String coin, ) {
    print("dsfdhgdhg");
    api.fetchWithdrawHistory(coin, limit, offset).then((WithdrawHistory res) {
      setState(() {
        loading = false;
        print("witttt${res.status}");
        if (res.status == true) {
          print("witttt${res.response}");
          loadMore = true;
          setState(() {
            hwcoin = true;
            hwfiat = false;
            hcoin = false;
            hfiat = false;
            print("thala");
            loadMore = false;
          });
          // List<dynamic> result;
          // result = res.result.histroys;
          withHistorycoinList = res.response;

          print("555369369 = ${withHistoryList.length}");
          if (withHistoryList.length % 10 == 0) {
            loadMore = false;
          } else {
            loadMore = true;
          }
        } else {
          loadMore = true;
          setState(() {
            hwcoin = true;
            hwfiat = false;
            hcoin = false;
            hfiat = false;
            print("thala");
            loadMore = false;
          });
        }
        loading = false;
        // print("Withdraw History = " + withHistoryList.length.toString());
        print("loadMore = $loadMore");
      });
      //   print(" " + res.result.histroys.length.toString());
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      // CustomWidget(context: context).showSuccessAlertDialog(
      //     'Alert', 'Server not responded!. Please try later', model1);
    });
  }

  void searchHistory(String historyType, String coin,model1 ) {


    print("kkkkkkkkkk");

    api.fetchsearchHistory(historyType,coin,"").then((TradehistorydataModel res) {
      setState(() {
        loading = false;
        if (res.status == true) {
          print("mvvvvvvv${res.response}" );
          loadMore = true;
          setState(() {
            hcoin = true;
            hfiat = false;
            hwcoin = false;
            hwfiat = false;
            tradecoinList = res.response;
          });
          // List<dynamic> result;
          // result = res.result.histroys;

          // ordercoinsearchList = res.response;

          print("List Modvvvv = ${tradecoinList.toString()}");
          // if (historycoinList.length % 10 == 0) {
          //   loadMore = false;
          // } else {
          //   loadMore = true;
          // }
        }
        else {
          setState(() {
            hcoin = true;
            hfiat = false;
            hwcoin = false;
            hwfiat = false;
          });
          // CustomWidget(context: context).showSuccessAlertDialog(
          //     'Alert', res.message, model1);
          print("ffffff${res.message}");
          // loadMore = true;
        }
        loading = false;
        print("Deposit History = ${historycoinList.length}");
        // tradecoinList = [];
        // ordercoinsearchList = [];
        print("loadMore = $loadMore");
      });
     // print(" ${res.response.length}");
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
        tradecoinList = [];
      });
      // CustomWidget(context: context).showSuccessAlertDialog(
      //     'Alert', 'Server not responded!. Please try later', model1);
    });
  }

  void searchorderHistory(String historyType, String coin,model1 ) {
    print("kkkkkkkkkk");
    api.fetchordersearchHistory(historyType,coin,"").then((OrderhistoryModel res) {
      setState(() {
        loading = false;
        if (res.status == true) {
          print("mvvvvvvv${res.response}" );
          loadMore = true;
          setState(() {
            hcoin = true;
            hfiat = false;
            hwcoin = false;
            hwfiat = false;
            ordercoinList = res.response;
          });
          // List<dynamic> result;
          // result = res.result.histroys;

          // ordercoinsearchList = res.response;

          print("List Modvvvv = ${tradecoinList.toString()}");
          // if (historycoinList.length % 10 == 0) {
          //   loadMore = false;
          // } else {
          //   loadMore = true;
          // }
        }
        else {
          setState(() {
            hcoin = true;
            hfiat = false;
            hwcoin = false;
            hwfiat = false;
          });
          // CustomWidget(context: context).showSuccessAlertDialog(
          //     'Alert', res.message, model1);
          print("ffffff${res.message}");
          // loadMore = true;
        }
        loading = false;
        print("Deposit History = ${historycoinList.length}");
        // tradecoinList = [];
        // ordercoinsearchList = [];
        print("loadMore = $loadMore");
      });
      // print(" ${res.response.length}");
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
        ordercoinList = [];
      });
      // CustomWidget(context: context).showSuccessAlertDialog(
      //     'Alert', 'Server not responded!. Please try later', model1);
    });
  }

  void getHistoryopen(String historyType, String coin, ) {
    api.fetchOpenHistory(coin, limit, offset).then((OpenhistoryModel res) {
      setState(() {
        if (res.status == true) {
          loadMore = false;
          // setState(() {
          //   hwcoin = true;
          //   hwfiat = false;
          //   hcoin = false;
          //   hfiat = false;
          //   print("thala");
          //   loadMore = false;
          // });
          // List<dynamic> result;
          // result = res.result.histroys;
          opencoinList = res.response;
          //
          // print("555369369 = " + withHistoryList.length.toString());
          // if (withHistoryList.length % 10 == 0) {
          //   loadMore = false;
          // } else {
          //   loadMore = true;
          // }
        } else {
          loadMore = false;
        }
        loading = false;
        // print("Withdraw History = " + withHistoryList.length.toString());
        print("loadMore = $loadMore");
      });
      //   print(" " + res.result.histroys.length.toString());
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      // CustomWidget(context: context).showSuccessAlertDialog(
      //     'Alert', 'Server not responded!. Please try later', model1);
    });
  }

  void getorderHistory(String historyType, String coin, ) {
    api.fetchOrderHistory(coin, limit, offset).then((OrderhistoryModel res) {
      setState(() {
        if (res.status == true) {
          loadMore = false;
          // setState(() {
          //   hwcoin = true;
          //   hwfiat = false;
          //   hcoin = false;
          //   hfiat = false;
          //   print("thala");
          //   loadMore = false;
          // });
          // List<dynamic> result;
          // result = res.result.histroys;
         ordercoinList = res.response;

          print("555369369 = ${withHistoryList.length}");
          if (withHistoryList.length % 10 == 0) {
            loadMore = false;
          } else {
            loadMore = false;
          }
        } else {
          loadMore = true;
        }
        loading = false;
        // print("Withdraw History = " + withHistoryList.length.toString());
        print("loadMore = $loadMore");
      });
      //   print(" " + res.result.histroys.length.toString());
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      // CustomWidget(context: context).showSuccessAlertDialog(
      //     'Alert', 'Server not responded!. Please try later', model1);
    });
  }

  void gettradeHistory(String historyType, String coin, ) {
    api.fetchTrdaeHistory(coin, limit, offset).then((TradehistorydataModel res) {
      setState(() {
        if (res.status == true) {
          loadMore = false;
          // setState(() {
          //   hwcoin = true;
          //   hwfiat = false;
          //   hcoin = false;
          //   hfiat = false;
          //   print("thala");
          //   loadMore = false;
          // });
          // List<dynamic> result;
          // result = res.result.histroys;
          tradecoinList = res.response;

          print("555369369 = ${withHistoryList.length}");
          if (withHistoryList.length % 10 == 0) {
            loadMore = false;
          } else {
            loadMore = false;
          }
        } else {
          loadMore = true;
        }
        loading = false;
        // print("Withdraw History = " + withHistoryList.length.toString());
        print("loadMore = $loadMore");
      });
      //   print(" " + res.result.histroys.length.toString());
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      // CustomWidget(context: context).showSuccessAlertDialog(
      //     'Alert', 'Server not responded!. Please try later', model1);
    });
  }

  buyTradeCancel(String tid, model1) {
    api.buyTradeCancel(tid).then((CancelOrder res) {
      loading = false;
      setState(() {
        if (res.status == true) {
          loading = true;
          CustomWidget(context: context).showSuccessAlertDialog(
              'cryptoandcoapp', "Trade Order Cancelled", model1);
          // buyList=[];
          // fetchBuyTradeHistory();
        } else {
          loadMore = true;
          CustomWidget(context: context)
              .showSuccessAlertDialog('Alert', res.message.toString(), model1);
        }
        // print("Buy History = " + buyList.length.toString());
        // print("loadMore = $loadMore");
      });
      print(" ${res.response.length}");
    })
    //     .catchError((Object error) {
    //   print(error.toString());
    //   setState(() {
    //     loading = false;
    //   });
    //   // CustomWidget(context: context).showSuccessAlertDialog(
    //   //     'Alert', 'Server not responded!. Please try later');
    // })
    ;
  }




 }




class HistoryColumnWidget extends StatelessWidget {
  final dynamic model1;
  final dynamic data;
  final String label;
  const HistoryColumnWidget(
      {super.key, required this.data, required this.label, required this.model1});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.lexendDeca(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: DarkColor.white,
          ),
        ),
        SizedBox(
          height: 10.sp,
        ),
        Text(
          data.toString(),
          style: GoogleFonts.lexendDeca(
            fontSize: 15.sp,
            color: DarkColor.white,
          ),
        ),
        SizedBox(
          height: 15.sp,
        ),
      ],
    );
  }
}
