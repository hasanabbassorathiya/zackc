// ignore_for_file: unnecessary_statements, file_names, library_private_types_in_public_api, avoid_print, prefer_typing_uninitialized_variables, prefer_is_empty, unrelated_type_equality_checks

import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/Bank_list.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/country_list_model.dart';
import 'package:cryptoandcoapp/basic/home.dart';
import 'package:cryptoandcoapp/custom/colors.dart';
import 'package:cryptoandcoapp/custom/custom_widget.dart';
import 'package:cryptoandcoapp/custom/custombuttons.dart';
import 'package:cryptoandcoapp/widgets/darkcolor.dart';
import 'package:cryptoandcoapp/widgets/theme_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../New_Modules/Custom Widgets/AlertBox/custom_alert_box.dart';
import '../custom/custom_switch.dart';
import '../custom/customappbar.dart';


class BankScreen extends StatefulWidget {
  const BankScreen({super.key});

  @override
  _BankScreenState createState() => _BankScreenState();
}

class _BankScreenState extends State<BankScreen> {
  bool addBankVisibility = false;
  bool loading = false;
  bool isKycCompleted = false;

  bool loadingAddBank = false;
  String banKID = "";
  bool enableDetails = true;
  final _formKey = GlobalKey<FormState>();
  TextEditingController accountHolderName = TextEditingController();
  TextEditingController accountType = TextEditingController();
  TextEditingController bankName = TextEditingController();
  TextEditingController accountNumber = TextEditingController();
  TextEditingController branchName = TextEditingController();
  TextEditingController branchCode = TextEditingController();
  TextEditingController bankCode = TextEditingController();
  TextEditingController bankAddress = TextEditingController();
  TextEditingController others = TextEditingController();
  TextEditingController editingControllerCountry = TextEditingController();
  late FocusNode accountHolderNode;
  late FocusNode accountTypeNode;
  late FocusNode bankNameNode;
  late FocusNode accountNumberNode;
  late FocusNode branchNameNode;
  late FocusNode branchCodeNode;
  late FocusNode bankCodeNode;
  late FocusNode ifscCodeNode;
  late FocusNode bankAddressNode;
  late FocusNode othersNode;
  String addBankBtnText = 'loc_add';
  String bankID;
  String country = 'Select Country';
  late ThemeModel viewModel;
  //String countryId = '';
  String countryID = '';
  ApiUtils apiUtils = ApiUtils();
  BankResponse? bankList;
  List<CountryListResponse> countryListValues = [];
  String countryName;
  String countryId;

