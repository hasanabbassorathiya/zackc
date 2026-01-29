
import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../api/api_utils.dart';
import '../../api/model/CommonResponse.dart';
import '../../api/model/IcoCheckModel.dart';
import '../../api/model/IcoCurrencyModel.dart';
import '../../api/model/withdraw_detailsdata.dart';
import '../../custom/colors.dart';
import '../../custom/custom_switch.dart';
import '../../custom/custom_widget.dart';
import '../../custom/customappbar.dart';
import '../../widgets/darkcolor.dart';
import '../../widgets/theme_model.dart';

class IEOListing extends StatefulWidget {
  const IEOListing({super.key});

  @override
  State<IEOListing> createState() => _IEOListingState();
}

class _IEOListingState extends State<IEOListing> {
  ApiUtils api = ApiUtils();
  final formKey = GlobalKey<FormState>();
  TextEditingController amountTextt = TextEditingController();
  TextEditingController phoneTextt = TextEditingController();

  TextEditingController nameTextt = TextEditingController();
  TextEditingController emailTextt = TextEditingController();
  TextEditingController projectTextt = TextEditingController();
  TextEditingController coinTextt = TextEditingController();
  TextEditingController commentsTextt = TextEditingController();
  TextEditingController servicesTextt = TextEditingController();

  FocusNode amountFocus = FocusNode();
  FocusNode phoneFocus = FocusNode();
  FocusNode addressToNodee = FocusNode();

  FocusNode nameFocus = FocusNode();
  FocusNode emailFocus = FocusNode();
  FocusNode projectFocus = FocusNode();
  FocusNode coinFocus = FocusNode();
  FocusNode commentsFocus = FocusNode();
  FocusNode servicesFocus = FocusNode();
  String amounttt = "0.0";
  TextEditingController withdrawControllercur = TextEditingController();
  bool loading = false;
  WithdrawResponse withres = WithdrawResponse();
  IcocheckResult checkwithress = IcocheckResult();


  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String type = "";
  String feess = "";
  String tottt = "";
  String userDetailValues = "";
  String userDetailValuesk = "0";
  String coinName = "Select Coin";
  String servicecoin = "Select Services";
  String cointoken = "";
  bool isSelect = false;
  bool typing = false;
  String emailOtp;
  TextEditingController _controllerToAddress = TextEditingController();
  TextEditingController _controllerCoinAmount = TextEditingController();
  TextEditingController otpTextController = TextEditingController();
  TextEditingController descController = TextEditingController();
  late FocusNode amountNode;
  late FocusNode amountFiatNode;
  late FocusNode addressToNode;
  late FocusNode addressFromNode;
  late FocusNode otpNode;
  late FocusNode destTagNode;
  late FocusNode desCode;
  String balance = '';
  String error;
  String errorAmount;
  String errorDestinationTag;
  bool isOtp = false;
  String coinTotal = 'Total : 0';
  List<IcoCurrencyResponse> balanceDataVal = [];
  List<String> serviceTypes = [ "Coin/Token Listing"];
  List<String> coinTypes = [ "ERC20","BSC - BEP20","TRC20"];
  late ThemeModel viewModel;

