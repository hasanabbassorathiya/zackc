// ignore_for_file: avoid_print

import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/screens/Two_Fa_View.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toastification/toastification.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../api/api_utils.dart';
import '../api/model/CommonResponse.dart';
import '../custom/colors.dart';
import '../custom/customappbar.dart';
import '../custom/custombuttons.dart';
import '../widgets/darkcolor.dart';
import '../widgets/theme_model.dart';

class Google2fa extends StatefulWidget {
  final String secret;
  final String recoveryKeyStates;
  final String qr;
  final String keyCode;
  const Google2fa({super.key, this.secret, this.recoveryKeyStates, this.qr, this.keyCode});
  

  @override
  State<Google2fa> createState() => _Google2faState();
}

class _Google2faState extends State<Google2fa> {
  TextEditingController editingControllerFirstName = TextEditingController();
  late FocusNode firstNameNode;

  late ThemeModel viewModel;
  bool loading = false;
  String otpVal = '';
  ApiUtils api = ApiUtils();
  bool isTrue = false;
  FocusNode googleFocus = FocusNode();
  TextEditingController googleText = TextEditingController();
  ApiUtils apiUtils = ApiUtils();

  @override
  void initState() {
    super.initState();
    firstNameNode = FocusNode();
    setState(() {
      if(widget.recoveryKeyStates.toString() == "1"){
        isTrue = true;
       }else{
        isTrue = false;
      }
      print("True$isTrue");
    });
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
                  appBar: customAppbar( 'Google Authentication', context),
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
                              child:supportUI(model1),
                            ),
                          ),
                        ),
                      ),
                      CustomLoader(isloading: loading)
                    ],
                  ), ));
        },
      ),
    );
  }

  Widget supportUI(model1) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 10.sp,
        ),
        Column(
          children: [
            Text(
              "Install google authenticator app in your mobile and scan QR Code (or) If you are unable to scan the QR code, please enter this code manually into the app.",
              style: GoogleFonts.lexendDeca(
                  fontSize: 16.sp, color: DarkColor.text11_color),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 15.sp,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Google Code",
                  style: GoogleFonts.lexendDeca(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.normal,
                      color:DarkColor.lim
                  ),
                ),
                SizedBox(
                  height: 10.sp,
                ),
                TextFormField(
                  controller: googleText,
                  focusNode: googleFocus,
                  style: GoogleFonts.lexendDeca(
                    fontSize: 16.sp,
                    color: DarkColor.white,
                  ),
                  keyboardType:
                  TextInputType.number,
                  onFieldSubmitted: (term) {googleFocus.unfocus();
                  FocusScope.of(context).requestFocus(googleFocus);
                  },
                  cursorColor: DarkColor.white,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Google is required";
                    } else if (value
                        .trim()
                        .toString() ==
                        "") {
                      return "Google is required";
                    }
                    return null;
                  },

                  decoration: InputDecoration(
                      filled: true,
                      fillColor: DarkColor.filltext,
                      hintText: "Enter Your Google Code ",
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
            SizedBox(
              height: 15.sp,
            ),
            isTrue?
             Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Enter Your ${widget.keyCode} passphrase",
                style:  GoogleFonts.lexendDeca(
                    color:  DarkColor.lim,
                    fontSize: 16.sp),
              ),
              SizedBox(
                height: 10.sp,
              ),
              TextFormField(
                controller: editingControllerFirstName,
                focusNode: firstNameNode,
                style: GoogleFonts.lexendDeca(
                  fontSize: 17.sp,
                  color:  DarkColor.lim,
                ),
                keyboardType:
                TextInputType.text,
                onFieldSubmitted: (term) {

                },
                cursorColor: DarkColor.white,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Code field is required';
                  } else if (value
                      .trim()
                      .toString() ==
                      "") {
                    return 'Code field is required';
                  }
                  return null;
                },
                decoration: InputDecoration(
                    filled: true,
                    fillColor:  DarkColor.filltext,
                    hintText:"Enter ${widget.keyCode} passphrase",
                    hintStyle:
                    GoogleFonts.lexendDeca(
                      fontSize: 16.sp,

                      color:
                      AppColors.underline,
                    ),
                    border: const OutlineInputBorder(
                      // width: 0.0 produces a thin "hairline" border
                      borderRadius: BorderRadius.all(Radius.circular(15.0)),
                      borderSide: BorderSide.none,
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 17.sp)),
              ),
            ],
          )
                :const SizedBox(),
            SizedBox(
              height: 15.sp,
            ),
            Stack(
              children: [
                Center(
                  child: Container(
                    height: 25.h,
                    width: 48.w,
                    decoration: BoxDecoration(
                        color: DarkColor.filltext,
                        borderRadius: BorderRadius.circular(22.sp),
                        border: Border.all(
                          color: DarkColor.white,
                          width: 2,
                        )
                    ),
                  ),
                ),
                Stack(
                  children: [
                    Center(
                      child:Image.network(
                        widget.qr,
                        height: 60.sp,
                        width: 55.sp,
                      ),
                    ),

                  ],
                ),
              ],
            ),

            SizedBox(
              height: 20.sp,
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Secret Key",
                style:  GoogleFonts.lexendDeca(
                    color:  DarkColor.lim,
                    fontSize: 16.sp),
              ),
            ),
            SizedBox(
              height: 10.sp,
            ),
            Container(
              height: 7.h,
              decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(15.sp),
                  color: DarkColor.filltext),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    widget.secret,
                    style: GoogleFonts.lexendDeca(
                      fontSize: 16.sp,
                      color: AppColors.text1_color,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  BouncingWidget(
                    duration: const Duration(microseconds: 50),
                    scaleFactor: 0.5,
                    onPressed: () async {
                      Clipboard.setData(
                          ClipboardData(text: widget.secret));
                      Toastification().show(
                          context: context,
                          alignment: Alignment.topCenter,
                          title: Text("The Code is copied", style: TextStyle(fontSize: 16.sp, color: Colors.black)),
                          type: ToastificationType.success,
                          style: ToastificationStyle.flat,
                          autoCloseDuration: const Duration(seconds: 1));
                      // CustomWidget(context: context)
                      //     .showSuccessAlertDialog("Alert",
                      //     "Key is copied to Clipboard", model1);
                    },
                    child: SizedBox(
                      height: 4.h,
                      width: 18.w,
                      child: Align(
                        alignment: Alignment.center,
                        child:SvgPicture.asset(
                          'assets/menu/copy.svg',
                          height: 20.sp,
                          color: DarkColor.white,

                        )
                      ),
                    ),
                  ),
                ],
              ),
            ),
             SizedBox(
              height: 20.sp,
            ),
            BouncingWidget(
              duration: const Duration(microseconds: 50),
              scaleFactor: 0.5,
              onPressed: () async {
                doverifyGoogle(googleText.text.toString(),widget.secret, model1);
              },
              child: Container(
                height: 5.5.h,
                width: 100.w,
                decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(15.sp),
                    color: DarkColor.buttony),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Submit",
                    style: GoogleFonts.lexendDeca(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.bold,
                        color: DarkColor.black),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }

   ///Error
  showErrorAlertDialog(String title, String message, model1) {

    // ElegantNotification.error(
    //   width: 360,
    //   notificationPosition: NotificationPosition.topCenter,
    //   animation: AnimationType.fromTop,
    //   title: Text(title,style: GoogleFonts.lexendDeca(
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
  ///Success
  showSuccessAlertDialog(String title, String message,) {
    // ElegantNotification.success(
    //   width: 360,
    //   notificationPosition: NotificationPosition.topCenter,
    //   animation: AnimationType.fromTop,
    //   title: Text(title,style: GoogleFonts.lexendDeca(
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
    //     Navigator.pushReplacement(
    //       context,
    //       MaterialPageRoute(
    //         builder: (context) => const Security(),
    //       ),
    //     );
    //   },
    //
    // ).show(context);


    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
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
                    // Navigator.of(context).pop(true);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TwoFaView(),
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
          );
        });
  }


  doverifyGoogle(String otp,String secret, model1) {
    api.verifyGoogleOTP(otp,secret).then((CommonResponse commonData) {
      setState(() {
        loading = false;
        if (commonData.status == true) {
          googleText.clear();
          googleText.text = "";
          showSuccessAlertDialog(
              "Success", commonData.message.toString(),);
/*          CustomWidget(context: context).showSuccessAlertDialog(
              "Alert",commonData.message.toString(),model1);*/
        } else {
          googleText.clear();
          googleText.text = "";
          showErrorAlertDialog("Alert", commonData.message.toString(), model1);

/*          CustomWidget(context: context).showSuccessAlertDialog(
              "Alert",commonData.message.toString(),model1);*/

        }
      });
    }).catchError((Object error) {
      setState(() {
        loading = false;
      });
    });
  }
}
