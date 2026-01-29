// ignore_for_file: file_names, library_private_types_in_public_api

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:flutter/material.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../api/model/deviceModel.dart';

class DeviceMang extends StatefulWidget {
  const DeviceMang({super.key});

  @override
  _DeviceMangState createState() => _DeviceMangState();
}

class _DeviceMangState extends State<DeviceMang> {
  bool loading = false;
  ApiUtils apiUtils = ApiUtils();
  List<DeviceMangelist> supportList = [];

  final ScrollController scrollListController = ScrollController();

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      loading = true;
      getSupportData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar('Device Management', context),
      backgroundColor: AppAllColours.backgroundColor,
      body: Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing: loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(15.sp),
                  child: supportUI(),
                ),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  Widget supportUI() {
    return Column(
      children: <Widget>[
        supportList.isNotEmpty
            ? SingleChildScrollView(
                child: Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: supportList.length,
                      controller: scrollListController,
                      itemBuilder: (BuildContext context, int index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 20.sp),
                          child: Container(
                            padding: EdgeInsets.all(15.sp),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.sp)),
                              color: AppAllColours.container,
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      label: supportList[index]
                                                      .browser
                                                      .toString() ==
                                                  "" ||
                                              supportList[index]
                                                      .browser
                                                      .toString() ==
                                                  "null"
                                          ? "-"
                                          : supportList[index]
                                              .browser
                                              .toString(),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17.sp,
                                      fontColour: AppAllColours.text,
                                    ),
                                    CustomText(
                                      label:
                                          supportList[index]
                                                          .dateTime
                                                          .toString() ==
                                                      "" ||
                                                  supportList[index]
                                                          .dateTime
                                                          .toString() ==
                                                      "null"
                                              ? "-"
                                              : supportList[index]
                                                  .dateTime
                                                  .toString(),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15.5.sp,
                                      fontColour: AppAllColours.hintText,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      label: supportList[index]
                                          .country
                                          .toString()
                                          .split(" ")
                                          .first,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17.sp,
                                      fontColour: AppAllColours.text,
                                    ),
                                    CustomText(
                                      label: supportList[index]
                                                      .ipaddress
                                                      .toString() ==
                                                  "" ||
                                              supportList[index]
                                                      .ipaddress
                                                      .toString() ==
                                                  "null"
                                          ? "-"
                                          : supportList[index]
                                              .ipaddress
                                              .toString(),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15.5.sp,
                                      fontColour: AppAllColours.hintText,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              )
            : Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.sp),
                    color: AppAllColours.container),
                padding: EdgeInsets.all(15.sp),
                alignment: Alignment.center,
                child: Center(
                  child: CustomText(
                    label: 'No Records Found',
                    fontWeight: FontWeight.w800,
                    fontSize: 17.sp,
                    fontColour: AppAllColours.text,
                  ),
                ),
              )
      ],
    );
  }

  getSupportData() {
    apiUtils.getDeviceList().then((DeviceMan response) {
      setState(() {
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
      });
    });
  }
}
