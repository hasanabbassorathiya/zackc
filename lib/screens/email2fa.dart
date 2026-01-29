// ignore_for_file: avoid_print

import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/screens/Security_view.dart';
 import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../api/api_utils.dart';
import '../api/model/CommonResponse.dart';
import '../custom/colors.dart';
import '../New_Modules/Custom Widgets/AlertBox/custom_alert_box.dart';
import '../custom/customappbar.dart';
import '../custom/custombuttons.dart';
import '../widgets/darkcolor.dart';
import '../widgets/theme_model.dart';

class Email2fa extends StatefulWidget {
  const Email2fa({super.key});



  @override
  State<Email2fa> createState() => _Email2faState();
}

class _Email2faState extends State<Email2fa> {

  late ThemeModel viewModel;
  bool loading = false;
  String otpVal = '';
  ApiUtils api = ApiUtils();
  FocusNode emailFocus = FocusNode();
  TextEditingController emailText = TextEditingController();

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
                  appBar: customAppbar( 'Email Authentication', context),
                  backgroundColor:DarkColor.app_background,
                  body:  Stack(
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
              "Send 2FA Code via Email",
              style: GoogleFonts.lexendDeca(
                  fontSize: 16.sp, color: DarkColor.white),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 15.sp,
            ),
            Padding(
              padding:  EdgeInsets.all(15.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Email Code",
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
                    controller: emailText,
                    focusNode: emailFocus,
                    style: GoogleFonts.lexendDeca(
                      fontSize: 16.sp,
                      color: DarkColor.white,
                    ),
                    keyboardType:
                    TextInputType.number,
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

                    decoration: InputDecoration(
                        filled: true,
                        fillColor: DarkColor.filltext,
                        hintText: "Enter Your Email ",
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
            SizedBox(
              height: 15.sp,
            ),
            CustomLargeButton(
              color: DarkColor.buttony,
              width: 100.w,
              onTap: (){
                setState(() {
                  loading = true;
                  doverifyOTP(emailText.text.toString(), 1, model1);

                });
              },
              label: "Submit",
            ),
             SizedBox(
              height: 15.sp,
            ),
          ],
        )
      ],
    );
  }

  ///Error
  showErrorAlertDialog(String title, String message, model1) {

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
  showSuccessAlertDialog(String title, String message, model1) {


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
    //     Navigator.pushReplacement(
    //       context,
    //       MaterialPageRoute(
    //         builder: (context) => const SecurityPage(),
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
                        builder: (context) => const SecurityPage(),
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



  doverifyOTP(String otp, int verify, model1) {

    api.verifySecurityOTP(otp).then((CommonResponse commonData) {
      setState(() {
        loading = false;
      });
      if (commonData.status == true) {
        emailText.clear();
        emailText.text = "";
        if (verify == 1) {
        } else if (verify == 2) {
        }
        setState(() {
          loading = true;
        });
        showSuccessAlertDialog(
            "Success", commonData.message.toString(), model1);
      } else {
        emailText.clear();
        emailText.text = "";
        showErrorAlertDialog("Alert", commonData.message.toString(), model1);
      }
    }).catchError((e) {
      setState(() {
        loading = false;
      });
      emailText.clear();
      emailText.text = "";
      customErrorDialog(e.toString(), context);
    });
  }
}
