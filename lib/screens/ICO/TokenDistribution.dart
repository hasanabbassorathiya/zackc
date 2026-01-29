// ignore_for_file: missing_return, unused_local_variable, avoid_print, file_names

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../api/api_utils.dart';
import '../../api/model/ICOChart.dart';
import '../../api/model/icoOverviewModel.dart';
import '../../custom/colors.dart';
import '../../custom/customappbar.dart';
import '../../widgets/darkcolor.dart';
import '../../widgets/theme_model.dart';
class TokenDistribution extends StatefulWidget {
  const TokenDistribution({super.key});

  @override
  State<TokenDistribution> createState() => _TokenDistributionState();
}

class _TokenDistributionState extends State<TokenDistribution> {


  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  List<TokensaleResponse> userDetailValues = [];

   List<List<double>> yValues = [];
  bool loading = false;
  var amount = "";
  var month = "";
  icoOverviewDetailsResponse? userDetailValuess;
  ApiUtils api = ApiUtils();
  @override
  void initState() {
     super.initState();
    getUserDetails();
     getUserDetailss();
  }
  getUserDetailss() {
    api.IcoOverviewDetails().then((IcoOverviewModel res) async {

      setState(() {
        loading = false;
        if (res.status == true && res.response != null) {
          userDetailValuess = res.response;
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
  getUserDetails() {
    api.TokenChart().then((IcochartModel res) async {
      setState(() {
        loading = false;
        if (res.status == true && res.response != null && res.response!.isNotEmpty) {
          userDetailValues = res.response!;
          month = res.response!.first.monthOnly?.toString() ?? '';
          for (var data in res.response!) {
            yValues.add([double.parse(data.dateOnly.toString()),double.parse(data.creditAmnt.toString())]);
            amount = data.creditAmnt.toString();
            print(amount.toString()); // only first value
          }
        } else {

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
                key: _scaffoldKey,
                body: Stack(
                  children: <Widget>[
                    Padding(
                      padding:  EdgeInsets.all(15.sp),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Container(
                              width: 100.w,
                              decoration: BoxDecoration(
                                  // border: Border.all
                                  //   (color: DarkColor.white,width: 1.5.sp),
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

                                          child: SvgPicture.asset('assets/side/overview.svg',
                                            color: DarkColor.white,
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
                                              userDetailValuess?.tokenSupply?.toString() ?? "" ,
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
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10.0,right: 10.0),
                                    child: Container(
                                      height: 3.sp,
                                      width: 100.w,
                                      color:DarkColor.line,
                                    ),
                                  ),

                                  Padding(
                                    padding:  EdgeInsets.all(15.sp),
                                    child: Row(
                                      children: [
                                        Container(

                                          child: SvgPicture.asset('assets/side/buytoken.svg',
                                            width: 8.w,
                                            color: DarkColor.white,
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
                                              userDetailValuess?.purhasedTokens?.toString() ?? "",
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
                                  //             userDetailValuess == null ? "" :   userDetailValuess.currentToken.toString() ?? "",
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
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Token Distribution',
                                style: GoogleFonts.lexendDeca(
                                    fontSize: 17.sp,
                                    color: AppColors.white
                                ),
                              ),
                            ),
                            SizedBox(height: 25.sp,),
                            Row(
                              children: [
                                RotatedBox(
                                  quarterTurns: 3,
                                  child: Text(
                                    "Token Sale",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.underline,
                                        fontSize: 16.sp),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.all(15.sp),
                                  color: AppColors.underline,
                                   width: 85.w,
                                  height: 50.h,
                                  child: LineChart(
                                    LineChartData(
                                        minX: 1,
                                        maxX: 30,
                                        maxY: 4000,
                                        minY: 0,
                                        titlesData: FlTitlesData(
                                          rightTitles: AxisTitles(
                                              sideTitles: SideTitles(showTitles: false,interval: 1,
                                                getTitlesWidget: (value, meta) {
                                                  return bottomTitleWidgets(
                                                    value,
                                                    meta,
                                                    120.0,
                                                  );
                                                },
                                              )
                                          ),
                                          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false,interval: 1,
                                            getTitlesWidget: (value, meta) {
                                              return bottomTitleWidgets(
                                                value,
                                                meta,
                                                120.0,
                                              );
                                            },
                                          )),
                                        ),
                                        borderData: FlBorderData(show: false),
                                        lineBarsData: [
                                      LineChartBarData(
                                          color: DarkColor.buttony,
                                          spots: yValues.map((data) => FlSpot(data[0], data[1])).toList())
                                    ]),
                                  ),
                                ),
                              ],
                            )            ,
                            Text(
                              month.toString() ?? "",
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.underline,
                                  fontSize: 16.sp),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ));
        },
      ),
    );


  }

  Widget bottomTitleWidgets(double value, TitleMeta meta, double chartWidth) {
    final style = TextStyle(
      fontWeight: FontWeight.bold,
      color: AppColors.white,
      fontFamily: 'Digital',
      fontSize: 18 * chartWidth / 500,
    );
    return Text(value.toString(), style: style);
  }
}
