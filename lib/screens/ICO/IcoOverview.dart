// ignore_for_file: avoid_print, file_names

import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:cryptoandcoapp/widgets/theme_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../api/api_utils.dart';
import '../../api/model/icoOverviewModel.dart';
import '../../custom/colors.dart';
import '../../custom/customappbar.dart';
import '../../widgets/darkcolor.dart';
import 'IcoBUyToken.dart';

class IcoOverview extends StatefulWidget {
  const IcoOverview({super.key});

  @override
  State<IcoOverview> createState() => _IcoOverviewState();
}

class _IcoOverviewState extends State<IcoOverview> {


  ApiUtils api = ApiUtils();
  bool loading = false;
 icoOverviewDetailsResponse userDetailValues;
@override
  void initState() {
    super.initState();
    loading = true;
    getUserDetails();
  }



  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
          statusBarColor:DarkColor.app_background,
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light),
    );
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeModel())],
      child: Consumer<ThemeModel>(
        builder: (context, model1, _) {
           return SafeArea(
              child: Scaffold(
                backgroundColor:DarkColor.app_background,
                appBar: customAppbar( 'Overview', context),
                body: Padding(
                  padding:  EdgeInsets.all(15.sp),
                  child: Column(
                    children: [
                      Container(
                         width: 100.w,
                        decoration: BoxDecoration(
                            border: Border.all
                              (color: DarkColor.white,width: 1.5.sp),
                            borderRadius:
                            BorderRadius.circular(15.sp),
                            color: DarkColor.filltext),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding:  EdgeInsets.all(15.sp),
                              child: Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15.sp),
                                        border: Border.all(
                                            color: AppColors.white,
                                            width: 1.5.sp),
                                        color: DarkColor.app_background
                                    ),
                                    child: SvgPicture.asset('assets/side/overview.svg',
                                      width: 8.w,
                                      height: 5.h,),
                                  ),
                                  SizedBox(
                                    width: 25.sp,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                     children: [
                                      Text(
                                        'Total Token',
                                        style: GoogleFonts.lexendDeca(
                                            fontSize: 17.sp,
                                            color: AppColors.white
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10.sp,
                                      ),
                                      Text(
                                        userDetailValues == null ? "" :    userDetailValues.tokenSupply.toString() ,
                                        style: GoogleFonts.lexendDeca(
                                            fontSize: 16.sp,
                                            color: DarkColor.lim
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 0.2.h,
                              width: 100.w,
                              color:DarkColor.line,
                            ),
                            Padding(
                              padding:  EdgeInsets.all(15.sp),
                              child: Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15.sp),
                                        border: Border.all(
                                            color: AppColors.white,
                                            width: 1.5.sp),
                                        color: DarkColor.app_background
                                    ),
                                    child: SvgPicture.asset('assets/side/buytoken.svg',
                                      width: 5.w,
                                      height: 5.h,),
                                  ),
                                  SizedBox(
                                    width: 25.sp,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Purchased Token',
                                        style: GoogleFonts.lexendDeca(
                                            fontSize: 17.sp,
                                            color: AppColors.white
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10.sp,
                                      ),
                                      Text(
                                        userDetailValues == null ? "" :     userDetailValues.purhasedTokens.toString() ?? "",
                                        style: GoogleFonts.lexendDeca(
                                            fontSize: 15.sp,
                                            color: DarkColor.lim
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Container(
                            //   height: 0.2.h,
                            //   width: 100.w,
                            //   color:DarkColor.line,
                            // ),
                            // Padding(
                            //   padding:  EdgeInsets.all(15.sp),
                            //   child: Row(
                            //     children: [
                            //       Container(
                            //         decoration: BoxDecoration(
                            //             borderRadius: BorderRadius.circular(15.sp),
                            //             border: Border.all(
                            //                 color: AppColors.white,
                            //                 width: 1.5.sp),
                            //             color: DarkColor.app_background
                            //         ),
                            //         child: SvgPicture.asset('assets/side/withdraw.svg',
                            //           width: 8.w,
                            //           height: 5.h,),
                            //       ),
                            //       SizedBox(
                            //         width: 25.sp,
                            //       ),
                            //       Column(
                            //         crossAxisAlignment: CrossAxisAlignment.start,
                            //         children: [
                            //           Text(
                            //             'Current Token',
                            //             style: GoogleFonts.lexendDeca(
                            //                 fontSize: 17.sp,
                            //                 color: AppColors.white
                            //             ),
                            //           ),
                            //           Text(
                            //             userDetailValues == null ? "" :   userDetailValues.currentToken.toString() ?? "",
                            //             style: GoogleFonts.lexendDeca(
                            //                 fontSize: 16.sp,
                            //                 color: DarkColor.lim
                            //             ),
                            //           ),
                            //         ],
                            //       ),
                            //     ],
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                      SizedBox(height: 25.sp,),
                      BouncingWidget(
                        duration: const Duration(
                            microseconds: 50),
                        scaleFactor: 0.5,
                        onPressed: () async {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const IcoBuytoken(),
                            ),
                          );
                        },
                        child: Container(
                          height: 5.5.h,
                          width: 100.w,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(15.sp),
                              color: AppColors.button1_color),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Buy Token",
                              style:
                              GoogleFonts.lexendDeca(
                                  fontWeight: FontWeight.bold,
                                  color: DarkColor.app_background,
                                  fontSize: 16.sp),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ));
        },
      ),
    );
  }


getUserDetails() {
  api.IcoOverviewDetails().then((IcoOverviewModel res) async {

    setState(() {
      loading = false;
      if (res.status == true) {
        userDetailValues = res.response;


      } else {
      // showSuccessAlertDialog('alert', res.message.toString(),);
        loading = false;
      }
    });
  }).catchError((Object error) {
    print(error.toString());
    setState(() {
      loading = false;
    });
  });
}


}
