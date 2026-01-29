// ignore_for_file: file_names, library_private_types_in_public_api

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:flutter/material.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../api/model/activity_model.dart';
import '../custom/custom_switch.dart';

class AccountAct extends StatefulWidget {
  const AccountAct({super.key});

  @override
  _AccountActState createState() => _AccountActState();
}

class _AccountActState extends State<AccountAct> {
  bool loading = false;
  final ScrollController _scrollController = ScrollController();
  ApiUtils apiUtils = ApiUtils();
  List<ActResponse> supportList = [];
  String subject = " ", message = " ";

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      super.initState();
      loading = true;
      getSupportData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar('Account Activity', context),
      backgroundColor:AppAllColours.backgroundColor,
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
            ? ListView.builder(
                shrinkWrap: true,
                itemCount: supportList.length,
                controller: _scrollController,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 20.sp),
                    child: Container(
                      padding: EdgeInsets.all(15.sp),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                        color: AppAllColours.container,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                label: supportList[index]
                                                .loginType
                                                .toString() ==
                                            "" ||
                                        supportList[index]
                                                .loginType
                                                .toString() ==
                                            "null"
                                    ? "-"
                                    : supportList[index].loginType.toString(),
                                fontColour: AppAllColours.text,
                                fontSize: 16.5.sp,
                                fontWeight: FontWeight.w800,
                              ),
                              CustomText(
                                label: supportList[index].loginIp.toString() ==
                                            "" ||
                                        supportList[index].loginIp.toString() ==
                                            "null"
                                    ? "-"
                                    : supportList[index].loginIp.toString(),
                                fontColour: AppAllColours.text,
                                fontSize: 16.5.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 15.sp,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                label: supportList[index]
                                    .dateTime
                                    .toString()
                                    .split(" ")
                                    .first,
                                fontColour: AppAllColours.text,
                                fontSize: 16.5.sp,
                                fontWeight: FontWeight.w800,
                              ),
                              CustomText(
                                label: supportList[index]
                                                .location
                                                .toString() ==
                                            "" ||
                                        supportList[index]
                                                .location
                                                .toString() ==
                                            "null"
                                    ? "-"
                                    : supportList[index].location.toString(),
                                fontColour: AppAllColours.text,
                                fontSize: 16.5.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              )
            : Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.only(top: 70.sp),
                  child: Center(
                    child: CustomText(
                      label: 'No Records Found',
                      fontWeight: FontWeight.w800,
                      fontSize: 17.sp,
                      fontColour: AppAllColours.text,
                    ),
                  ),
                ))
      ],
    );
  }

  getSupportData() {
    apiUtils.getAccountAcctList().then((Activitylog response) {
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
