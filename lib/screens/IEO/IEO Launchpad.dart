import 'package:cryptoandcoapp/screens/IEO/LaunchpadTwo.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../api/api_utils.dart';
import '../../api/model/IEOLaunchpadmodel.dart';
import '../../api/model/support_create_data.dart';
import '../../custom/custom_switch.dart';
import '../../custom/customappbar.dart';
import '../../widgets/darkcolor.dart';
import '../../widgets/theme_model.dart';

class IEOLaunchpad extends StatefulWidget {

  const IEOLaunchpad({super.key});

  @override
  State<IEOLaunchpad> createState() => _IEOLaunchpadState();

}

class _IEOLaunchpadState extends State<IEOLaunchpad> {
  bool loading = false;
  final ScrollController _scrollController = ScrollController();
  ApiUtils apiUtils = ApiUtils();
  List<launchpadd> supportList = [];
  SupportResponse ticket = SupportResponse();
  String subject = " ", message = " ";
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
    getSupportData();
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
        supportList.isNotEmpty
            ? Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: supportList.length,
              controller: _scrollController,
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  onTap: (){
                    //supportList[index].ieoId.toString()
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LaunchPadTwo(supportList[index].ieoId.toString() ))).then((value) {
                      getSupportData();
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      padding: EdgeInsets.all(15.sp),
                      decoration: BoxDecoration(
                        color: DarkColor.filltext,
                        borderRadius: BorderRadius.circular(15.sp),
                        border: Border.all(
                          color: Colors.white,
                          width: 1.5.sp,
                        ),
                      ),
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
                                    children: [
                                      Text(
                                        supportList[index]
                                                .title
                                                .toString() ==
                                                "" ||
                                            supportList[index]
                                                .title
                                                .toString() ==
                                                "null"
                                            ? "-"
                                            : supportList[index]
                                            .title
                                            .toString(),
                                        style: GoogleFonts.lexendDeca(
                                          color: DarkColor.white,
                                          fontSize: 15.sp,
                                        ),
                                      ),
                                      Text(
                                        supportList[index]
                                                .description
                                                .toString() ==
                                                "" ||
                                            supportList[index]
                                                .description
                                                .toString() ==
                                                "null"
                                            ? "-"
                                            : supportList[index]
                                            .description
                                            .toString(),
                                        style: GoogleFonts.lexendDeca(
                                          color: DarkColor.white,
                                          fontSize: 15.sp,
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
                                    supportList[index].startDate.toString() == "" ||
                                        supportList[index].startDate.toString() == "null"
                                        ? "-"
                                        : "Stage ${supportList[index].startDate}",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .endDate
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .endDate
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        :   supportList[index]
                                        .endDate
                                        .toString(),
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
                                    supportList[index]
                                            .totalSupply
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .totalSupply
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .totalSupply
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .tokenLeft
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .tokenLeft
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .tokenLeft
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
                                    supportList[index]
                                            .minPurchase
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .minPurchase
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .minPurchase
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color: DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .maxPurchase
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .maxPurchase
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .maxPurchase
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

                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        )
            : Align(
            alignment: Alignment.center,
            child: Padding(
              padding: EdgeInsets.only(top: 70.sp),
              child: Text(
                'No Record',
                style: GoogleFonts.lexendDeca(
                    color: DarkColor.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold),
              ),
            ))
      ],
    );
  }

  getSupportData() {
    apiUtils.getIeoLaunchpad().then((IeoLaunchpad response) {
      setState(() {
        print("jjjjjjjj$response");
        if (response.status == true) {
          loading = false;
          supportList = response.response;
        } else {
          loading = false;
        }
      });
    }).catchError((onError) {
      setState(() {
        loading = false;
        print("jjjjjjjj222$onError");
      });
    });
  }

}
