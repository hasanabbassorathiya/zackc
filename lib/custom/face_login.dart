// ignore_for_file: library_private_types_in_public_api, avoid_print

import 'dart:developer';
import 'dart:io';
import 'package:cryptoandcoapp/New_Modules/Basic_Modules/login.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/login_model.dart';
import 'package:cryptoandcoapp/basic/home.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'localAuth.dart';

class FaceLockLoginView extends StatefulWidget {
  const FaceLockLoginView({super.key});

  @override
  _FaceLockLoginViewState createState() => _FaceLockLoginViewState();
}

class _FaceLockLoginViewState extends State<FaceLockLoginView> {
  String username = '';
  String emailID = '';
  ApiUtils apiUtils = ApiUtils();
  String platform = "";
  String deviceId = '';

  Future<void> getLocalData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    emailID = prefs.getString('mail') ?? '';
    log("username is $username & email is $emailID");
  }

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      LocalAuthApi().authenticate().then((value) {
        getLocalData();
        if (value == true) {
          logInCall();
        }
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(15.sp),
        width: 100.w,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/basic/logobig.png',
              height: 380,
              width: 300.0,
            ),
            SizedBox(
              height: 10.sp,
            ),
            SvgPicture.asset(
              'assets/menu/faceid.png',
              color: Colors.white,
              height: 10.h,
            ),
            SizedBox(
              height: 10.sp,
            ),
            const Text(
              'Please remove your glasses throughout this process and hold your phone with your face inside the box',
            ),
            SizedBox(
              height: 5.h,
            ),
            CustomLargeSizeButton(
              label: "Sign In",
              width: 100.w,
              color: AppAllColours.buttonBg,
              onTap: () {
                setState(() {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const Login()));
                });
              },
            ),

          ],
        ),
      ),
    );
  }

  Future<void> logInCall() async {
    if (Platform.isAndroid) {
      setState(() {
        platform = 'android';
      });
    } else if (Platform.isIOS) {
      setState(() {
        platform = 'ios';
      });
    }
    deviceId = await _getId();

    if (deviceId.isEmpty) {
      setState(() {
        deviceId = 'QWERTY';
      });
    }
    doLogin(emailID.toString(), "");
  }

  Future<String> _getId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      platform = "Ios";
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor ?? '';
    } else {
      platform = "Android";
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.id;
    }
  }

  doLogin(
    String email,
    String pass,
  ) {
    print("Log in try.....function side..");
    apiUtils
        .doLoginFace(email, pass, platform, "fb_token", deviceId, "")
        .then((LoginData response) {
      setState(() {
        if (response.status == true) {
          final r = response.response;
          if (r != null) {
            setAuthValue(
              r.token?.toString() ?? '',
              r.username?.toString() ?? '',
              r.email?.toString() ?? '',
              r.kycstatus?.toString() ?? '',
              r.twofastatus?.toString() ?? '',
              r.profileImg?.toString() ?? '',
              r.recoverycodestatus?.toString() ?? '',
              r.type?.toString() ?? '',
              r.userId?.toString() ?? '',
              r.faceIdStatus?.toString() ?? '',
            );
          }
          showSuccessAlertDialog("Login", "Login Successful");
        } else {
          print('lOGIN FAILED==>${response.message}');
          showErrorAlertDialog(
            "Login",
            response.message.toString(),
          );
        }
      });
    }).catchError((onError) {
      setState(() {
        print('lOGIN catch==>');
        showErrorAlertDialog("Login", onError.toString());
      });
    });
  }

  showSuccessAlertDialog(String title, String message) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => StatefulBuilder(
              builder: (context, setState) => Dialog(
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
                            CustomLargeSizeButton(
                              width: 30.w,
                              onTap: () {
                                Navigator.of(context).pop(true);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const HomeScreen()),
                                );
                              },
                              label: "Ok",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ));
  }

  //Error Alert Box
  showErrorAlertDialog(String title, String message) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => StatefulBuilder(
              builder: (context, setState) => Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                ),
                insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.sp),
                    color: AppAllColours.backgroundColor,
                  ),
                  height: 25.h,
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
                            CustomLargeSizeButton(
                              width: 30.w,
                              onTap: () {
                                Navigator.of(context).pop(true);
                              },
                              label: "Try again",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ));
  }

  Future setAuthValue(
      String token,
      String username,
      String mail,
      String profileImage,
      String finger,
      String face,
      String twofa,
      String twofatype,
      String userid,
      String faceid) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('auth', "Bearer $token");
    prefs.setString('username', username);
    prefs.setString('mail', mail);
    prefs.setString('kyc', profileImage ?? '');
    prefs.setString("twofa", finger);
    prefs.setString("profileimage", face);
    prefs.setString("recovery", twofa);
    prefs.setString("twofatype", twofatype);
    prefs.setString("userid", userid);
    prefs.setString("faceid", faceid);
  }
}
