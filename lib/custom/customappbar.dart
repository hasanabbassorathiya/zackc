import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';




PreferredSizeWidget  customAppbar(title,context){
  return PreferredSize(
    preferredSize: Size.fromHeight(8.h),
    child: Padding(
      padding: EdgeInsets.only(top: 4.h,left: 2.w,right: 2.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: SvgPicture.asset(
                AppBeforeLoginImages.backIcon,
                height: 22.sp,
              )
          ),
          CustomText(
            label:title,
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
            fontColour: AppAllColours.text,
          ),
          SizedBox(
            width: 28.sp,
          ),
        ],
      ),
    ),
  );
}

customAlertBox(
    context, title,child,double height) {
  return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) =>
            Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(15.sp)),
              ),
              insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
               child: Container(
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(16.sp),
                   color: AppAllColours.backgroundColor,
                 ),
                 height: height,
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
                         child: child),
                   ],
                 ),
               ),


            ),
      ));
}

