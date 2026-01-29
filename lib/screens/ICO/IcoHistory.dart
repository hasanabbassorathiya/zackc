// ignore_for_file: library_private_types_in_public_api, file_names

import 'package:cryptoandcoapp/api/model/support_create_data.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:cryptoandcoapp/widgets/darkcolor.dart';
import 'package:cryptoandcoapp/widgets/lightcolor.dart';
import 'package:cryptoandcoapp/widgets/theme_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../api/model/IcoHistory.dart';

class IcoHistory extends StatefulWidget {
  const IcoHistory({super.key});

  @override
  _IcoHistoryState createState() => _IcoHistoryState();
}

class _IcoHistoryState extends State<IcoHistory> {
  bool loading = false;
  final ScrollController _scrollController = ScrollController();
  ApiUtils apiUtils = ApiUtils();
  List<HistoryResult> supportList = [];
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
                  appBar: customAppbar( 'Purchased History', context),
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
                        border: Border.all(
                          color: Colors.white,
                          width: 1.5.sp,
                        ),
                        borderRadius: BorderRadius.circular(15.sp),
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
                                    "Date",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.text11_color,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  Text(
                                    "Type",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.text11_color,
                                      fontWeight: FontWeight.w600,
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
                                            .createdAt
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .createdAt
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        :   supportList[index]
                                        .createdAt
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .remark
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .remark
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .remark
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                ],
                              )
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
                                    "Credit Token",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.text11_color,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  Text(
                                    "Token Price(\$)",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.text11_color,
                                      fontWeight: FontWeight.w600,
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
                                            .credit
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .credit
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .credit
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .tokenPriceUsd
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .tokenPriceUsd
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .tokenPriceUsd
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                ],
                              )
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
                                    "Debit Amount",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.text11_color,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  Text(
                                    "Order ID",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.text11_color,
                                      fontWeight: FontWeight.w600,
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
                                            .debit
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .debit
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .debit
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .orderId
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .orderId
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .orderId
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                ],
                              )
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
                          )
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
              padding: EdgeInsets.only(top: 60.sp),
              child: Text(
                'No Record',
                style: GoogleFonts.lexendDeca(
                    color:
                    model1.isDark ? LightColor.black : DarkColor.white,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold),
              ),
            ))
      ],
    );
  }


  getSupportData() {
    apiUtils.getIcoHistory().then((IcoHIstoryModel response) {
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
