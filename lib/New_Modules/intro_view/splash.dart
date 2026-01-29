// ignore_for_file: library_private_types_in_public_api, avoid_print

import 'dart:async';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/before_login/home_before_login.dart';
import 'package:cryptoandcoapp/custom/face_login.dart';
import 'package:cryptoandcoapp/custom/shared_local.dart';
import 'package:flutter/material.dart';
import 'package:cryptoandcoapp/localization/localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool loaded = false;
  bool isFaceLockEnabled = false;

  @override
  void initState() {
    super.initState();
    loadData();
    print(isFaceLockEnabled.toString());
    onLocaleChange();
    getBiometricStatus();
  }

  Future<Timer> loadData() async {
    return Timer(const Duration(seconds: 3), onDoneLoading);
  }

  onDoneLoading() async {
    setState(() {
      loaded = true;
    });
    checkFirstSeen();
  }

  void onLocaleChange() async {
    setState(() {
      const AppLocalizationsDelegate().load(const Locale('en'));
    });
  }

  Future<void> getBiometricStatus() async {
    isFaceLockEnabled = await SharedLocal().readFaceLockStatus();

    if (isFaceLockEnabled) {
      print("Face Lock is enabled");
    } else {
      print("Face Lock is disabled");
    }
  }

  Future checkFirstSeen() async {
    if (isFaceLockEnabled) {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => const FaceLockLoginView()));
    } else {
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomeBeforeLogin()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppAllColours.backgroundColor,
        height: 100.h,
        child: Center(
            child: SvgPicture.asset(
              AppBasicImages.splashLogo,
          height: 55.h,
          width: 100.w,
        )),
      ),
    );
  }
}
