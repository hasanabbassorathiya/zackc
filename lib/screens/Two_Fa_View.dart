// ignore_for_file: library_private_types_in_public_api, prefer_typing_uninitialized_variables, non_constant_identifier_names, avoid_print, no_leading_underscores_for_local_identifiers, prefer_is_empty

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/api/model/usersecurity.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/widgets/darkcolor.dart';
import 'package:cryptoandcoapp/widgets/theme_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:local_auth/local_auth.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/Google_2fa_data.dart';
import 'package:cryptoandcoapp/custom/custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../New_Modules/Custom Widgets/AlertBox/custom_alert_box.dart';
import '../custom/customappbar.dart';
import '../custom/localAuth.dart';
import '../custom/shared_local.dart';
import 'email2fa.dart';
import 'google2fa.dart';

class TwoFaView extends StatefulWidget {
  const TwoFaView({super.key});

  @override
  _TwoFaViewState createState() => _TwoFaViewState();
}

class _TwoFaViewState extends State<TwoFaView> {
  ApiUtils api = ApiUtils();
  bool loading = false;
  bool imageLoaded = false;
  late ThemeModel viewModel;
  var loginUserName;
  var loginMail;
  String google_status = "";
  bool emailEnable = false;
  bool googleEnable = false;
  bool faceEnable = false;

  bool isFaceLockEnabled = false;
  TextEditingController otpController = TextEditingController();

  bool enableFinger = false;
   final LocalAuthentication auth = LocalAuthentication();
  final key = "ed2f301de8b949249308820e5bb53881";
   bool enablePin = false;
   var title = 'Create PIN';
   String pin_status = "";
  String finger_status = "";
  String face_status = "";
  final LocalAuthApi localAuthapi = LocalAuthApi();
  String kyc = "0";
  String security = "";
  String securitygoogle = "0";
  String recover = "0";
  securitypageResponse? userDetailValues;

