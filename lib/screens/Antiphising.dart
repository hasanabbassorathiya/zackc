// ignore_for_file: file_names, library_private_types_in_public_api

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/AlertBox/custom_alert_box.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/GetAnti.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:cryptoandcoapp/screens/Security_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AntiPhishingCode extends StatefulWidget {
  const AntiPhishingCode({super.key});

  @override
  _AntiPhishingCodeState createState() => _AntiPhishingCodeState();
}

class _AntiPhishingCodeState extends State<AntiPhishingCode> {
  bool loading = false;
  TextEditingController phishingCode = TextEditingController();
  TextEditingController newPhishingCode = TextEditingController();
  ApiUtils apiUtils = ApiUtils();
  String antiCode;
  bool antiPressed = false;

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      loading = true;
      getAntiData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppAllColours.backgroundColor,
      appBar: customAppbar("Anti Phishing Code", context),
      body: Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing: loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(15.sp),
                  child: antiPhishingUi(),
                ),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  antiPhishingUi() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Center(
              child: Container(
                height: 22.h,
                width: 55.w,
                padding: EdgeInsets.all(15.sp),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                  color: AppAllColours.buttonBg,
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: EdgeInsets.only(top: 10.sp),
                child: Container(
                  height: 22.h,
                  width: 54.w,
                  padding: EdgeInsets.all(15.sp),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                    color: AppAllColours.container,
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: EdgeInsets.only(top: 20.sp),
                child: SvgPicture.asset(
                  'assets/basic/Logo1.svg',
                  height: 18.h,
                  width: 15.w,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 20.sp,
        ),
        Container(
          padding: EdgeInsets.all(15.sp),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15.sp)),
            color: AppAllColours.container,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                label: 'What is an Anti-Phishing Code?',
                fontWeight: FontWeight.w800,
                fontSize: 17.sp,
                fontColour: AppAllColours.text,
              ),
              SizedBox(
                height: 15.sp,
              ),
              CustomText(
                label:
                    'An Anti-phishing Code is a code that helps to prevent phishing attempts from fake our site websites  or email addresses',
                fontWeight: FontWeight.w500,
                fontSize: 15.5.sp,
                fontColour: AppAllColours.text,
              ),
            ],
          ),
        ),
        SizedBox(
          height: 15.sp,
        ),
        Container(
          padding: EdgeInsets.all(15.sp),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15.sp)),
            color: AppAllColours.container,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                label: 'How does it works?',
                fontWeight: FontWeight.w800,
                fontSize: 17.sp,
                fontColour: AppAllColours.text,
              ),
              SizedBox(
                height: 15.sp,
              ),
              CustomText(
                label:
                    'Once you\'ve set your unique Anti-Phishing Code, it will be included in all genuine our site emails',
                fontWeight: FontWeight.w500,
                fontSize: 15.5.sp,
                fontColour: AppAllColours.text,
              ),
            ],
          ),
        ),
        SizedBox(
          height: 15.sp,
        ),
        Visibility(
          visible: antiPressed,
          child: Column(
            children: [
              TextFormField(
                  textAlign: TextAlign.start,
                  keyboardType: TextInputType.number,
                  controller: phishingCode,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15.sp,
                    color: AppAllColours.text,
                  ),
                  cursorColor: AppAllColours.blackLine,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z]")),
                  ],
                  maxLength: 30,
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: AppAllColours.container,
                      hintText: "Old code",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.5.sp,
                        color: AppAllColours.hintText,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10.sp)),
                        borderSide: BorderSide.none,
                      ),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 15.sp, vertical: 15.sp)),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter antiPhishingCode";
                    }
                    return null;
                  }),
              SizedBox(
                height: 15.sp,
              ),
              TextFormField(
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15.sp,
                    color: AppAllColours.text,
                  ),
                  keyboardType: TextInputType.number,
                  cursorColor: AppAllColours.blackLine,
                  controller: newPhishingCode,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z]")),
                  ],
                  maxLength: 30,
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: AppAllColours.container,
                      hintText: "New code",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.5.sp,
                        color: AppAllColours.hintText,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10.sp)),
                        borderSide: BorderSide.none,
                      ),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 15.sp, vertical: 15.sp)),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter antiPhishingCode";
                    }
                    return null;
                  }),
              SizedBox(
                height: 15.sp,
              ),
              CustomLargeSizeButton(
                label: "Update Anti-Phishing Code",
                onTap: () {
                  setState(() {
                    if (newPhishingCode.text.isNotEmpty) {
                      setState(() {
                        loading = true;
                        updateAntiPhishingCode(newPhishingCode.text);
                      });
                    }
                  });
                },
                width: 100.w,
              ),
            ],
          ),
        ),
        Visibility(
          visible: !antiPressed,
          child: Column(
            children: [
              TextFormField(
                  textAlign: TextAlign.start,
                  controller: phishingCode,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15.sp,
                    color: AppAllColours.text,
                  ),
                  keyboardType: TextInputType.number,
                  cursorColor: AppAllColours.blackLine,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z]")),
                  ],
                  maxLength: 30,
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: AppAllColours.container,
                      hintText: "Enter the  code",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.5.sp,
                        color: AppAllColours.hintText,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10.sp)),
                        borderSide: BorderSide.none,
                      ),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 15.sp, vertical: 15.sp)),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter antiPhishingCode";
                    }
                    return null;
                  }),
              SizedBox(
                height: 15.sp,
              ),
              CustomLargeSizeButton(
                label: "Create Anti-Phishing Code",
                onTap: () {
                  setState(() {
                    if (phishingCode.text.isNotEmpty) {
                      setState(() {
                        loading = true;
                        doEnableAntiPhishingCode(phishingCode.text);
                      });
                    }
                  });
                },
                width: 100.w,
              ),
            ],
          ),
        ),
      ],
    );
  }

  doEnableAntiPhishingCode(String phishingcode) {
    apiUtils.doAntiPhishingCode(phishingcode).then((CommonResponse response) {
      setState(() {
        if (response.status == true) {
          loading = false;
          phishingCode.clear();
          customSuccessDialog(response.message.toString(), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const SecurityPage(),
              ),
            );
          }, context);
        } else {
          loading = false;
          customErrorDialog(response.message.toString(), context);
        }
      });
    }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }

  updateAntiPhishingCode(String newPhishingcode) {
    apiUtils
        .updateAntiPhishingCode(newPhishingcode)
        .then((CommonResponse response) {
      setState(() {
        if (response.status == true) {
          loading = false;
          customSuccessDialog(response.message.toString(), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const SecurityPage(),
              ),
            );
          }, context);
        } else {
          loading = false;
          customErrorDialog(response.message.toString(), context);
        }
      });
    }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }

  getAntiData() {
    apiUtils.getAntiData().then((GetAntiData response) {
      setState(() {
        if (response.status == true) {
          loading = false;
          antiCode = response.toString();
          phishingCode.text = response.response ?? '';
          setState(() {
            antiPressed = true;
          });
                } else {
          loading = false;
        }
      });
    }).catchError((e) {
      if (mounted) {
        setState(() => loading = false);
      }
      customErrorDialog(e.toString(), context);
    });
  }
}
