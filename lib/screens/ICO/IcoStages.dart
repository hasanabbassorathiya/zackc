// ignore_for_file: library_private_types_in_public_api, file_names

import 'package:cryptoandcoapp/api/model/support_create_data.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:cryptoandcoapp/widgets/darkcolor.dart';
import 'package:cryptoandcoapp/widgets/theme_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../api/model/IcoStageModel.dart';

class IcoStages extends StatefulWidget {
  const IcoStages({super.key});

  @override
  _IcoStagesState createState() => _IcoStagesState();
}

class _IcoStagesState extends State<IcoStages> {
  bool loading = false;
  final ScrollController _scrollController = ScrollController();
  ApiUtils apiUtils = ApiUtils();
  List<StageListResult> supportList = [];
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
                  appBar: customAppbar( 'ICO Stage', context),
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
                    return Container(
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
                                children: [
                                  Text(
                                    "ICO Stage",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.lim,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  Text(
                                    "Duration",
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
                                    supportList[index].stage.toString() == "" ||
                                        supportList[index].stage.toString() == "null"
                                        ? "-"
                                        : "Stage ${supportList[index].stage}",
                                    style: GoogleFonts.lexendDeca(
                                      color: DarkColor.buttony,
                                      fontSize: 17.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .startDate
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .startDate
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : "${supportList[index]
                                        .startDate} - ${supportList[index]
                                        .endDate}",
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
                                    "Token for Sale",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.lim,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  Text(
                                    "Price(\$)",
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
                                            .totalCoin
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .totalCoin
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .totalCoin
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .price
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .price
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .price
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
                                    "Min Order",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.lim,
                                       fontSize: 16.sp,
                                    ),
                                  ),
                                  Text(
                                    "Max Order",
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
                                            .minToken
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .minToken
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .minToken
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color: DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .maxToken
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .maxToken
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .maxToken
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Status",
                                style: GoogleFonts.lexendDeca(
                                  color:  DarkColor.text11_color,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                ),
                              ),
                              SizedBox(
                                height: 10.sp,
                              ),
                              Text(
                                supportList[index]
                                        .status
                                        .toString() ==
                                        "" ||
                                    supportList[index]
                                        .status
                                        .toString() ==
                                        "null"
                                    ? "-"
                                    : supportList[index]
                                    .status
                                    .toString(),
                                style: GoogleFonts.lexendDeca(
                                  color: DarkColor.green,
                                  fontSize: 15.sp,
                                ),
                              ),
                            ],
                          ),
                        ],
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
    apiUtils.getIcoStageList().then((IcoStagesModel response) {
      setState(() {
        if (response.status == true) {
          loading = false;
          supportList = response.response ?? [];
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
