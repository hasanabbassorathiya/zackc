
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class CustomLoader extends StatelessWidget {
  final bool isloading;
  const CustomLoader({super.key, this.isloading = false});


  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isloading,
      child: Center(
          child: SizedBox(
              height: 30.sp,
              width: 30.sp,
              child: Image.asset("assets/Loader_Gif/crypto and co loader.gif"))),
    );
  }
}