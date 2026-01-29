import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../api/api_utils.dart';
import '../../api/model/IEOHistory.dart';
import '../../api/model/support_create_data.dart';
import '../../custom/custom_switch.dart';
import '../../custom/customappbar.dart';
import '../../widgets/darkcolor.dart';
import '../../widgets/theme_model.dart';

class IEOTokenHistory extends StatefulWidget {
  final String currentcurrency;
  const IEOTokenHistory(this.currentcurrency, {super.key});

  @override
  State<IEOTokenHistory> createState() => _IEOTokenHistoryState();
}

class _IEOTokenHistoryState extends State<IEOTokenHistory> {
  bool loading = false;
  final ScrollController _scrollController = ScrollController();
  ApiUtils apiUtils = ApiUtils();
  List<IeoPurchasedHistory> supportList = [];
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
    print("safaf${widget.currentcurrency}");
    getSupportData(widget.currentcurrency.toString());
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
                appBar: customAppbar( 'Token History', context),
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
                                children: [
                                  Text(
                                      "Date & Time",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.lim,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  Text(
                                    "Purchased",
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
                                    supportList[index].dateTime.toString() == "" ||
                                        supportList[index].dateTime.toString() == "null"
                                        ? "-"
                                        : "Stage ${supportList[index].dateTime}",
                                    style: GoogleFonts.lexendDeca(
                                      color: DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .creditCoin
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .creditCoin
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .creditCoin,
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
                                    "Invested",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.lim,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  Text(
                                    "Token Price",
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
                                            .debitCoin
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .debitCoin
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .debitCoin
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color: DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .tokenPrice
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .tokenPrice
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .tokenPrice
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
                                    "Credit Token",
                                    style: GoogleFonts.lexendDeca(
                                      color:  DarkColor.lim,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  Text(
                                    "Debit Amount",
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
                                      color: DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    supportList[index]
                                            .debitAmount
                                            .toString() ==
                                            "" ||
                                        supportList[index]
                                            .debitAmount
                                            .toString() ==
                                            "null"
                                        ? "-"
                                        : supportList[index]
                                        .debitAmount
                                        .toString(),
                                    style: GoogleFonts.lexendDeca(
                                      color: DarkColor.white,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20.sp,
                              ),
                              Row(
                                children: [
                                  Column(
                                    children: [
                                      Text(
                                        "Remark",
                                        style: GoogleFonts.lexendDeca(
                                          color:  DarkColor.lim,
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
                                  SizedBox(
                                    width: 10.sp,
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

  getSupportData(String id) {
    apiUtils.getIEOTokenHistory( id ).then((IeoHistory response) {
      setState(() {
        if (response.status == true) {
          loading = false;
          supportList = response.response.ieoPurchasedHistory;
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
