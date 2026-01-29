// ignore_for_file: file_names

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'IcoBUyToken.dart';
import 'IcoHistory.dart';
import 'IcoStages.dart';
import 'TokenDistribution.dart';

class IcoDashboard extends StatefulWidget {
  const IcoDashboard({super.key});

  @override
  State<IcoDashboard> createState() => _IcoDashboardState();
}

bool loading = false;

class _IcoDashboardState extends State<IcoDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: <Widget>[
        AbsorbPointer(
          absorbing: loading,
          child: Opacity(
            opacity: loading ? 0.9 : 1.0,
            child: Padding(
              padding: EdgeInsets.all(15.sp),
              child: Center(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const TokenDistribution(),
                              ),
                            );
                          },
                          child: Container(
                            width: 40.w,
                            padding: EdgeInsets.all(15.sp),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.sp)),
                              color: AppAllColours.container,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  AppAfterLoginImages.icoOverview,
                                  height: 20.sp,
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                                Align(
                                  alignment: Alignment.center,
                                  child: CustomText(
                                    label: "Overview",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const IcoStages(),
                              ),
                            );
                          },
                          child: Container(
                            width: 40.w,
                            padding: EdgeInsets.all(15.sp),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.sp)),
                              color: AppAllColours.container,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  AppAfterLoginImages.icoStage,
                                  height: 20.sp,
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                                Align(
                                  alignment: Alignment.center,
                                  child: CustomText(
                                    label: 'ICO Stage',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 25.sp,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const IcoHistory(),
                              ),
                            );
                          },
                          child: Container(
                            width: 40.w,
                            padding: EdgeInsets.all(15.sp),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.sp)),
                              color: AppAllColours.container,
                            ),
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  AppAfterLoginImages.icoPurchasedHistory,
                                  height: 20.sp,
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                                Align(
                                  alignment: Alignment.center,
                                  child: CustomText(
                                    label: 'Purchased \nHistory',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const IcoBuytoken(),
                              ),
                            );
                          },
                          child: Container(
                            width: 40.w,
                            padding: EdgeInsets.all(15.sp),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.sp)),
                              color: AppAllColours.container,
                            ),
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  AppAfterLoginImages.icoBuyToken,
                                  height: 20.sp,
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                                Align(
                                  alignment: Alignment.center,
                                  child: CustomText(
                                    label: 'Buy Token',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        CustomLoader(isloading: loading)
      ],
    ));
  }
}
