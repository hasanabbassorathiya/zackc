// ignore_for_file: avoid_print

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/usersecurity.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:cryptoandcoapp/screens/Two_Fa_View.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Antiphising.dart';
import 'RecoveryKey.dart';
import 'kyc_screen.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  bool loading = false;
  String kyc = "0";
  String security = "0";
  String securitygoogle = "0";
  String recover = "0";
  String antiPhishing = "0";
  ApiUtils api = ApiUtils();
  securitypageResponse? userDetailValues;

  bool isPressed = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).whenComplete(() {
      setState(() {
        loading = true;
        getUserDetails();
      });
    });
  }

  getUserDetails() {
    api.UserSecurityDetails().then((UserSecurity res) async {
      setState(() {
        loading = false;
        if (res.status == true && res.response != null) {
          userDetailValues = res.response;
          kyc = res.response!.kycstatus.toString();
          security = res.response!.email2FaStatus.toString();
          securitygoogle = res.response!.googleTwofa.toString();
          recover = res.response!.recoveryKey.toString();
          antiPhishing = res.response!.antiPhishingStatus.toString();
          print(kyc.toString());
          print(security.toString());
          print(securitygoogle.toString());
          print(recover.toString());
          print(antiPhishing.toString());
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppAllColours.backgroundColor,
      appBar: customAppbar("Security", context),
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
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                      color: AppAllColours.container,
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(15.sp),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: "KYC Verification",
                                    fontWeight: FontWeight.w800,
                                    fontSize: 17.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  SizedBox(
                                    height: 10.sp,
                                  ),
                                  CustomText(
                                    label:
                                        "Please Submit your identity \nDocuments to verify your \naccount.",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ],
                              ),
                              CustomSmallSizeButton(
                                label: kyc.toString() == "0"
                                    ? "Enable"
                                    : kyc.toString() == "2"
                                        ? "Approved"
                                        : kyc.toString() == "7"
                                            ? "Rejected"
                                            : "Waiting",
                                onTap: () {
                                  setState(() {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const KycScreen(),
                                      ),
                                    );
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: AppAllColours.blackLine,
                          thickness: 2.sp,
                        ),
                        Padding(
                          padding: EdgeInsets.all(15.sp),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: 'Recovery Key',
                                    fontWeight: FontWeight.w800,
                                    fontSize: 17.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  SizedBox(
                                    height: 10.sp,
                                  ),
                                  CustomText(
                                    label:
                                        "Please update to recover \nyour account",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ],
                              ),
                              CustomSmallSizeButton(
                                label: recover.toString() == "1"
                                    ? "Enabled"
                                    : "Enable",
                                onTap: () {
                                  setState(() {
                                    recover.toString() == "1"
                                        ? taeke()
                                        : Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  const RecoveryKey(),
                                            ),
                                          );
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: AppAllColours.blackLine,
                          thickness: 2.sp,
                        ),
                        Padding(
                          padding: EdgeInsets.all(15.sp),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: 'Anti-Phishing Code',
                                    fontWeight: FontWeight.w800,
                                    fontSize: 17.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  SizedBox(
                                    height: 10.sp,
                                  ),
                                  CustomText(
                                    label:
                                        "By setting up an Anti-Phising \ncode.you will be able to tell if \nyour notifications emails are \ncoming from our site.",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ],
                              ),
                              CustomSmallSizeButton(
                                label: antiPhishing.toString() == "1"
                                    ? "Enabled"
                                    : "Enable",
                                onTap: () {
                                  setState(() {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const AntiPhishingCode(),
                                      ),
                                    );
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: AppAllColours.blackLine,
                          thickness: 2.sp,
                        ),
                        Padding(
                          padding: EdgeInsets.all(15.sp),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: 'TwoFA',
                                    fontWeight: FontWeight.w800,
                                    fontSize: 17.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  SizedBox(
                                    height: 10.sp,
                                  ),
                                  CustomText(
                                    label:
                                        "Used for withdrawals and \nsecurity modifications",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ],
                              ),
                              CustomSmallSizeButton(
                                label: security.toString() == "1"
                                    ? "Email Enabled"
                                    : securitygoogle.toString() == "1"
                                        ? "Google Enabled"
                                        : security.toString() != "1" ||
                                                securitygoogle.toString() != "1"
                                            ? "Enable"
                                            : " Enabled",
                                onTap: () {
                                  setState(() {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const TwoFaView(),
                                      ),
                                    );
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  taeke() {}
}
