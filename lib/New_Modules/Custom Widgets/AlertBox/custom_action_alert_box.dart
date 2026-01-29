import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

customActionAlertBox(
    context,
    title,
    height,
    onTap,
    onTap1,
    lable,
    lable1,
    ) {
  return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          titlePadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20.sp)),
          ),
          backgroundColor: AppAllColours.backgroundColor,
          title: Column(
            children: [
              SizedBox(
                height: 15.sp,
              ),
              Align(
                alignment: Alignment.center,
                child: CustomText(
                  label: title,
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  fontColour: AppAllColours.text,
                ),
              ),
              Divider(
                color: AppAllColours.blackLine,
                thickness: 2.sp,
              ),
            ],
          ),
          content: Padding(
            padding: EdgeInsets.all(15.sp),
            child: CustomText(
              label: 'Select and Upload Image',
              fontWeight: FontWeight.w600,
              fontFamily: 'Manrope',
              fontSize: 15.sp,
              fontColour: AppAllColours.text,
            ),
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomSmallSizeButton(
                  label: lable,
                  onTap: onTap,
                  width: 25.w,
                ),
                CustomSmallSizeButton(
                  label: lable1,
                  onTap: onTap1,
                  width: 25.w,
                ),
              ],
            )
          ],
        );
      });
}

