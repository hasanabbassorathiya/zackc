import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:cryptoandcoapp/screens/IEO/BuyToken.dart';
import 'package:cryptoandcoapp/screens/IEO/TokenHisory.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../api/api_utils.dart';
import '../../api/model/IEOLaunchPadTwo.dart';
import '../../api/model/IcoStageModel.dart';
import '../../api/model/support_create_data.dart';
import '../../custom/colors.dart';
import '../../custom/custom_switch.dart';
import '../../custom/customappbar.dart';
import '../../widgets/darkcolor.dart';
import '../../widgets/theme_model.dart';

class LaunchPadTwo extends StatefulWidget {

  final String id;

  const LaunchPadTwo(this.id,{super.key});

  @override
  State<LaunchPadTwo> createState() => _LaunchPadTwoState();
}

class _LaunchPadTwoState extends State<LaunchPadTwo> {

  bool loading = false;
  final ScrollController _scrollController = ScrollController();
  ApiUtils apiUtils = ApiUtils();
  List<StageListResult> supportList = [];
  SupportResponse ticket = SupportResponse();
  String subject = " ", message = " ",pricee="",titlee ="",overview = "",currentcurrency ="";
  String startdate = " ", enddate = " ",tokenleft = " ",maxpurchase = " ",minpurchase = " ",tokenreq = " ",totalsupply = " ",currentprice = " ",availabletoken = " ";
  late FocusNode subecjtToNode;
  late FocusNode messageToNode;
  late ThemeModel viewModel;
  TextEditingController passtext = TextEditingController();

