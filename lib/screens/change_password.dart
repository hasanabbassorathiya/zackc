// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/AlertBox/custom_alert_box.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:flutter/material.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/custom/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'Security_view.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  _ChangePasswordState createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final changePasswordFormKey = GlobalKey<FormState>();
  FocusNode o_passFocus = FocusNode();
  FocusNode n_passFocus = FocusNode();
  FocusNode c_passFocus = FocusNode();
  TextEditingController old_pass = TextEditingController();
  TextEditingController con_pass = TextEditingController();
  TextEditingController new_pass = TextEditingController();
  bool o_passwordVisible = true;
  bool n_passwordVisible = true;
  bool c_passwordVisible = true;
  bool loading = false;
  ApiUtils apiUtils = ApiUtils();
  bool isNotesOpen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppAllColours.backgroundColor,
        appBar: customAppbar('Change Password', context),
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
                    child: Form(
                      key: changePasswordFormKey,
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.sp)),
                              color: AppAllColours.container,
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.all(8.sp),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextFormField(
                                        controller: old_pass,
                                        focusNode: o_passFocus,
                                        obscureText: o_passwordVisible,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15.sp,
                                          color: AppAllColours.text,
                                        ),
                                        keyboardType: TextInputType.number,
                                        cursorColor: AppAllColours.blackLine,
                                        onFieldSubmitted: (term) {
                                          n_passFocus.unfocus();
                                          FocusScope.of(context)
                                              .requestFocus(n_passFocus);
                                        },
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "Current Password is required";
                                          } else if (value.trim().toString() ==
                                              "") {
                                            return "Current Password is required";
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                            filled: true,
                                            suffixIcon: IconButton(
                                              color: AppColors.underline,
                                              icon: o_passwordVisible
                                                  ? Icon(
                                                      Icons.visibility_off,
                                                      color: AppAllColours
                                                          .hintText,
                                                      size: 20.sp,
                                                    )
                                                  : Icon(
                                                      Icons.visibility,
                                                      color: AppAllColours
                                                          .hintText,
                                                      size: 20.sp,
                                                    ),
                                              onPressed: () {
                                                setState(() {
                                                  o_passwordVisible =
                                                      !o_passwordVisible;
                                                });
                                              },
                                            ),
                                            fillColor: AppAllColours.container,
                                            hintText:
                                                "Enter Your Current Password",
                                            hintStyle: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.5.sp,
                                              color: AppAllColours.hintText,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(10.sp)),
                                              borderSide: BorderSide.none,
                                            ),
                                            isDense: true,
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                    horizontal: 15.sp,
                                                    vertical: 15.sp)),
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(
                                  color: AppAllColours.blackLine,
                                  thickness: 2.sp,
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.sp),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextFormField(
                                        controller: new_pass,
                                        focusNode: n_passFocus,
                                        obscureText: n_passwordVisible,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15.sp,
                                          color: AppAllColours.text,
                                        ),
                                        keyboardType: TextInputType.number,
                                        cursorColor: AppAllColours.blackLine,
                                        onFieldSubmitted: (term) {
                                          c_passFocus.unfocus();
                                          FocusScope.of(context)
                                              .requestFocus(c_passFocus);
                                        },
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "New Password is required";
                                          } else if (value.trim().toString() ==
                                              "") {
                                            return "New Password is required";
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                            suffixIcon: IconButton(
                                              color: AppColors.underline,
                                              icon: n_passwordVisible
                                                  ? Icon(
                                                      Icons.visibility_off,
                                                      color: AppAllColours
                                                          .hintText,
                                                      size: 20.sp,
                                                    )
                                                  : Icon(
                                                      Icons.visibility,
                                                      color: AppAllColours
                                                          .hintText,
                                                      size: 20.sp,
                                                    ),
                                              onPressed: () {
                                                setState(() {
                                                  n_passwordVisible =
                                                      !n_passwordVisible;
                                                });
                                              },
                                            ),
                                            filled: true,
                                            fillColor: AppAllColours.container,
                                            hintText: "Enter Your New Password",
                                            hintStyle: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.5.sp,
                                              color: AppAllColours.hintText,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(10.sp)),
                                              borderSide: BorderSide.none,
                                            ),
                                            isDense: true,
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                    horizontal: 15.sp,
                                                    vertical: 15.sp)),
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(
                                  color: AppAllColours.blackLine,
                                  thickness: 2.sp,
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.sp),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextFormField(
                                        controller: con_pass,
                                        focusNode: c_passFocus,
                                        obscureText: c_passwordVisible,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15.sp,
                                          color: AppAllColours.text,
                                        ),
                                        keyboardType: TextInputType.number,
                                        cursorColor: AppAllColours.blackLine,
                                        onFieldSubmitted: (term) {
                                          c_passFocus.unfocus();
                                          FocusScope.of(context)
                                              .requestFocus(c_passFocus);
                                        },
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "Confirm Password is required";
                                          } else if (value.trim().toString() ==
                                              "") {
                                            return "Confirm Password is required";
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                            suffixIcon: IconButton(
                                              color: AppColors.underline,
                                              icon: c_passwordVisible
                                                  ? Icon(
                                                      Icons.visibility_off,
                                                      color: AppAllColours
                                                          .hintText,
                                                      size: 20.sp,
                                                    )
                                                  : Icon(
                                                      Icons.visibility,
                                                      color: AppAllColours
                                                          .hintText,
                                                      size: 20.sp,
                                                    ),
                                              onPressed: () {
                                                setState(() {
                                                  c_passwordVisible =
                                                      !c_passwordVisible;
                                                });
                                              },
                                            ),
                                            filled: true,
                                            fillColor: AppAllColours.container,
                                            hintText:
                                                "Enter Your Confirm Password",
                                            hintStyle: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.5.sp,
                                              color: AppAllColours.hintText,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(10.sp)),
                                              borderSide: BorderSide.none,
                                            ),
                                            isDense: true,
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                    horizontal: 15.sp,
                                                    vertical: 15.sp)),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10.sp,
                          ),
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isNotesOpen = !isNotesOpen;
                                  });
                                },
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: Icon(
                                    Icons.info,
                                    color: AppAllColours.hintText,
                                    size: 20.sp,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10.sp,
                              ),
                              Column(
                                children: [
                                  isNotesOpen
                                      ? Container(
                                          decoration: BoxDecoration(
                                              color: AppAllColours.container,
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(15.sp))),
                                          child: Padding(
                                            padding: EdgeInsets.all(15.sp),
                                            child: Align(
                                              alignment: Alignment.topLeft,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  CustomText(
                                                    label: 'Notes :',
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 16.sp,
                                                    fontColour:
                                                        AppAllColours.text,
                                                  ),
                                                  SizedBox(height: 15.sp),
                                                  CustomText(
                                                    label:
                                                        "The Password must be 8-30 characters, and include a number, a symbol, a lower and a upper case letter",
                                                    fontWeight: FontWeight.w800,
                                                    fontSize: 15.sp,
                                                    fontColour:
                                                        AppAllColours.hintText,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        )
                                      : Container(),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.sp,
                          ),
                          CustomLargeSizeButton(
                            width: 100.w,
                            label: "Update",
                            onTap: () {
                              setState(() {
                                FocusScope.of(context)
                                    .requestFocus(FocusNode());
                                if (changePasswordFormKey.currentState
                                    .validate()) {
                                  changePassword();
                                } else {
                                  setState(() {});
                                }
                              });
                            },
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
        ));
  }

  changePassword() {
    setState(() {
      loading = true;
    });
    apiUtils
        .changePassword(old_pass.text, new_pass.text, con_pass.text)
        .then((CommonResponse commonData) {
      setState(() {
        loading = false;
        if (commonData.status == true) {
          customSuccessDialog(commonData.message.toString(), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const SecurityPage(),
              ),
            );
          }, context);
        } else {
          customErrorDialog(commonData.message.toString(), context);
        }
      });
    }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }
}