  @override
  void initState() {
    loading = true;
    super.initState();
    getCountryListApi();
    accountHolderNode = FocusNode();
    accountTypeNode = FocusNode();
    bankNameNode = FocusNode();
    accountNumberNode = FocusNode();
    branchNameNode = FocusNode();
    branchCodeNode = FocusNode();
    ifscCodeNode = FocusNode();
    bankAddressNode = FocusNode();
    bankCodeNode = FocusNode();
    othersNode = FocusNode();
    getBanklist();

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
                  appBar: customAppbar( 'Bank', context),
                  body: Stack(
                    children: <Widget>[
                      AbsorbPointer(
                        absorbing:loading,
                        child: Opacity(
                          opacity: loading ? 0.5 : 1.0,
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            child: Padding(
                              padding: EdgeInsets.all(15.sp),
                              child:loadAddBank(model1),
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
  Widget loadAddBank(model1) {
    return Stack(
      children: <Widget>[
        Column(
          children: [
            Container(
              decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(15.sp),
                  color: DarkColor.filltext),
              child: Form(
                key: _formKey,
                child: Column(
                  children: <Widget>[
                    SizedBox(
                      height: 15.sp,
                    ),
                    Padding(
                      padding:  EdgeInsets.all(15.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Bank Name",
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
                            controller: bankName,
                            focusNode: bankNameNode,
                            style: GoogleFonts.lexendDeca(
                              fontSize: 16.sp,
                              color: DarkColor.white,
                            ),
                            keyboardType:
                            TextInputType.text,
                            onFieldSubmitted: (term) {accountNumberNode.unfocus();
                            FocusScope.of(context).requestFocus(accountNumberNode);
                            },
                            cursorColor: DarkColor.white,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Bank Name is required";
                              } else if (value
                                  .trim()
                                  .toString() ==
                                  "") {
                                return "Bank Name is required";
                              }
                              return null;
                            },
                            // onChanged: (text) {
                            //   setState(() {
                            //     text.isEmpty
                            //         ? _validateBankName = true
                            //         : _validateBankName = false;
                            //   });
                            // },
                            // onEditingComplete: () =>
                            //     FocusScope.of(context)
                            //         .requestFocus(accountNumberNode),
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: DarkColor.filltext,
                                hintText: "Enter Your Bank Name",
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
                        ],
                      ),
                    ),
                    Container(
                      height: 0.2.h,
                      width: 100.w,
                      color:DarkColor.line,
                    ),
                    Padding(
                      padding:  EdgeInsets.all(15.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Account Number",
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
                            controller: accountNumber,
                            focusNode: accountNumberNode,
                            style: GoogleFonts.lexendDeca(
                              fontSize: 16.sp,
                              color: DarkColor.white,
                            ),
                            keyboardType:TextInputType.number,
                             onFieldSubmitted: (term) {accountHolderNode.unfocus();
                            FocusScope.of(context).requestFocus(accountHolderNode);
                            },
                            cursorColor: DarkColor.white,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Account Number is required";
                              } else if (value
                                  .trim()
                                  .toString() ==
                                  "") {
                                return "Account Number is required";
                              }
                              return null;
                            },
                            // onChanged: (text) {
                            //   setState(() {
                            //     text.isEmpty
                            //         ? _validateBankName = true
                            //         : _validateBankName = false;
                            //   });
                            // },
                            // onEditingComplete: () =>
                            //     FocusScope.of(context)
                            //         .requestFocus(accountNumberNode),
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: DarkColor.filltext,
                                hintText: "Enter Your Account Number",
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

                        ],
                      ),
                    ),
                    Container(
                      height: 0.2.h,
                      width: 100.w,
                      color:DarkColor.line,
                    ),
                    Padding(
                      padding:  EdgeInsets.all(15.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Holder Name",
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
                            controller: accountHolderName,
                            focusNode: accountHolderNode,
                            style: GoogleFonts.lexendDeca(
                              fontSize: 16.sp,
                              color: DarkColor.white,
                            ),
                            keyboardType:
                            TextInputType.text,
                            onFieldSubmitted: (term) {bankAddressNode.unfocus();
                            FocusScope.of(context).requestFocus(bankAddressNode);
                            },
                            cursorColor: DarkColor.white,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Holder Name is required";
                              } else if (value
                                  .trim()
                                  .toString() ==
                                  "") {
                                return "Holder Name is required";
                              }
                              return null;
                            },
                            // onChanged: (text) {
                            //   setState(() {
                            //     text.isEmpty
                            //         ? _validateBankName = true
                            //         : _validateBankName = false;
                            //   });
                            // },
                            // onEditingComplete: () =>
                            //     FocusScope.of(context)
                            //         .requestFocus(accountNumberNode),
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: DarkColor.filltext,
                                hintText: "Enter Your Holder Name",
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
                        ],
                      ),
                    ),
                    Container(
                      height: 0.2.h,
                      width: 100.w,
                      color:DarkColor.line,
                    ),
                    Padding(
                      padding:  EdgeInsets.all(15.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Bank Address",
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
                            maxLines: 4,
                            controller: bankAddress,
                            focusNode: bankAddressNode,
                            style: GoogleFonts.lexendDeca(
                              fontSize: 16.sp,
                              color: DarkColor.white,
                            ),
                            keyboardType:
                            TextInputType.text,
                            onFieldSubmitted: (term) {othersNode.unfocus();
                            FocusScope.of(context).requestFocus(othersNode);
                            },
                            cursorColor: DarkColor.white,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Bank Address is required";
                              } else if (value
                                  .trim()
                                  .toString() ==
                                  "") {
                                return "Bank Address is required";
                              }
                              return null;
                            },
                            // onChanged: (text) {
                            //   setState(() {
                            //     text.isEmpty
                            //         ? _validateBankName = true
                            //         : _validateBankName = false;
                            //   });
                            // },
                            // onEditingComplete: () =>
                            //     FocusScope.of(context)
                            //         .requestFocus(accountNumberNode),
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: DarkColor.filltext,
                                hintText: "Enter Your Bank Address",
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

                        ],
                      ),
                    ),
                    Container(
                      height: 0.2.h,
                      width: 100.w,
                      color:DarkColor.line,
                    ),
                    Padding(
                      padding:  EdgeInsets.all(15.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Others (Optional)",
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
                            controller: others,
                            focusNode: othersNode,
                            style: GoogleFonts.lexendDeca(
                              fontSize: 16.sp,
                              color: DarkColor.white,
                            ),
                            keyboardType:
                            TextInputType.text,
                            onFieldSubmitted: (term) {othersNode.unfocus();
                            FocusScope.of(context).requestFocus(othersNode);
                            },
                            cursorColor: DarkColor.white,

                            decoration: InputDecoration(
                                filled: true,
                                fillColor: DarkColor.filltext,
                                hintText: "Enter Others (Optional)",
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
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20.sp,
            ),
            CustomLargeButton(
              color: DarkColor.buttony,
              onTap: (){
                setState(() {
                  addBankBtnText == 'loc_add';
                  if (_formKey.currentState.validate()) {
                    setState(() {
                      loading=true;
                    });
                    if (addBankBtnText == 'loc_add') {
                      setState(() {
                        loading=true;
                        addBankDetails(model1);
                      });
                    } else if (addBankBtnText == 'loc_update') {
                      setState(() {
                        loading = true;
                        updateBankDetails(model1);
                      });
                    }
                    loading = false;
                  }
                });
              },
              label: "Update Details",
              width: 100.w,
            ),
           ],
        ),
      ],
    );
  }


  getBanklist() {
    apiUtils.getBankList().then((BankList response) {
      setState(() {
        if (response.status == true && response.response != null && response.response!.isNotEmpty) {
          loading = false;
          isKycCompleted = true;
          bankList = response.response!.first;
          bankAddress =
              TextEditingController(text: bankList!.bankAddress ?? '');
          bankName =
              TextEditingController(text: bankList!.bankName ?? '');
          accountNumber =
              TextEditingController(text: bankList!.accountNumber ?? '');
          accountHolderName =
              TextEditingController(text: bankList!.accountName ?? '');
        } else {
          loading = false;
          bankList = null;
        }
      });
    }).catchError((e) {
      loading=false;
      customErrorDialog(e.toString(), context);
    });
  }

  getCountryListApi() {
    apiUtils.fetchCountryList().then((CountryList res) {
      setState(() {
        //loading = false;
        if (res.status == true) {
          countryListValues = res.response.toList();
          countryName = countryListValues[0].name.toString();
          countryId = countryListValues[0].id.toString();
          //getKYCData();
          getBanklist();
        }
      });
    }).catchError((e) {
      loading=false;
      customErrorDialog(e.toString(), context);
    });
  }

  addBankDetails(model1) {
    apiUtils
        .doAddBank(
            //accountHolderName.text,
            bankName.text,
            // bankCode.text,
            accountNumber.text,
             accountHolderName.text,
            bankAddress.text,
            )
        .then((CommonResponse response) {
      setState(() {
        if (response.status == true) {
          loadingAddBank = false;
          accountHolderName.clear();
          bankName.clear();
          bankCode.clear();
          accountNumber.clear();
          branchCode.clear();
          bankAddress.clear();
          branchName.clear();
          addBankVisibility = false;
          getBanklist();
          loading = true;
          loading = true;
          showSuccessAlertDialog("Login", response.message, model1);

        } else {
          loadingAddBank = false;
          showErrorAlertDialog("Alert", response.message.toString(), model1);
        }
      });
    }).catchError((e) {
      loading=false;
      customErrorDialog(e.toString(), context);
    });
  }

  updateBankDetails(model1) {
    apiUtils
        .doUpdateBank(
            banKID,
            bankName.text,
            // bankCode.text,
            accountNumber.text,
      accountHolderName.text,
      bankAddress.text,)
        .then((CommonResponse response) {
      setState(() {
        if (response.status == true) {
          loadingAddBank = false;
          accountHolderName.clear();
          bankName.clear();
          bankCode.clear();
          accountNumber.clear();
          branchCode.clear();
          bankAddress.clear();
          branchName.clear();
          addBankVisibility = false;
          getBanklist();
          banKID = "";
          loading = true;
          CustomWidget(context: context).showSuccessAlertDialog(
              "Update Bank",  response.message, model1);
         } else {
          loadingAddBank = false;
          CustomWidget(context: context).showSuccessAlertDialog(
              "Update Bank",  response.message, model1);
         }
      });
    }).catchError((onError) {
      setState(() {
        loadingAddBank = false;
        CustomWidget(context: context).showSuccessAlertDialog(
            "Update Bank",  "Server Not responding", model1);
       });
    });
  }

  ///Success
  showSuccessAlertDialog(String title, String message, model1) {
    // ElegantNotification.success(
    //   width: 360,
    //   notificationPosition: NotificationPosition.topCenter,
    //   animation: AnimationType.fromTop,
    //   title: Text("Alert",style: GoogleFonts.lexendDeca(
    //     fontSize: 17.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   description: Text(message.toString(),style: GoogleFonts.lexendDeca(
    //     fontSize: 17.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   onProgressFinished: (){
    //
    //     Navigator.pushReplacement(
    //       context,
    //       MaterialPageRoute(
    //         builder: (context) => const HomeScreen(),
    //       ),
    //     );
    //
    //   },
    //
    // ).show(context);

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => StatefulBuilder(
          builder: (context, setState) =>
              AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                  side: BorderSide(color: DarkColor.white,width: 3.sp),
                ),
                backgroundColor: DarkColor.filltext,
                contentPadding: EdgeInsets.zero,
                title:Center(
                  child: Text( title.toUpperCase(),
                    style: GoogleFonts.lexendDeca(
                      fontSize: 17.sp,
                      color: AppColors.text1_color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 10.sp,
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                      height: 5.sp,
                      color: DarkColor.line,),
                    Padding(
                      padding:  EdgeInsets.all(15.sp),
                      child: Center(
                        child: Text(
                          message,
                          style: GoogleFonts.lexendDeca(
                            fontSize: 16.sp,
                            color: AppColors.text1_color,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 15.sp,
                    ),
                    CustomLargeButton(
                      color:  DarkColor.buttony,
                      width: 30.w,
                      onTap: (){
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                        );
                      },
                      label: "Ok",
                    ),
                    SizedBox(
                      height: 15.sp,
                    ),
                  ],
                ),
              ),
        ));
  }
  ///Error
  showErrorAlertDialog(String title, String message, model1) {

    // ElegantNotification.error(
    //   width: 360,
    //   notificationPosition: NotificationPosition.topCenter,
    //   animation: AnimationType.fromTop,
    //   title: Text("Alert",style: GoogleFonts.lexendDeca(
    //     fontSize: 17.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   description: Text(message.toString(),style: GoogleFonts.lexendDeca(
    //     fontSize: 17.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   onProgressFinished: (){
    //
    //
    //   },
    //
    // ).show(context);

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
              side: BorderSide(color: DarkColor.white,width: 3.sp),
            ),
            backgroundColor: DarkColor.filltext,
            contentPadding: EdgeInsets.zero,
            title:Center(
              child: Text( title.toUpperCase(),
                style: GoogleFonts.lexendDeca(
                  fontSize: 17.sp,
                  color: AppColors.text1_color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 10.sp,
                ),
                Container(
                  margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                  height: 5.sp,
                  color: DarkColor.line,),
                Padding(
                  padding:  EdgeInsets.all(15.sp),
                  child: Center(
                    child: Text(
                      message,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: AppColors.text1_color,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(
                  height: 15.sp,
                ),
                CustomLargeButton(
                  color:  DarkColor.buttony,
                  width: 30.w,
                  onTap: (){
                    Navigator.of(context).pop(true);
                  },
                  label:  "Try again",
                ),
                SizedBox(
                  height: 15.sp,
                ),
              ],
            ),
          ),
        ));
  }
 }
