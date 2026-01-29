
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:toastification/toastification.dart';

Future<void> customErrorDialog(String message, BuildContext context) async {
  showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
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
                      CustomSmallSizeButton(
                        color: AppAllColours.buttonBg,
                          label: 'Try Again',
                          onTap: () {
                            Navigator.of(context).pop();
                          }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      });
}

Future<void> customSuccessDialog(
    String message, VoidCallback onSuccessTap, BuildContext context) async {
  showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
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
                      label: "Success",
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
                      CustomSmallSizeButton(
                          color: AppAllColours.buttonBg,
                          label: 'Ok',
                          onTap: onSuccessTap),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      });
}

class CustomToast {
  static void show({
    required String msg,
    required BuildContext context,
    int timeInSecForIosWeb = 5,
  }) {
    Toastification().show(
      context: context,
      alignment: Alignment.topCenter,
      title: Text(msg, style: TextStyle(fontSize: 16.sp, color: AppAllColours.text)),
      type: ToastificationType.info,
      style: ToastificationStyle.flat,
      autoCloseDuration: Duration(seconds: timeInSecForIosWeb),
    );
  }
}
