// ignore_for_file: file_names

import 'package:cryptoandcoapp/New_Modules/Basic_Modules/login.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/New_Modules/before_login/home_before_login.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

logOutAlertBoxBeforeLogin(BuildContext context) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext newContext) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15.sp)),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.sp),
            color: AppAllColours.backgroundColor,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.all(12.sp),
                child: Align(
                  alignment: Alignment.center,
                  child: CustomText(
                    label: "Alert",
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
                    label: "Are you sure you want to log out from the app?",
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        SystemNavigator.pop();
                      },
                      child: Container(
                        height: 4.h,
                        width: 25.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                          border: Border.all(
                            color: AppAllColours.text,
                            width: 5.sp,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: CustomText(
                            label: "YES",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            fontColour: AppAllColours.text,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(newContext);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeBeforeLogin(),
                          ),
                        );
                      },
                      child: Container(
                        height: 4.h,
                        width: 25.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                          border: Border.all(
                            color: AppAllColours.text,
                            width: 5.sp,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: CustomText(
                            label: "No",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            fontColour: AppAllColours.text,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15.sp),
            ],
          ),
        ),
      );
    },
  );
}

logOutAlertBoxAfterLogin(BuildContext context) {
  return showDialog(
    context: context,
    builder: (BuildContext newContext) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15.sp)),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.sp),
            color: AppAllColours.backgroundColor,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.all(12.sp),
                child: Align(
                  alignment: Alignment.center,
                  child: CustomText(
                    label: "Alert",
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
                    label: "Are you sure you want to log out from the app?",
                    fontWeight: FontWeight.normal,
                    fontSize: 16.sp,
                    fontColour: AppAllColours.text,
                  ),
                ),
              ),
              SizedBox(height: 15.sp),
              Padding(
                padding: EdgeInsets.only(left: 15.sp,right: 15.sp),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 4.h,
                        width: 25.w,
                        decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.all(Radius.circular(12.sp)),
                          border: Border.all(
                              color: AppAllColours.text,
                              width: 5.sp),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: CustomText(
                            label: "No",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            fontColour: AppAllColours.text,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(newContext);
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Login()),
                                (route) => false);
                      },
                      child: Container(
                        height: 4.h,
                        width: 25.w,
                        decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.all(Radius.circular(12.sp)),
                          border: Border.all(
                              color: AppAllColours.text,
                              width: 5.sp),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: CustomText(
                            label: "YES",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            fontColour: AppAllColours.text,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15.sp),
            ],
          ),
        ),
      );
    },
  );
}
