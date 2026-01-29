// ignore_for_file: library_private_types_in_public_api, avoid_print

import 'package:cryptoandcoapp/New_Modules/Basic_Modules/login.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/widgets/darkcolor.dart';
import 'package:cryptoandcoapp/widgets/lightcolor.dart';
import 'package:cryptoandcoapp/widgets/theme_model.dart';
import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/custom/colors.dart';
import 'package:cryptoandcoapp/localization/localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../New_Modules/Custom Widgets/AlertBox/custom_alert_box.dart';
import '../custom/custombuttons.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  _ForgotPasswordState createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _formOtherKey = GlobalKey<FormState>();
  bool _otpReceived = false;
  bool loading = false;
  TextEditingController emailText = TextEditingController();
  TextEditingController otpText = TextEditingController();
  TextEditingController newPasswordText = TextEditingController();
  TextEditingController currentPasswordText = TextEditingController();
  TextEditingController confirmpasswordText = TextEditingController();

  FocusNode otpNode = FocusNode();
  FocusNode emailNode = FocusNode();
  FocusNode newPasswordNode = FocusNode();
  FocusNode currentPasswordNode = FocusNode();
  FocusNode confirmPasswordNode = FocusNode();
  late ThemeModel viewModel;
  bool currentPasswordVisible = true;
  bool confirmpasswordVisible = true;
  bool newPasswordVisible = true;

  ApiUtils apiUtils = ApiUtils();

  String _otp;
  String _password;
  String _confirmPassword;

  final tecEmail = TextEditingController();
  final tecPassword = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    confirmPasswordNode = FocusNode();
    newPasswordNode = FocusNode();
    currentPasswordNode = FocusNode();
    otpNode = FocusNode();
    emailNode = FocusNode();
    loading = false;
  }

  Widget otpButton(BuildContext context, model1) {
    return BouncingWidget(
      duration: const Duration(microseconds: 50),
      scaleFactor: 0.5,
      onPressed: () async {
        FocusScope.of(context).requestFocus(FocusNode());
        if (_formKey.currentState.validate()) {
          setState(() {
            loading = true;
            doForgetPass(emailText.text, model1);
            print("viewwww=====>");
          });
        } else {
          setState(() {
          });
        }
      },
      child: Container(
        height: 5.h,
        width: 28.w,
        margin: EdgeInsets.only(top: 20.sp),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32.sp),
            color: AppColors.button1_color),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            AppLocalizations.instance.text("loc_get_otp").toUpperCase(),
            style: GoogleFonts.lexendDeca(
                color: model1.isDark ? LightColor.black : DarkColor.app_background,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget registerButton(BuildContext context, model1) {
    return BouncingWidget(
      duration: const Duration(microseconds: 50),
      scaleFactor: 0.5,
      onPressed: () async {
        FocusScope.of(context).requestFocus(FocusNode());
        if (_formOtherKey.currentState.validate()) {
          setState(() {
            loading = true;
            doSetPass(_otp, newPasswordText.text, confirmpasswordText.text, model1);
          });
        } else {
          setState(() {
          });
        }
      },
      child: Container(
        height: 5.h,
        width: 28.w,
        margin: EdgeInsets.only(top: 20.sp),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32.sp),
            color: AppColors.button1_color),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            AppLocalizations.instance.text("loc_submit").toUpperCase(),
            style: GoogleFonts.lexendDeca(
                color: model1.isDark ? LightColor.black : DarkColor.white,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
   }

  Widget resetPasswordUi(model1) {
    return  Center(
      child: Padding(
        padding: EdgeInsets.all(15.sp),
        child: Stack(
          children: [
            SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  Image.asset(
                    'assets/basic/Logo.png',
                    height: 10.h,
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Forgot Password',
                      style: GoogleFonts.lexendDeca(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: DarkColor.white,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 30.sp,
                  ),
                  Visibility(
                    visible: !_otpReceived,
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            textAlign: TextAlign.start,
                            controller: emailText,
                            focusNode: emailNode,
                            style: GoogleFonts.lexendDeca(
                              fontSize: 17.sp,
                              color: model1.isDark
                                  ? LightColor.black
                                  : DarkColor.white,
                            ),
                            cursorColor: model1.isDark
                                ? LightColor.black
                                : DarkColor.white,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            onFieldSubmitted: (term) {
                              emailNode.unfocus();
                              FocusScope.of(context)
                                  .requestFocus(emailNode);
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter email address";
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: DarkColor.filltext,
                              hintText: "Enter Your Email",
                              hintStyle: GoogleFonts.lexendDeca(
                                fontSize: 17.sp,
                                color: AppColors.underline,
                              ),
                              border: const OutlineInputBorder(
                                // width: 0.0 produces a thin "hairline" border
                                borderRadius: BorderRadius.all(Radius.circular(15.0)),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Visibility(
                    visible: _otpReceived,
                    child: Form(
                      key: _formOtherKey,
                      child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  TextFormField(
                                    textAlign: TextAlign.start,
                                    controller: otpText,
                                    focusNode: otpNode,
                                    style: GoogleFonts.lexendDeca(
                                      fontSize: 17.sp,
                                      color: model1.isDark
                                          ? LightColor.black
                                          : DarkColor.white,
                                    ),
                                    cursorColor: AppColors.primary,
                                    keyboardType: TextInputType.number,
                                    textInputAction: TextInputAction.next,
                                    onFieldSubmitted: (term) {
                                      otpNode.unfocus();
                                      FocusScope.of(context)
                                          .requestFocus(currentPasswordNode);
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter otp";
                                      }
                                      _otp = value;
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: DarkColor.filltext,
                                      hintText: "Please Enter Your OTP",
                                      hintStyle: GoogleFonts.lexendDeca(
                                        fontSize: 17.sp,
                                        color: AppColors.underline,
                                      ),
                                      border: const OutlineInputBorder(
                                        // width: 0.0 produces a thin "hairline" border
                                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20.sp,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  TextFormField(
                                    textAlign: TextAlign.start,
                                    controller: newPasswordText,
                                    focusNode: newPasswordNode,
                                    style: GoogleFonts.lexendDeca(
                                      fontSize: 17.sp,
                                      color: model1.isDark
                                          ? LightColor.black
                                          : DarkColor.white,
                                    ),
                                    cursorColor: model1.isDark
                                        ? LightColor.black
                                        : DarkColor.white,
                                    keyboardType: TextInputType.text,
                                    textInputAction: TextInputAction.next,
                                    obscureText: newPasswordVisible,
                                    onFieldSubmitted: (term) {
                                      newPasswordNode.unfocus();
                                      FocusScope.of(context)
                                          .requestFocus(confirmPasswordNode);
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter password";
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: DarkColor.filltext,
                                      hintText: "Enter Your New Password",
                                      hintStyle: GoogleFonts.lexendDeca(
                                        fontSize: 17.sp,
                                        color: AppColors.underline,
                                      ),
                                      suffix: InkWell(
                                        child: newPasswordVisible
                                            ? Icon(
                                          Icons.visibility_off,
                                          size: 20.sp,
                                          color: model1.isDark
                                              ? LightColor.black
                                              : AppColors.underline,
                                        )
                                            : Icon(
                                          Icons.visibility,
                                          size: 20.sp,
                                          color: model1.isDark
                                              ? LightColor.black
                                              : AppColors.underline,
                                        ),
                                        onTap: () {
                                          setState(() {
                                            newPasswordVisible =
                                            !newPasswordVisible;
                                          });
                                        },
                                      ),
                                      border: const OutlineInputBorder(
                                        // width: 0.0 produces a thin "hairline" border
                                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20.sp,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  TextFormField(
                                    textAlign: TextAlign.start,
                                    controller: confirmpasswordText,
                                    focusNode: confirmPasswordNode,
                                    style: GoogleFonts.lexendDeca(
                                      fontSize: 17.sp,
                                      color: model1.isDark
                                          ? LightColor.black
                                          : DarkColor.white,
                                    ),
                                    cursorColor: model1.isDark
                                        ? LightColor.black
                                        : DarkColor.white,
                                    keyboardType: TextInputType.text,
                                    textInputAction: TextInputAction.next,
                                    obscureText: confirmpasswordVisible,
                                    onFieldSubmitted: (term) {
                                      confirmPasswordNode.unfocus();
                                      FocusScope.of(context)
                                          .requestFocus(confirmPasswordNode);
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter password";
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: DarkColor.filltext,
                                      hintText: "Enter Your Confirm Password",
                                      hintStyle: GoogleFonts.lexendDeca(
                                        fontSize: 17.sp,
                                        color: AppColors.underline,
                                      ),
                                      suffix:InkWell(
                                        //color: model1.isDark ? LightColor.black :  AppColors.underline,
                                        child: confirmpasswordVisible
                                            ? Icon(
                                          Icons.visibility_off,
                                          size: 20.sp,
                                          color: model1.isDark
                                              ? LightColor.black
                                              : AppColors.underline,
                                        )
                                            : Icon(
                                          Icons.visibility,
                                          size: 20.sp,
                                          color: model1.isDark
                                              ? LightColor.black
                                              : AppColors.underline,
                                        ),
                                        onTap: () {
                                          setState(() {
                                            confirmpasswordVisible =
                                            !confirmpasswordVisible;
                                          });
                                        },
                                      ),
                                      border: const OutlineInputBorder(
                                        // width: 0.0 produces a thin "hairline" border
                                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          )),
                    ),
                  ),
                  Column(
                    children: [
                      Visibility(
                        visible: !_otpReceived,
                        child: otpButton(context, model1),
                      ),
                      SizedBox(
                        height: 15.sp,
                      ),
                      Visibility(
                        visible: _otpReceived,
                        child: registerButton(context, model1),
                      ),
                      SizedBox(
                        height: 15.sp,
                      ),
                      Text.rich(TextSpan(
                          text: "Go Back To ",
                          style: GoogleFonts.lexendDeca(
                            fontSize: 16.sp,
                            color: model1.isDark
                                ? LightColor.black
                                : DarkColor.white,
                          ),
                          children: <InlineSpan>[
                            TextSpan(
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const Login()),
                                  );
                                },
                              text: " Log In",
                              style: GoogleFonts.lexendDeca(
                                fontSize: 16.sp,
                                color: AppColors.button1_color,
                              ),
                            )
                          ])),
                      SizedBox(
                        height: 20.sp,
                      ),
                      // MyToggle(
                      //   value: model1.isDark,
                      //   iconOff: 'assets/menu/toggle.svg',
                      //   iconOn: 'assets/menu/toggle2.svg',
                      //   onChanged: (bool state) {
                      //     Future.delayed(Duration.zero).whenComplete(() {
                      //       model1.isDark
                      //           ? model1.isDark = false
                      //           : model1.isDark = true;
                      //     });
                      //   },
                      //   onTap: () {},
                      //   onSwipe: () {},
                      //   onDoubleTap: () {},
                      // ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
   }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
          statusBarColor: DarkColor.app_background,
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light),
    );
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeModel())],
      child: Consumer<ThemeModel>(
        builder: (context, model1, _) {
          //loginModel = model;
          viewModel = model1;
          return SafeArea(
            child: Scaffold(
              backgroundColor: DarkColor.app_background,
              body:Stack(
                children: <Widget>[
                  AbsorbPointer(
                    absorbing: loading,
                    child: Opacity(
                      opacity: loading ? 0.5 : 1.0,
                      child: resetPasswordUi(model1),
                    ),
                  ),
                  CustomLoader(isloading: loading)
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  doForgetPass(String email, model1) {
    apiUtils.doForgetPass(email).then((CommonResponse response) {
      setState(() {
        if (response.status == true) {
          loading = false;
          _otpReceived = true;
          tecEmail.clear();

          showSuccessAlertDialog("Forget Password", response.message, model1);
          print("innnu=====>");
        } else {
          loading = false;
          showErrorAlertDialog("Alert", response.message, model1);
          print("ummmmmrrrr=====>");
        }
      });
    }).catchError((onError) {
      setState(() {
        loading = false;
        print("aruuuka=====>");
      });
    });
  }

  doSetPass(String otp, String password, String cPassword, model1) {
    apiUtils
        .doSetPass(emailText.text, otp, newPasswordText.text, confirmpasswordText.text)
        .then((CommonResponse response) {
      setState(() {
        if (response.status == true) {
          loading = false;
          _otpReceived = false;
          tecEmail.clear();
          print("11111111111");
          customSuccessDialog(response.message.toString(), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => const Login()),
            );
          }, context);
          // showSuccessAlertDialog("Forget Password", response.message, model1);
        } else {
          loading = false;
          showErrorAlertDialog("Alert", response.message, model1);
        }
      });
    }).catchError((onError) {
      setState(() {
        loading = false;
      });
    });
  }

///Success Alert Box
  showSuccessAlertDialog(String title, String message, model1) {


    // ElegantNotification.success(
    //   width: 360,
    //   notificationPosition: NotificationPosition.topCenter,
    //   animation: AnimationType.fromTop,
    //   title: Text(title.toUpperCase(),style: GoogleFonts.lexendDeca(
    //     fontSize: 17.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   description: Text(message.toString(),style: GoogleFonts.lexendDeca(
    //     fontSize: 15.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   onProgressFinished: (){
    //
    //   },
    //   onDismiss: () {
    //
    //
    //   },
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
    //   title: Text(title.toUpperCase(),style: GoogleFonts.lexendDeca(
    //     fontSize: 17.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   description: Text(message.toString(),style: GoogleFonts.lexendDeca(
    //     fontSize: 15.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   onProgressFinished: (){
    //
    //   },
    //   onDismiss: () {
    //
    //   },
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

