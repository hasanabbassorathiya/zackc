import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomSmallButton extends StatelessWidget {
  final String label;
  final Color color;
  final void Function() onTap;

  const CustomSmallButton(
      {super.key,
         required this.color,
         required this.label,
         required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.sp),
        height: 5.h,
        width: 25.w,
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(10.sp)),
        child: Center(
            child: Text(
              label,
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.5.sp),
            )),
      ),
    );
  }
}
class CustomLargeButton extends StatelessWidget {
  final String label;
  final Color color;
  final double width;
  final void Function() onTap;

  const CustomLargeButton(
      {super.key,
        required this.color,
        required this.label,
        required this.onTap,
        this.width = 100});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.sp),
        height: 6.5.h,
        width: width,
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(15.sp)),
        child: Center(
            child: Text(
              label,
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.5.sp),
            )),
      ),
    );
  }
}