  @override
  void initState() {
     super.initState();
    Future.delayed(Duration.zero).whenComplete(() {
      loading = true;
      getUserCredentials();
      getUserDetails();
      print("Face---------->$faceEnable");
      print("Google Is Enable$googleEnable");
      print(isFaceLockEnabled.toString());
    });

   }
  getUserDetails() {
    api.UserSecurityDetails().then((UserSecurity res) async {
      setState(() {
        loading = false;
        if (res.status == true && res.response != null) {
          userDetailValues = res.response;
          security = res.response!.email2FaStatus.toString();
          if(security == "1"){
            emailEnable = true;
            print("Email IS Enable $security");
          }else{
            emailEnable = false;
          }
          securitygoogle = res.response!.googleTwofa.toString();
          if(securitygoogle == "1"){
            googleEnable = true;
            print("Google Is Enable $securitygoogle");
          }else{
            googleEnable = false;
          }
           print(securitygoogle.toString());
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

  getUserCredentials() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isFaceLockEnabled = await SharedLocal().readFaceLockStatus();
    print("yyyy$isFaceLockEnabled");
    setState(() {
      loginMail = prefs.getString('mail');
      google_status = prefs.getString('google_status');
      var twoFa = prefs.getString('twofatype');
      var face = prefs.getString('faceid');
      print("naa $face");
      twoFa == 'email_2fa' ? emailEnable = true : emailEnable = false;
      face.toString() == "1" ? faceEnable = true : faceEnable = false;
      twoFa == 'google_2fa' ? googleEnable = true : googleEnable = false;
      print("Two fa ==>$faceEnable");
    });

    if (pin_status == "1") {
      enablePin = true;
      // value = true;
    }
    if (finger_status == "1") {
      enableFinger = true;
    }
    if (face_status == "1") {
      enableFinger = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeModel())],
      child: Consumer<ThemeModel>(
        builder: (context, model1, _) {
           viewModel = model1;
          return Scaffold(
            backgroundColor: AppAllColours.backgroundColor,
              appBar: customAppbar( '2FA Verification', context),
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
                          child: Column(
                            children: [
                              ///Google
                              Container(
                                padding: EdgeInsets.all(15.sp),
                                decoration: BoxDecoration(
                                    borderRadius:
                                    BorderRadius.circular(15.sp),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1.5.sp,
                                    ),
                                    color: DarkColor.filltext),
                                child: ListTile(
                                    leading:  SvgPicture.asset(
                                      'assets/basic/2faa.svg',
                                      height: 25.sp,
                                    ),
                                    title: Text(
                                      'Google Verification',
                                      style: GoogleFonts.lexendDeca(
                                          fontSize: 16.sp,
                                          color: DarkColor.white),
                                    ),
                                    trailing: Transform.scale(
                                      scale: 1.5,
                                      child: Checkbox(
                                        side: WidgetStateBorderSide.resolveWith(
                                              (Set<WidgetState> states) {
                                            if (states.contains(WidgetState.selected)) {
                                              return  BorderSide(color:  DarkColor.buttony);
                                            }
                                            return  BorderSide(color: DarkColor.white);
                                          },
                                        ),
                                        checkColor: DarkColor.filltext,
                                        activeColor: DarkColor.buttony,
                                        value: googleEnable,
                                        onChanged: (bool? value) {
                                          print(value.toString());
                                          setState(() {
                                            print('google click');
                                            if (!googleEnable) {
                                              setState(() {
                                                loading = true;
                                              });
                                              doTwoFactor(2,
                                                  emailEnable,model1 );
                                            } else {
                                              doTwoFactor(
                                                  3, false, model1);
                                            }
                                          });
                                        },
                                      ),
                                    ),
                                    subtitle:   Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        googleEnable
                                            ? 'Disable'
                                            : 'Enable',
                                        style: GoogleFonts.lexendDeca(
                                          fontSize: 16.sp,
                                          color:  googleEnable
                                              ?  DarkColor.white
                                              :  DarkColor.white,),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    onTap: () {
                                      setState(() {
                                        if (!googleEnable) {
                                          setState(() {
                                            loading = true;
                                          });
                                          doTwoFactor(2, false, model1);
                                        } else {
                                          doTwoFactor(3, false, model1);
                                        }
                                      });
                                    }),
                              ),
                              SizedBox(
                                height: 20.sp,
                              ),
                              ///Email

                              Container(
                                padding: EdgeInsets.all(15.sp),
                                decoration: BoxDecoration(
                                    borderRadius:
                                    BorderRadius.circular(15.sp),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1.5.sp,
                                    ),
                                    color: DarkColor.filltext),
                                child: ListTile(
                                    leading:  SvgPicture.asset(
                                      'assets/basic/emaill.svg',
                                      height: 25.sp,
                                    ),
                                    title: Text(
                                      'Email Verification',
                                      style: GoogleFonts.lexendDeca(
                                          fontSize: 16.sp,
                                          color: DarkColor.white),
                                    ),
                                    trailing: Transform.scale(
                                      scale: 1.5,
                                      child: Checkbox(
                                        side: WidgetStateBorderSide.resolveWith(
                                              (Set<WidgetState> states) {
                                            if (states.contains(WidgetState.selected)) {
                                              return  BorderSide(color:  DarkColor.buttony);
                                            }
                                            return  BorderSide(color: DarkColor.white);
                                          },
                                        ),
                                        checkColor: DarkColor.filltext,
                                        activeColor: DarkColor.buttony,
                                        value: emailEnable,
                                        onChanged: (bool? value) {
                                          print(value.toString());
                                          setState(() {
                                            if (!emailEnable) {
                                              setState(() {
                                                loading = true;
                                              });
                                              doTwoFactor(1, false, model1);
                                            } else {
                                              doTwoFactor(3, false, model1);
                                            }
                                          });
                                        },
                                      ),
                                    ),
                                    subtitle:   Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        emailEnable
                                            ? 'Disable'
                                            : 'Enable',
                                        style: GoogleFonts.lexendDeca(
                                          fontSize: 16.sp,
                                          color:  emailEnable
                                              ?  DarkColor.white
                                              :  DarkColor.white,),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    onTap: () {
                                      setState(() {
                                        if (!emailEnable) {
                                          setState(() {
                                            loading = true;
                                          });
                                          doTwoFactor(1, false, model1);
                                        } else {
                                          doTwoFactor(3, false, model1);
                                        }
                                      });
                                    }),
                              ),
                              SizedBox(
                                height: 20.sp,
                              ),
                              ///Face Id
                              Container(
                                padding: EdgeInsets.all(15.sp),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1.5.sp,
                                    ),
                                    borderRadius:
                                    BorderRadius.circular(15.sp),
                                    color: DarkColor.filltext),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 15.sp,
                                    ),
                                    isFaceLockEnabled
                                        ? SvgPicture.asset(
                                      'assets/basic/emaill.svg',
                                      height: 25.sp,
                                    )
                                        : SvgPicture.asset(
                                      'assets/basic/emaill.svg',
                                      height: 25.sp,
                                    ),
                                    SizedBox(
                                      width: 10.sp,
                                    ),
                                    Row(
                                      children: [
                                        isFaceLockEnabled
                                            ? Text(
                                          'Face Id',
                                          style: GoogleFonts.lexendDeca(
                                              fontSize: 16.sp,
                                              color: isFaceLockEnabled
                                                  ? DarkColor.white
                                                  : DarkColor.white
                                                 ),
                                        )
                                            : Text(
                                          'Face  Id',
                                          style: GoogleFonts.lexendDeca(
                                              fontSize: 16.sp,
                                              color: isFaceLockEnabled
                                                  ? DarkColor.white
                                                  : DarkColor.white
                                                 ),
                                        ),
                                        SizedBox(
                                          width: 38.w,
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            if (!isFaceLockEnabled) {
                                              setState(() {
                                                loading = true;
                                              });
                                              if (await localAuthapi
                                                  .authenticate()) {
                                                print("222333666");
                                                setFaceEnable(model1);

                                                SharedLocal()
                                                    .storeFaceLockStatus(
                                                    true);
                                              }
                                              // doTwoFactor(
                                              //     1,
                                              //     false,
                                              //     model1);
                                            } else {
                                              if (await localAuthapi
                                                  .authenticate()) {
                                                print("77777777777");
                                                disableFaceEnable(
                                                    model1);
                                                SharedLocal()
                                                    .storeFaceLockStatus(
                                                    false);
                                              }
                                            }
                                          },
                                          child: GestureDetector(
                                            onTap: () async {
                                              if (!isFaceLockEnabled) {
                                                //enable

                                                setState(() {
                                                  loading = true;
                                                });
                                                if (await localAuthapi
                                                    .authenticate()) {
                                                  setState(() {
                                                    isFaceLockEnabled =
                                                    true;
                                                  });
                                                  setFaceEnable(model1);
                                                  print("222333666");
                                                  SharedLocal()
                                                      .storeFaceLockStatus(
                                                      true);
                                                }

                                                // doTwoFactor(
                                                //     1,
                                                //     false,
                                                //     model1);
                                              } else {
                                                //disable
                                                if (await localAuthapi
                                                    .authenticate()) {
                                                  setState(() {
                                                    isFaceLockEnabled =
                                                    false;
                                                  });
                                                  setFaceEnable(model1);
                                                  print("7777777");
                                                  SharedLocal()
                                                      .storeFaceLockStatus(
                                                      false);
                                                  // SharedLocal().storeFaceLockStatus(true);
                                                }
                                              }
                                            },

                                            child: Text(
                                              isFaceLockEnabled
                                                  ? 'Disable'
                                                  : 'Enable',
                                              style:   TextStyle(
                                                  color:DarkColor.white),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),

                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  CustomLoader(isloading: loading)
                ],
              ) ,);
        },
      ),
    );
  }

  Future setAuthValue(String twofa) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    prefs.setString("twofa", twofa);
  }

  doTwoFactor(status, previous, model1) {
    setState(() {
      loading = true;
    });
    if (status == 1) {
      api.enableEmail().then((CommonResponse commonData) {
        setState(() {
          loading = false;
          if (commonData.status == true) {
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) =>
            const Email2fa()));
          } else {
            CustomWidget(context: context).showSuccessAlertDialog(
                'Two Factor', commonData.message.toString(), model1);
            doTwoFactor(3, false, model1);
          }
        });
      }).catchError((e) {
        loading = false;
        customErrorDialog(e.toString(), context);
      });
    } else if (status == 2) {
      api.enableGoogletfa().then((GoogleTfa commonData) {
        setState(() {
          loading = false;
          if (commonData.status == true && commonData.response != null) {
            String secret = commonData.response!.secretKey.toString();
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => Google2fa(
                  qr: commonData.response!.qrImg.toString(),
                  recoveryKeyStates: commonData.response!.recoveryCodeStatus.toString(),
                  secret: secret.toString() ,
                  keyCode: commonData.response!.recoveryCode.toString(),
                )));
          } else {
            CustomWidget(context: context).showSuccessAlertDialog(
                'Two Factor', commonData.message.toString(), model1);
          }
        });
      }).catchError((e) {
        loading = false;
        customErrorDialog("Email 2FA already enabled!", context);

      });
    } else if (status == 3) {
      api.disabkeVerification().then((CommonResponse commonData) {
        setState(() {
          loading = false;
          if (commonData.status == true) {
            emailEnable = false;
            googleEnable = false;
            setAuthValue("");
            CustomWidget(context: context).showSuccessAlertDialog(
                'Two Factor', commonData.message.toString(), model1);
          } else {
            CustomWidget(context: context).showSuccessAlertDialog(
                'Two Factor', commonData.message.toString(), model1);
          }
        });
      }).catchError((e) {
        loading = false;
        customErrorDialog(e.toString(), context);
      });
      /*    .catchError((Object error) {
        print(error.toString());
        setState(() {
          loading = false;
        });
        CustomWidget(context: context).showSuccessAlertDialog(
            'Alert', 'Server not responded!. Please try later', model1);
      });*/
    }
  }

  setFaceEnable(model1) {
    api.enableFace().then((CommonResponse commonData) {
      setState(() {
        loading = false;

        if (commonData.status == true) {
          setState(() {
            faceEnable = true;
          });
          CustomWidget(context: context).showSuccessAlertDialog(
              'Two Factor', commonData.message.toString(), model1);
        } else {
          CustomWidget(context: context).showSuccessAlertDialog(
              'Two Factor', commonData.message.toString(), model1);
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      CustomWidget(context: context).showSuccessAlertDialog(
          'Alert', 'Server not responded!. Please try later', model1);
      doTwoFactor(3, false, model1);
    });
  }

  disableFaceEnable(model1) {
    api.disableFace().then((CommonResponse commonData) {
      setState(() {
        loading = false;
        setState(() {
          faceEnable = false;
        });

        if (commonData.status == true) {
          CustomWidget(context: context).showSuccessAlertDialog(
              'Two Factor', commonData.message.toString(), model1);
        } else {
          CustomWidget(context: context).showSuccessAlertDialog(
              'Two Factor', commonData.message.toString(), model1);
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      CustomWidget(context: context).showSuccessAlertDialog(
          'Alert', 'Server not responded!. Please try later', model1);
      doTwoFactor(3, false, model1);
    });
  }

}
