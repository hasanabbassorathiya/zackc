// ignore_for_file: library_private_types_in_public_api, avoid_print, file_names

import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/widgets/darkcolor.dart';
import 'package:cryptoandcoapp/widgets/theme_model.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/withdraw_detailsdata.dart';
import 'package:cryptoandcoapp/custom/colors.dart';
import 'package:cryptoandcoapp/custom/custom_widget.dart';
import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../api/model/IcoCheckModel.dart';
import '../../api/model/IcoCurrencyModel.dart';
import '../../api/model/icopricemodel.dart';
import '../../custom/customappbar.dart';


class IcoBuytoken extends StatefulWidget {
  const IcoBuytoken({super.key});

  @override
  _IcoBuytokenPage createState() => _IcoBuytokenPage();
}

class _IcoBuytokenPage extends State<IcoBuytoken> {
  ApiUtils api = ApiUtils();
  final formKey = GlobalKey<FormState>();
  TextEditingController amountTextt = TextEditingController();
  TextEditingController nameTextt = TextEditingController();
  TextEditingController phoneTextt = TextEditingController();
  FocusNode amountFocus = FocusNode();
  FocusNode nameFocus = FocusNode();
  FocusNode phoneFocus = FocusNode();
  FocusNode addressToNodee = FocusNode();
   String amounttt = "0.0";
   TextEditingController withdrawControllercur = TextEditingController();
  bool loading = false;
  WithdrawResponse withres = WithdrawResponse();
  IcocheckResult? checkwithress;


  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String type = "";
   String feess = "";
  String tottt = "";
  String userDetailValues = "";
  String userDetailValuesk = "0";
  String coinName = "Select Coin";
  String cointoken = "";
   bool isSelect = false;
   bool typing = false;
   String emailOtp = '';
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
   String error = '';
  String errorAmount = '';
  String errorDestinationTag = '';
  bool isOtp = false;
   String coinTotal = 'Total : 0';
   List<IcoCurrencyResponse> balanceDataVal = [];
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
    error = '';
    loading = true;
    getWalletBalanceData(viewModel);
    getUserDetails();
    getUserCal("BTC");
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
          return SafeArea(
              child: Scaffold(
                backgroundColor:DarkColor.app_background,
                appBar: customAppbar( 'Buy Token', context),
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
            marketButton(context,model1),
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
              "$coinName ($cointoken)",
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
                  "Account",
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
                  controller: _controllerCoinAmount,
                  focusNode: amountNode,
                  style: GoogleFonts.lexendDeca(
                    fontSize: 16.sp,
                    color: DarkColor.white,
                  ),
                  keyboardType:TextInputType.number,
                  onFieldSubmitted: (term) {amountNode.unfocus();
                  FocusScope.of(context).requestFocus(amountNode);
                  },
                  cursorColor: DarkColor.white,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Account is required";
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
                      var livep = double.parse(userDetailValues.toString()) / double.parse(userDetailValuesk.toString());
                      amounttt =( double.parse(text.toString()) * double.parse(livep.toString())).toStringAsFixed(6);
                      print(amounttt.toString());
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
                      suffixText: "|  Token",
                      suffixStyle: GoogleFonts.lexendDeca(
                        fontSize: 15.sp,
                        color: AppColors.underline,
                      ),
                      filled: true,
                      fillColor: DarkColor.filltext,
                      hintText: "Enter Your Account",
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
        Container(
          padding: EdgeInsets.all(15.sp),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                color:DarkColor.filltext,
                border: Border.all(
                    color:DarkColor.white,
                    width: 1.5.sp)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Token Price in USD",
                      textAlign: TextAlign.start,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: DarkColor.white,
                      ),
                    ),
                    SizedBox(
                      height: 10.sp,
                    ),
                    Text(
                      "Amount",
                      textAlign: TextAlign.start,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: DarkColor.white,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      ":",
                      textAlign: TextAlign.start,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: DarkColor.white,
                      ),
                    ),
                    SizedBox(
                      height: 10.sp,
                    ),
                    Text(
                      ":",
                      textAlign: TextAlign.start,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: DarkColor.white,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      userDetailValues.toString(),
                      textAlign: TextAlign.start,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: DarkColor.lim,
                      ),
                    ),
                    SizedBox(
                      height: 10.sp,
                    ),
                    Text(
                      amounttt.toString(),
                      textAlign: TextAlign.start,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: DarkColor.lim,
                      ),
                    ),
                  ],
                ),

              ],
            )),
        SizedBox(
          height: 25.sp,
        ),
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
                'Buy Token',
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
      itemCount: balanceDataVal.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            setState(() {
              isSelect = true;
              print(type.toString());
              coinName = balanceDataVal[index].symbol?.toString() ?? '';
              cointoken = balanceDataVal[index].source?.toString() ?? '';
              getUserCal(coinName);
              fetchWithdrawDetails(coinName, viewModel);
              amounttt = "0.0";
              _controllerCoinAmount.text = "";
              Navigator.pop(context);
            });
          },
          child: Padding(
            padding:  EdgeInsets.all(15.sp),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Text(
                    balanceDataVal[index].symbol ?? '',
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
        if (res.status == true && res.response != null && res.response!.isNotEmpty) {
          setState(() {
            loading = false;
            balanceDataVal = res.response!;
            isSelect = true;
            coinName = balanceDataVal[0].symbol?.toString() ?? '';
            cointoken = balanceDataVal[0].source?.toString() ?? '';
         });
          //

        } else {
          CustomWidget(context: context)
              .showSuccessAlertDialog("Alert", res.message.toString(), model1);
        }
      });
      //print("balanceDataVal" + balanceDataVal[0].coinname.toString());
    }).catchError((Object error) {
      print(error.toString());
      return null;
    });
  }


  fetchWithdrawDetails(String coin, model1) {
    api.fetchWithdrawDetails(coin).then((WithdrawDetailsData res) {
      print(res.status);
      if (res.status == true) {
        setState(() {
          loading = false;
        });

        if (res.response != null) {
          withres = res.response!;
          error = '';
        errorAmount = '';
        errorDestinationTag = '';
          balance = res.response!.spotWallet.toString();
        }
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
        .doIcotokencheck(_controllerToAddress.text,
        _controllerCoinAmount.text,coinName)
        .then((IcoCheckModel res) {

      setState(() {
        loading = false;
      });
      if (res.status == true && res.response != null) {
        print("ooooo1");
        checkwithress = res.response!;
        sendWithDrawRequest(model1);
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

  sendWithDrawRequest(model1) {
    setState(() {
      loading = true;
    });
    api
        .doIcoToken(_controllerToAddress.text,
        _controllerCoinAmount.text,coinName)
        .then((CommonResponse res) {
      print("Sttus-->${res.status}");
      setState(() {
        loading = false;
      });
      if (res.status == true) {
        print("ooooo2");
        CustomWidget(context: context)
            .showSuccessAlertDialog("Alert", res.message.toString(), model1);
        tottt = '0';
        feess = '0';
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

  getUserDetails() {
    api.IcoPriceDetails().then((IcoPrice res) async {

      setState(() {
        loading = false;
        if (res.status == true) {
          userDetailValues = res.response.toString();
          print("user Detail Values$userDetailValues");


        } else {
          // showSuccessAlertDialog('alert', res.message.toString(),);
          loading = false;
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }



  getUserCal(String crypto) {
    api.IcoPriceCalculate(crypto).then((IcoPrice res) async {

      setState(() {
        loading = false;
        if (res.status == true) {
          userDetailValuesk = res.response.toString();
         print("vvv$userDetailValuesk");

        } else {
          // showSuccessAlertDialog('alert', res.message.toString(),);
          loading = false;
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }
}


