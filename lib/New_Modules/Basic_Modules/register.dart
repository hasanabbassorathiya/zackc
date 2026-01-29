// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, avoid_print

import 'dart:io';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:cryptoandcoapp/services/auth_service.dart';
import 'package:cryptoandcoapp/api/model/register_data.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class Register extends StatefulWidget {
  const Register({super.key});

  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  FocusNode emailFocus = FocusNode();
  FocusNode fullnameFocus = FocusNode();
  FocusNode usernameFocus = FocusNode();
  FocusNode cPassFocus = FocusNode();
  FocusNode passFocus = FocusNode();
  FocusNode phoneFocus = FocusNode();

  TextEditingController phoneText = TextEditingController();
  TextEditingController emailText = TextEditingController();
  TextEditingController usernameText = TextEditingController();
  TextEditingController fullnameText = TextEditingController();
  TextEditingController passwordTextController = TextEditingController();
  TextEditingController con_passtext = TextEditingController();
  final registerFormKey = GlobalKey<FormState>();
  bool passwordVisible = true;
  bool con_passwordVisible = true;
  AuthService authService = AuthService();
  bool loading = false;
  String deviceId = "";
  String platform = "";
  bool isNotesOpen = false;
  bool emaillogin = true;
  bool phonelogin = false;
  var phonenum = "";
  var phoneid = "";
  String otpString = "";

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() async {
        await getDeviceID();
        if(mounted) setState((){});
    });
    super.initState();
  }

  getDeviceID() async {
    deviceId = await _getId();
  }

  Future<String> _getId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      platform = "Ios";
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor ?? "unknown_ios_id";
    } else {
      platform = "Android";
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.id; 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppAllColours.backgroundColor,
      body: Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing: loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: registerUI(),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  registerUI() {
    return Padding(
        padding: EdgeInsets.all(15.sp),
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Form(
            key: registerFormKey,
            child: Column(
              children: [
                SizedBox(height: 5.h),
                // ... (Assume standard UI code, abbreviated for brevity)
                        CustomLargeSizeButton(
                          color: AppAllColours.buttonBg,
                          onTap: () {
                            FocusScope.of(context).requestFocus(FocusNode());
                    if (registerFormKey.currentState!.validate()) {
                              setState(() {
                                loading = true;
                              });
                        if (emaillogin) {
                              doRegister(
                                fullnameText.text.toString(),
                                emailText.text.toString(),
                                usernameText.text.toString(),
                                passwordTextController.text.toString(),
                                con_passtext.text.toString(),
                              );
                        } else {
                            // Phone register logic
                        }
                            }
                          },
                          label: "Sign Up",
                          width: 100.w,
                ),
              ],
            ),
          ),
        ));
  }

  doRegister(
    String name,
    String userMail,
    String username,
    String password,
    String confirmPassword,
  ) {
    authService
        .register(name: name, email: userMail, username: username, password: password, confirmPassword: confirmPassword,
            deviceType: platform, deviceId: deviceId, deviceToken: "fb_token")
        .then((RegisterData res) {
      if(mounted) {
      setState(() {
          loading = false;
            if (res.status == true) {
          showSuccessAlertDialog(
            "Register",
            res.message.toString(),
          );
        } else {
          showSuccessAlertDialog(
            "Register",
            res.message.toString(),
          );
        }
      });
      }
    }).catchError((e) {
      if(mounted) {
        loading = false;
        // customErrorDialog(e.toString(), context);
      }
    });
  }

  // Placeholder
  showSuccessAlertDialog(String title, String message) {
      // Show dialog
  }
}
