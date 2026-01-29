// ignore_for_file: camel_case_types

import 'package:cryptoandcoapp/New_Modules/Basic_Modules/login.dart';
import 'package:cryptoandcoapp/New_Modules/Basic_Modules/register.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class LoginDisplayPage extends StatefulWidget {
  const LoginDisplayPage({super.key});

  @override
  State<LoginDisplayPage> createState() => _LoginDisplayPageState();
}

class _LoginDisplayPageState extends State<LoginDisplayPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppAllColours.backgroundColor,
      body: Center(
        child: Container(
          height: 25.h,
          width: 85.w,
          padding: EdgeInsets.all(15.sp),
          decoration: BoxDecoration(
              border: Border.all(color: AppAllColours.container, width: 0.4),
              borderRadius: BorderRadius.circular(25.sp),
              color: AppAllColours.container),
          child: Column(
            children: [
              SizedBox(
                height: 15.sp,
              ),
              Align(
                alignment: Alignment.center,
                child: CustomText(
                  label: 'Sign in to perform \n further actions',
                  fontWeight: FontWeight.w600,
                  fontSize: 17.sp,
                  fontColour: AppAllColours.text,
                ),
              ),
              SizedBox(
                height: 20.sp,
              ),
              CustomLargeSizeButton(
                label: "Sign in",
                color: AppAllColours.buttonBg,
                width: 85.w,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Login(),
                    ),
                  );
                },
              ),
              SizedBox(
                height: 20.sp,
              ),
              Text.rich(TextSpan(
                  text: "Don't have an Account ?  ",
                  style: GoogleFonts.lexendDeca(
                    fontSize: 16.sp,
                    color: AppAllColours.hintText,
                  ),
                  children: <InlineSpan>[
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Register()),
                          );
                        },
                      text: "Sign up",
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        decoration: TextDecoration.underline,
                        color: AppAllColours.text,
                      ),
                    )
                  ])),
            ],
          ),
        ),
      ),
    );
  }
}