  @override
  void initState() {
    super.initState();
    subecjtToNode = FocusNode();
    messageToNode = FocusNode();
    loading = true;
    getSupportData(widget.id.toString());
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
          viewModel = model1;
          return SafeArea(
              child: Scaffold(
                backgroundColor:DarkColor.app_background,
                appBar: customAppbar( 'IEO Launchpad', context),
                body:Stack(
                  children: <Widget>[
                    AbsorbPointer(
                      absorbing: loading,
                      child: Opacity(
                        opacity: loading ? 0.5 : 1.0,
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: Padding(
                            padding: EdgeInsets.all(15.sp),
                            child:  supportUI(model1),
                          ),
                        ),
                      ),
                    ),
                    CustomLoader(isloading: loading)
                  ],
                ), ));
        },
      ),
    );
  }
  Widget supportUI(model1) {
    return Column(
      children: <Widget>[
        Container(
          padding: EdgeInsets.all(15.sp),
          // decoration: BoxDecoration(
          //   color: DarkColor.filltext,
          //   borderRadius: BorderRadius.circular(15.sp),
          //   border: Border.all(
          //     color: Colors.white,
          //     width: 1.5.sp,
          //   ),
          // ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        'assets/basic/launchpad.svg',
                        height: 10.h,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            titlee
                                    .toString() ==
                                    "" ||
                                titlee
                                    .toString() ==
                                    "null"
                                ? "-"
                                : titlee
                                .toString(),
                            style: GoogleFonts.lexendDeca(
                              color: DarkColor.white,
                              fontSize: 18.sp,
                            ),
                          ),
                          Text(
                            pricee
                                    .toString() ==
                                    "" ||
                                pricee
                                    .toString() ==
                                    "null"
                                ? "-"
                                : pricee
                                .toString(),
                            style: GoogleFonts.lexendDeca(
                              color: DarkColor.white,
                              fontSize: 16.sp,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        width: 30,
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height:1.0,
                          color: DarkColor.hint,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          "Project Overview",
                          style: GoogleFonts.lexendDeca(
                            color:  DarkColor.lim,
                            fontSize: 20.sp,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          overview.toString(),
                          style: GoogleFonts.lexendDeca(
                            color:  DarkColor.white,
                            fontSize: 16.sp,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          height:1.2,
                          color: DarkColor.hint,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Start date",
                        style: GoogleFonts.lexendDeca(
                          color:  DarkColor.lim,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        "End Date",
                        style: GoogleFonts.lexendDeca(
                          color:  DarkColor.lim,
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        startdate.toString() == "" ||
                            startdate.toString() == "null"
                            ? "-"
                            : " $startdate",
                        style: GoogleFonts.lexendDeca(
                          color:  DarkColor.white,
                          fontSize: 15.sp,
                        ),
                      ),
                      Text(
                        enddate
                                .toString() ==
                                "" ||
                            enddate
                                .toString() ==
                                "null"
                            ? "-"
                            : enddate,
                        style: GoogleFonts.lexendDeca(
                          color:  DarkColor.white,
                          fontSize: 15.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: 15.sp,
              ),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total Supply",
                        style: GoogleFonts.lexendDeca(
                          color:  DarkColor.lim,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        "Token Left",
                        style: GoogleFonts.lexendDeca(
                          color:  DarkColor.lim,
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        totalsupply
                                .toString() ==
                                "" ||
                            totalsupply
                                .toString() ==
                                "null"
                            ? "-"
                            : totalsupply
                            .toString(),
                        style: GoogleFonts.lexendDeca(
                          color:  DarkColor.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp,
                        ),
                      ),
                      Text(
                        tokenleft
                                .toString() ==
                                "" ||
                            tokenleft
                                .toString() ==
                                "null"
                            ? "-"
                            : tokenleft
                            .toString(),
                        style: GoogleFonts.lexendDeca(
                          color: DarkColor.white,
                          fontSize: 15.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: 15.sp,
              ),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Min. Purchase",
                        style: GoogleFonts.lexendDeca(
                          color:  DarkColor.lim,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        "Max. Purchase",
                        style: GoogleFonts.lexendDeca(
                          color:  DarkColor.lim,
                          fontSize: 16.sp,
                        ),
                      ),

                    ],
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        minpurchase
                                .toString() ==
                                "" ||
                            minpurchase
                                .toString() ==
                                "null"
                            ? "-"
                            : minpurchase
                            .toString(),
                        style: GoogleFonts.lexendDeca(
                          color: DarkColor.white,
                          fontSize: 15.sp,
                        ),
                      ),
                      Text(
                        maxpurchase
                                .toString() ==
                                "" ||
                            maxpurchase
                                .toString() ==
                                "null"
                            ? "-"
                            : maxpurchase
                            .toString(),
                        style: GoogleFonts.lexendDeca(
                          color: DarkColor.white,
                          fontSize: 15.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: 15.sp,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BouncingWidget(
                    duration: const Duration(microseconds: 50),
                    scaleFactor: 0.5,
                    onPressed: () async {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => IEOBuyToken(currentcurrency.toString())));
                    },
                    child: Container(
                      height: 5.5.h,
                      width: 40.w,
                      decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.circular(15.sp),
                          color: AppColors.button1_color),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Buy Token',
                          style: GoogleFonts.lexendDeca(
                              fontWeight: FontWeight.w400,
                              color: DarkColor.white, fontSize: 16.sp),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                  BouncingWidget(
                    duration: const Duration(microseconds: 50),
                    scaleFactor: 0.5,
                    onPressed: () async {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => IEOTokenHistory(
                          availabletoken.toString()
                      )));
                    },
                    child: Container(
                      height: 5.5.h,
                      width: 40.w,
                      decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.circular(15.sp),
                          color: AppColors.button1_color),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Token History',
                          style: GoogleFonts.lexendDeca(
                              fontWeight: FontWeight.w400,
                              color: DarkColor.white, fontSize: 16.sp),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              )


            ],
          ),
        ),
      ],
    );
  }

  getSupportData(String id) {
    apiUtils.getLaunchTwo(id).then((IeoLaunchpadTwo response) {
      setState(() {
        if (response.status == true && response.response?.ieoDetails != null) {
          loading = false;
          final details = response.response!.ieoDetails!;
          pricee = details.description.toString();
          titlee = details.title.toString();
          overview = details.overview.toString();
          startdate = details.startDate.toString();
          enddate = details.endDate.toString();
          tokenleft = details.tokenLeft.toString();
          maxpurchase = details.maxPurchase.toString();
          minpurchase = details.minPurchase.toString();
          tokenreq = details.tokenLeft.toString();
          totalsupply = details.totalSupply.toString();
          currentprice = details.priceCurrency.toString();
          availabletoken = details.tokenSymbol.toString();
          currentcurrency = details.tokenSymbol.toString();
        } else {
          loading = false;
        }
      });
    }).catchError((onError) {
      setState(() {
        loading = false;
      });
    });
  }
}