  @override
  void initState() {
    super.initState();
    print("opopoooooooo");
    amountNode = FocusNode();
    amountFiatNode = FocusNode();
    addressToNode = FocusNode();
    addressFromNode = FocusNode();
    otpNode = FocusNode();
    destTagNode = FocusNode();
    desCode = FocusNode();
    _controllerToAddress = TextEditingController();
    _controllerCoinAmount = TextEditingController();
    otpTextController = TextEditingController();
    descController = TextEditingController();
    error = null;
   // loading = true;
  //  getWalletBalanceData(viewModel);
    // getUserDetails();
    // getUserCal("BTC");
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
          viewModel = model1;
          return SafeArea(
              child: Scaffold(
                backgroundColor:DarkColor.app_background,
                appBar: customAppbar( 'IEO Listing', context),
                key: _scaffoldKey,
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
                            child: loadWalletWithdraw(model1),
                          ),
                        ),
                      ),
                    ),
                    CustomLoader(isloading: loading)
                  ],
                ),
              ));
        },
      ),
    );
  }
  Widget loadWalletWithdraw(model1) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints viewportConstraints) {
        return Column(
          children: [

            loadCoin(model1),
          ],
        );
      },
    );
  }
  Widget marketButton(BuildContext context, model1) {
    return  Container(
      padding: EdgeInsets.all(15.sp),
      decoration: BoxDecoration(
          color: DarkColor.filltext,
          borderRadius: BorderRadius.all(Radius.circular(15.sp)),
          border: Border.all(color: AppColors.white,width: 1.5.sp)
      ),
      child: GestureDetector(
        onTap: () {
          showPairList();
        },
        child:Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              coinName,
              style: TextStyle(
                color:  DarkColor.white,
                fontFamily: 'FontRegular',
                fontSize: 16.sp,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_sharp,
              size: 20.sp,
              color:  DarkColor.lim,
            ),
          ],
        ),

      ),
    );
  }

  Widget serviceButton(BuildContext context, model1) {
    return  Container(
      padding: EdgeInsets.all(15.sp),
      decoration: BoxDecoration(
          color: DarkColor.filltext,
          borderRadius: BorderRadius.all(Radius.circular(15.sp)),
          border: Border.all(color: AppColors.white,width: 1.5.sp)
      ),
      child: GestureDetector(
        onTap: () {
          showCurrencyList();
        },
        child:Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              servicecoin,
              style: TextStyle(
                color:  DarkColor.white,
                fontFamily: 'FontRegular',
                fontSize: 16.sp,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_sharp,
              size: 20.sp,
              color:  DarkColor.lim,
            ),
          ],
        ),

      ),
    );
  }


  Widget loadCoin(model1) {
    return Column(
      children: <Widget>[
        SizedBox(
          height: 15.sp,
        ),
        Form(
          key: formKey,
          child:Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Email",
                style: GoogleFonts.lexendDeca(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.normal,
                    color:DarkColor.lim
                ),
              ),
              SizedBox(
                height: 10.sp,
              ),
              TextFormField(
                controller: emailTextt,
                focusNode: emailFocus,
                style: GoogleFonts.lexendDeca(
                  fontSize: 16.sp,
                  color: DarkColor.white,
                ),
                keyboardType:TextInputType.emailAddress,
                onFieldSubmitted: (term) {emailFocus.unfocus();
                FocusScope.of(context).requestFocus(emailFocus);
                },
                cursorColor: DarkColor.white,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email is required";
                  } else if (value
                      .trim()
                      .toString() ==
                      "") {
                    return "Email is required";
                  }
                  return null;
                },
                onChanged: (text) {
                  setState(() {
                    // var livep = double.parse(userDetailValues.toString()) / double.parse(userDetailValuesk.toString());
                    // amounttt =( double.parse(text.toString()) * double.parse(livep.toString())).toStringAsFixed(6);
                    // print(amounttt.toString());
                    // if(int.parse(text) < 5 ){
                    //   typing = true;
                    //   _controllerCoinAmount.clear();
                    //   amounttt= "0.0";
                    // }
                    // else{
                    //   typing = false;
                    // }
                  });
                },
                decoration: InputDecoration(
                    // suffixText: "|  Token",
                    // suffixStyle: GoogleFonts.lexendDeca(
                    //   fontSize: 15.sp,
                    //   color: AppColors.underline,
                    // ),
                    filled: true,
                    fillColor: DarkColor.filltext,
                    hintText: "Enter Your Email",
                    hintStyle: GoogleFonts.lexendDeca(
                      fontSize: 15.sp,
                      color: AppColors.underline,
                    ),
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15.0)),
                      borderSide: BorderSide.none,
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 17.sp)),
              ),
              Text(
                "Name",
                style: GoogleFonts.lexendDeca(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.normal,
                    color:DarkColor.lim
                ),
              ),
              SizedBox(
                height: 10.sp,
              ),
              TextFormField(
                controller: nameTextt,
                focusNode: nameFocus,
                style: GoogleFonts.lexendDeca(
                  fontSize: 16.sp,
                  color: DarkColor.white,
                ),
                keyboardType:TextInputType.emailAddress,
                onFieldSubmitted: (term) {nameFocus.unfocus();
                FocusScope.of(context).requestFocus(nameFocus);
                },
                cursorColor: DarkColor.white,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Name is required";
                  } else if (value
                      .trim()
                      .toString() ==
                      "") {
                    return "Name is required";
                  }
                  return null;
                },
                onChanged: (text) {
                  setState(() {
                    // var livep = double.parse(userDetailValues.toString()) / double.parse(userDetailValuesk.toString());
                    // amounttt =( double.parse(text.toString()) * double.parse(livep.toString())).toStringAsFixed(6);
                    // print(amounttt.toString());
                    // if(int.parse(text) < 5 ){
                    //   typing = true;
                    //   _controllerCoinAmount.clear();
                    //   amounttt= "0.0";
                    // }
                    // else{
                    //   typing = false;
                    // }
                  });
                },
                decoration: InputDecoration(
                    // suffixText: "|  Token",
                    // suffixStyle: GoogleFonts.lexendDeca(
                    //   fontSize: 15.sp,
                    //   color: AppColors.underline,
                    // ),
                    filled: true,
                    fillColor: DarkColor.filltext,
                    hintText: "Enter Your Name",
                    hintStyle: GoogleFonts.lexendDeca(
                      fontSize: 15.sp,
                      color: AppColors.underline,
                    ),
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15.0)),
                      borderSide: BorderSide.none,
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 17.sp)),
              ),
              SizedBox(
                height: 10.sp,
              ),
              Text(
                "Services",
                style: GoogleFonts.lexendDeca(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.normal,
                    color:DarkColor.lim
                ),
              ),
              SizedBox(
                height: 10.sp,
              ),
              serviceButton(context,model1),
              SizedBox(
                height: 10.sp,
              ),
              Text(
                "Project Website",
                style: GoogleFonts.lexendDeca(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.normal,
                    color:DarkColor.lim
                ),
              ),
              SizedBox(
                height: 10.sp,
              ),
              TextFormField(
                controller: projectTextt,
                focusNode: phoneFocus,
                style: GoogleFonts.lexendDeca(
                  fontSize: 16.sp,
                  color: DarkColor.white,
                ),
                keyboardType:TextInputType.emailAddress,
                onFieldSubmitted: (term) {phoneFocus.unfocus();
                FocusScope.of(context).requestFocus(phoneFocus);
                },
                cursorColor: DarkColor.white,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Project Website is required";
                  } else if (value
                      .trim()
                      .toString() ==
                      "") {
                    return "Project Website is required";
                  }
                  return null;
                },
                onChanged: (text) {
                  setState(() {
                    // var livep = double.parse(userDetailValues.toString()) / double.parse(userDetailValuesk.toString());
                    // amounttt =( double.parse(text.toString()) * double.parse(livep.toString())).toStringAsFixed(6);
                    // print(amounttt.toString());
                    // if(int.parse(text) < 5 ){
                    //   typing = true;
                    //   _controllerCoinAmount.clear();
                    //   amounttt= "0.0";
                    // }
                    // else{
                    //   typing = false;
                    // }
                  });
                },
                decoration: InputDecoration(
                    // suffixText: "|  Token",
                    // suffixStyle: GoogleFonts.lexendDeca(
                    //   fontSize: 15.sp,
                    //   color: AppColors.underline,
                    // ),
                    filled: true,
                    fillColor: DarkColor.filltext,
                    hintText: "Enter Your Project Website",
                    hintStyle: GoogleFonts.lexendDeca(
                      fontSize: 15.sp,
                      color: AppColors.underline,
                    ),
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15.0)),
                      borderSide: BorderSide.none,
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 17.sp)),
              ),
              Text(
                "Coin",
                style: GoogleFonts.lexendDeca(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.normal,
                    color:DarkColor.lim
                ),
              ),
              SizedBox(
                height: 10.sp,
              ),
              marketButton(context,model1),
              // TextFormField(
              //   controller: coinTextt,
              //   focusNode: coinFocus,
              //   style: GoogleFonts.lexendDeca(
              //     fontSize: 16.sp,
              //     color: DarkColor.white,
              //   ),
              //   keyboardType:TextInputType.number,
              //   onFieldSubmitted: (term) {coinFocus.unfocus();
              //   FocusScope.of(context).requestFocus(coinFocus);
              //   },
              //   cursorColor: DarkColor.white,
              //   validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return "Coin is required";
              //     } else if (value
              //         .trim()
              //         .toString() ==
              //         "") {
              //       return "Coin is required";
              //     }
              //     return null;
              //   },
              //   onChanged: (text) {
              //     setState(() {
              //       var livep = double.parse(userDetailValues.toString()) / double.parse(userDetailValuesk.toString());
              //       amounttt =( double.parse(text.toString()) * double.parse(livep.toString())).toStringAsFixed(6);
              //       print(amounttt.toString());
              //       // if(int.parse(text) < 5 ){
              //       //   typing = true;
              //       //   _controllerCoinAmount.clear();
              //       //   amounttt= "0.0";
              //       // }
              //       // else{
              //       //   typing = false;
              //       // }
              //     });
              //   },
              //   decoration: InputDecoration(
              //       suffixText: "|  Token",
              //       suffixStyle: GoogleFonts.lexendDeca(
              //         fontSize: 15.sp,
              //         color: AppColors.underline,
              //       ),
              //       filled: true,
              //       fillColor: DarkColor.filltext,
              //       hintText: "Enter Your Coin",
              //       hintStyle: GoogleFonts.lexendDeca(
              //         fontSize: 15.sp,
              //         color: AppColors.underline,
              //       ),
              //       border: const OutlineInputBorder(
              //         borderRadius: BorderRadius.all(Radius.circular(15.0)),
              //         borderSide: BorderSide.none,
              //       ),
              //       isDense: true,
              //       contentPadding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 17.sp)),
              // ),
              Text(
                "Comments",
                style: GoogleFonts.lexendDeca(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.normal,
                    color:DarkColor.lim
                ),
              ),
              SizedBox(
                height: 10.sp,
              ),
              TextFormField(
                controller: commentsTextt,
                focusNode: commentsFocus,
                style: GoogleFonts.lexendDeca(
                  fontSize: 16.sp,
                  color: DarkColor.white,
                ),
                keyboardType:TextInputType.emailAddress,
                onFieldSubmitted: (term) {commentsFocus.unfocus();
                FocusScope.of(context).requestFocus(commentsFocus);
                },
                cursorColor: DarkColor.white,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Comments is required";
                  } else if (value
                      .trim()
                      .toString() ==
                      "") {
                    return "Account is required";
                  }
                  return null;
                },
                onChanged: (text) {
                  setState(() {
                    // var livep = double.parse(userDetailValues.toString()) / double.parse(userDetailValuesk.toString());
                    // amounttt =( double.parse(text.toString()) * double.parse(livep.toString())).toStringAsFixed(6);
                    // print(amounttt.toString());
                    // if(int.parse(text) < 5 ){
                    //   typing = true;
                    //   _controllerCoinAmount.clear();
                    //   amounttt= "0.0";
                    // }
                    // else{
                    //   typing = false;
                    // }
                  });
                },
                decoration: InputDecoration(
                    // suffixText: "|  Token",
                    // suffixStyle: GoogleFonts.lexendDeca(
                    //   fontSize: 15.sp,
                    //   color: AppColors.underline,
                    // ),
                    filled: true,
                    fillColor: DarkColor.filltext,
                    hintText: "Enter Your Comments",
                    hintStyle: GoogleFonts.lexendDeca(
                      fontSize: 15.sp,
                      color: AppColors.underline,
                    ),
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15.0)),
                      borderSide: BorderSide.none,
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 17.sp)),
              ),

              // typing ?
              // Text(
              //   "(Minimum purchase token: 5.00000000)",
              //   style: GoogleFonts.lexendDeca(
              //       fontSize: 15.sp,
              //       fontWeight: FontWeight.normal,
              //       color:DarkColor.red
              //   ),
              // )
              //     :
              //     SizedBox()
            ],
          ),
        ),
        SizedBox(
          height: 20.sp,
        ),
        // Container(
        //     padding: EdgeInsets.all(15.sp),
        //     decoration: BoxDecoration(
        //         borderRadius: BorderRadius.all(Radius.circular(15.sp)),
        //         color:DarkColor.filltext,
        //         border: Border.all(
        //             color:DarkColor.white,
        //             width: 1.5.sp)),
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //       children: [
        //         Column(
        //           crossAxisAlignment: CrossAxisAlignment.start,
        //           children: [
        //             Text(
        //               "Token Price in USD",
        //               textAlign: TextAlign.start,
        //               style: GoogleFonts.lexendDeca(
        //                 fontSize: 16.sp,
        //                 color: DarkColor.white,
        //               ),
        //             ),
        //             SizedBox(
        //               height: 10.sp,
        //             ),
        //             Text(
        //               "Amount",
        //               textAlign: TextAlign.start,
        //               style: GoogleFonts.lexendDeca(
        //                 fontSize: 16.sp,
        //                 color: DarkColor.white,
        //               ),
        //             ),
        //           ],
        //         ),
        //         Column(
        //           children: [
        //             Text(
        //               ":",
        //               textAlign: TextAlign.start,
        //               style: GoogleFonts.lexendDeca(
        //                 fontSize: 16.sp,
        //                 color: DarkColor.white,
        //               ),
        //             ),
        //             SizedBox(
        //               height: 10.sp,
        //             ),
        //             Text(
        //               ":",
        //               textAlign: TextAlign.start,
        //               style: GoogleFonts.lexendDeca(
        //                 fontSize: 16.sp,
        //                 color: DarkColor.white,
        //               ),
        //             ),
        //           ],
        //         ),
        //         Column(
        //           crossAxisAlignment: CrossAxisAlignment.end,
        //           children: [
        //             Text(
        //               userDetailValues.toString(),
        //               textAlign: TextAlign.start,
        //               style: GoogleFonts.lexendDeca(
        //                 fontSize: 16.sp,
        //                 color: DarkColor.lim,
        //               ),
        //             ),
        //             SizedBox(
        //               height: 10.sp,
        //             ),
        //             Text(
        //               amounttt.toString(),
        //               textAlign: TextAlign.start,
        //               style: GoogleFonts.lexendDeca(
        //                 fontSize: 16.sp,
        //                 color: DarkColor.lim,
        //               ),
        //             ),
        //           ],
        //         ),
        //
        //       ],
        //     )),
        // SizedBox(
        //   height: 25.sp,
        // ),
        BouncingWidget(
          duration: const Duration(microseconds: 50),
          scaleFactor: 0.5,
          onPressed: () async {
            sendcheckWithDrawRequest(model1);
          },
          child: Container(
            height: 5.5.h,
            width: 100.w,
            decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(15.sp),
                color: AppColors.button1_color),
            child: Align(
              alignment: Alignment.center,
              child: Text(
                'Submit',
                style: GoogleFonts.lexendDeca(
                    fontWeight: FontWeight.w400,
                    color: DarkColor.white, fontSize: 16.sp),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ],
    );
  }






  showPairList() {
    return showDialog(
        barrierDismissible: true,
        barrierColor: Colors.black12,
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: DarkColor.filltext,
            content: Container(
              decoration: const BoxDecoration(
                color: DarkColor.filltext,
              ),
              height: 55.h,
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
                      "Select Coin or Currency",
                      style: GoogleFonts.lexendDeca(
                        fontSize: 18.sp,
                        color: AppColors.text1_color,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 15.sp,
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                      height: 5.sp,
                      color: DarkColor.line,),
                    _pairListView(),
                  ],
                ),
              ),
            ),
          );
        });
  }

  Widget _pairListView() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: coinTypes.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            setState(() {

              // isSelect = true;
              // print(type.toString());
              coinName = coinTypes[index].toString();
              // amounttt = "0.0";
              // _controllerCoinAmount.text = "";
              Navigator.pop(context);


            });
          },
          child: Padding(
            padding:  EdgeInsets.all(15.sp),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Text(
                    coinTypes[index].toString(),
                    style:GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.normal,
                        color: DarkColor.white
                    ),
                    textAlign: TextAlign.center),
              ],
            ),
          ),
        );
      },
    );
  }



  showCurrencyList() {
    return showDialog(
        barrierDismissible: true,
        barrierColor: Colors.black12,
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: DarkColor.filltext,
            content: Container(
              decoration: const BoxDecoration(
                color: DarkColor.filltext,
              ),
              height: 55.h,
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
                      "Select Service Type",
                      style: GoogleFonts.lexendDeca(
                        fontSize: 18.sp,
                        color: AppColors.text1_color,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 15.sp,
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                      height: 5.sp,
                      color: DarkColor.line,),
                    _currencyListView(),
                  ],
                ),
              ),
            ),
          );
        });
  }

  Widget _currencyListView() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: serviceTypes.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            setState(() {

              servicecoin = serviceTypes[index].toString();


              Navigator.pop(context);
            });
          },
          child: Padding(
            padding:  EdgeInsets.all(15.sp),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Text(
                    serviceTypes[index].toString() ,
                    style:GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.normal,
                        color: DarkColor.white
                    ),
                    textAlign: TextAlign.center),
              ],
            ),
          ),
        );
      },
    );
  }



  getWalletBalanceData(model1) {
    api.IcoCurrencyData().then((IcoCurrencyModel res) {
      setState(() {
        loading = true;
        if (res.status == true) {
          setState(() {
            loading = false;
            balanceDataVal = res.response;
            isSelect = true;
            coinName = balanceDataVal[0].token.toString();
            cointoken = balanceDataVal[0].network.toString();
          });
          //

        } else {
          CustomWidget(context: context)
              .showSuccessAlertDialog("Alert", res.message.toString(), model1);
        }
      });
      //print("balanceDataVal" + balanceDataVal[0].coinname.toString());
    }).catchError((Object error) => print(error.toString()));
  }


  fetchWithdrawDetails(String coin, model1) {
    api.fetchWithdrawDetails(coin).then((WithdrawDetailsData res) {
      print(res.status);
      if (res.status == true) {
        setState(() {
          loading = false;
        });

        withres = res.response;
        error = null;
        errorAmount = null;
        errorDestinationTag = null;
        balance = res.response.spotWallet.toString();
        coinTotal = 'Total : 0.00000000 $coinName';
      } else {
        CustomWidget(context: context)
            .showSuccessAlertDialog("Alert", res.message.toString(), model1);
      }
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

  sendcheckWithDrawRequest(model1) {
    setState(() {
      loading = true;
    });
    api
        .doIeoListing(
      emailTextt.text,
      nameTextt.text,
      servicecoin,
      projectTextt.text,
      coinName,
      commentsTextt.text,
    )
        .then((CommonResponse res) {

      setState(() {
        loading = false;
      });
      if (res.status == true) {
        print("ooooo1");
        emailTextt.clear();
        nameTextt.clear();
        projectTextt.clear();
        commentsTextt.clear();
        coinName = "";
        servicecoin = "Select Services";
        CustomWidget(context: context)
            .showSuccessAlertDialog("Success", res.message.toString(), model1);
        // checkwithress = res.response;
        // sendWithDrawRequest(model1);
      } else {
        emailTextt.clear();
        nameTextt.clear();
        projectTextt.clear();
        commentsTextt.clear();
        coinName = "";
        servicecoin = "Select Services";
        CustomWidget(context: context)
            .showSuccessAlertDialog("Alert", res.message.toString(), model1);
      }
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

  // sendWithDrawRequest(model1) {
  //   setState(() {
  //     loading = true;
  //   });
  //   api
  //       .doIeoListing(
  //       emailTextt.text,
  //       nameTextt.text,
  //       coinName,
  //       coinTextt.text,
  //       projectTextt.text,
  //       commentsTextt.text,
  //   )
  //       .then((CommonResponse res) {
  //     print("Sttus-->${res.status}");
  //     setState(() {
  //       loading = false;
  //     });
  //     if (res.status) {
  //       print("ooooo2");
  //       CustomWidget(context: context)
  //           .showSuccessAlertDialog("Alert", res.message.toString(), model1);
  //       tottt = '0';
  //       feess = '0';
  //     } else {
  //       CustomWidget(context: context)
  //           .showSuccessAlertDialog("Alert", res.message.toString(), model1);
  //     }
  //   }).catchError((Object error) {
  //     print(error.toString());
  //     setState(() {
  //       loading = false;
  //     });
  //   });
  // }
  //
  // getUserDetails() {
  //   api.IcopriceDetails().then((IcoPrice res) async {
  //
  //     setState(() {
  //       loading = false;
  //       if (res.status == true) {
  //         userDetailValues = res.response.toString();
  //         print("ooooo6669"+userDetailValues.toString());
  //
  //
  //       } else {
  //         // showSuccessAlertDialog('alert', res.message.toString(),);
  //         loading = false;
  //       }
  //     });
  //   }).catchError((Object error) {
  //     print(error.toString());
  //     setState(() {
  //       loading = false;
  //     });
  //   });
  // }
  //
  //
  //
  // getUserCal(String crypto) {
  //   api.IcopriceCalculate(crypto).then((IcoPrice res) async {
  //
  //     setState(() {
  //       loading = false;
  //       if (res.status == true) {
  //         userDetailValuesk = res.response.toString();
  //         print("vvv$userDetailValuesk");
  //
  //       } else {
  //         // showSuccessAlertDialog('alert', res.message.toString(),);
  //         loading = false;
  //       }
  //     });
  //   }).catchError((Object error) {
  //     print(error.toString());
  //     setState(() {
  //       loading = false;
  //     });
  //   });
  // }
}
