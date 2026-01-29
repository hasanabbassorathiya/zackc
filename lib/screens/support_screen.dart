// ignore_for_file: library_private_types_in_public_api, avoid_print

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/support_list_data.dart';
import 'package:cryptoandcoapp/screens/chat_screen.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../New_Modules/Custom Widgets/AlertBox/custom_alert_box.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  _SupportScreenState createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  bool loading = false;
  final ScrollController _scrollController = ScrollController();
  ApiUtils apiUtils = ApiUtils();
  List<SupportListResult> supportList = [];
  String subject = " ", message = " ";
  final TextEditingController _controllerSubject = TextEditingController();
  final TextEditingController _controllerMessage = TextEditingController();
  late FocusNode subecjtToNode;
  late FocusNode messageToNode;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).whenComplete(() {
      subecjtToNode = FocusNode();
      messageToNode = FocusNode();
      loading = true;
      getSupportData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(8.h),
        child: Padding(
          padding: EdgeInsets.only(top: 4.h, left: 2.w, right: 2.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: SvgPicture.asset(
                    AppBeforeLoginImages.backIcon,
                    height: 22.sp,
                  )),
              CustomText(
                label: "Support",
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
                fontColour: AppAllColours.text,
              ),
              IconButton(
                  onPressed: () {
                    setState(() {
                      showTicket();
                    });
                  },
                  icon: SvgPicture.asset(
                    'assets/basic/plus.svg',
                    height: 22.sp,
                  )),
            ],
          ),
        ),
      ),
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

  showTicket() {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (context, setState) {
              return Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                  ),
                  insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.sp),
                        color: AppAllColours.backgroundColor,
                      ),
                      height: 43.h,
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.all(12.sp),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Align(
                                  alignment: Alignment.center,
                                  child: CustomText(
                                    label: 'Create Ticket',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: SvgPicture.asset(
                                    AppBeforeLoginImages.closeIcon,
                                  ),
                                )
                              ],
                            ),
                          ),
                          Divider(
                            color: AppAllColours.blackLine,
                            thickness: 2.sp,
                          ),
                          Padding(
                            padding: EdgeInsets.all(15.sp),
                            child: Column(
                              children: [
                                TextFormField(
                                  controller: _controllerSubject,
                                  focusNode: subecjtToNode,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.sp,
                                    color: AppAllColours.text,
                                  ),
                                  cursorColor: AppAllColours.blackLine,
                                  keyboardType: TextInputType.text,
                                  onFieldSubmitted: (term) {
                                    messageToNode.unfocus();
                                    FocusScope.of(context)
                                        .requestFocus(messageToNode);
                                  },
                                  onChanged: (text) {
                                    if (text.isEmpty) {
                                      CustomToast.show(
                                        msg: "Subject Cannot be Empty",
                                        context: context,
                                      );
                                    }
                                    if (text.isNotEmpty) {
                                      setState(() {
                                        subject = text;
                                      });
                                    }
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Subject is required";
                                    } else if (value.trim().toString() == "") {
                                      return "Subject is required";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                      filled: true,
                                      fillColor: AppAllColours.container,
                                      hintText: "Enter Your Subject",
                                      hintStyle: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14.5.sp,
                                        color: AppAllColours.hintText,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10.sp)),
                                        borderSide: BorderSide.none,
                                      ),
                                      isDense: true,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 15.sp, vertical: 15.sp)),
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                                TextFormField(
                                  maxLines: 4,
                                  controller: _controllerMessage,
                                  focusNode: messageToNode,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.sp,
                                    color: AppAllColours.text,
                                  ),
                                  cursorColor: AppAllColours.blackLine,
                                  keyboardType: TextInputType.text,
                                  onFieldSubmitted: (term) {
                                    messageToNode.unfocus();
                                    FocusScope.of(context)
                                        .requestFocus(messageToNode);
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Message is required";
                                    } else if (value.trim().toString() == "") {
                                      return "Message is required";
                                    }
                                    return null;
                                  },
                                  onChanged: (text) {
                                    if (text.isEmpty) {
                                      CustomToast.show(
                                        msg: "Message Cannot be Empty",
                                        context: context,
                                      );
                                    }
                                    if (text.isNotEmpty) {
                                      setState(() {
                                        message = text;
                                      });
                                    }
                                  },
                                  decoration: InputDecoration(
                                      filled: true,
                                      fillColor: AppAllColours.container,
                                      hintText: "Enter Your Message",
                                      hintStyle: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14.5.sp,
                                        color: AppAllColours.hintText,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10.sp)),
                                        borderSide: BorderSide.none,
                                      ),
                                      isDense: true,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 15.sp, vertical: 15.sp)),
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                                CustomLargeSizeButton(
                                  label: "Submit",
                                  onTap: () {
                                    setState(() {
                                      if (_controllerSubject.text.isEmpty) {
                                        FocusScope.of(context)
                                            .requestFocus(subecjtToNode);
                                        CustomToast.show(
                                          msg: "To Subject cannot be empty",
                                          context: context,
                                        );
                                      } else if (_controllerMessage
                                          .text.isEmpty) {
                                        FocusScope.of(context)
                                            .requestFocus(messageToNode);
                                        CustomToast.show(
                                          msg: "To Message cannot be empty",
                                          context: context,
                                        );
                                      } else {
                                        setState(() {
                                          Navigator.of(context).pop(true);
                                          createTicket();
                                        });
                                      }
                                    });
                                  },
                                  width: 100.w,
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                                CustomLargeSizeButton(
                                  label: "Reset",
                                  onTap: () {
                                    setState(() {
                                      _controllerSubject.clear();
                                      _controllerMessage.clear();
                                    });
                                  },
                                  width: 100.w,
                                ),
                              ],
                            ),
                          ),
                        ],
                      )));
            },
          );
        });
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
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(15.sp),
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.all(Radius.circular(15.sp)),
                            color: AppAllColours.container,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                label: supportList[index].subject.toString() ==
                                            "" ||
                                        supportList[index].subject.toString() ==
                                            "null"
                                    ? "-"
                                    : supportList[index].subject.toString(),
                                fontWeight: FontWeight.w800,
                                fontSize: 17.sp,
                                fontColour: AppAllColours.text,
                              ),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                label: supportList[index].message.toString() ==
                                            "" ||
                                        supportList[index].message.toString() ==
                                            "null"
                                    ? "-"
                                    : supportList[index].message.toString(),
                                fontWeight: FontWeight.w800,
                                fontSize: 17.sp,
                                fontColour: AppAllColours.text,
                              ),
                              SizedBox(
                                height: 10.sp,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    label: supportList[index]
                                        .dateTime
                                        .toString()
                                        .split(" ")
                                        .first,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.hintText,
                                  ),
                                  CustomSmallSizeButton(
                                    label: "View Chat",
                                    onTap: () {
                                      setState(() {
                                        print(
                                            "tkt id :${supportList[index].ticketId}");
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ChatScreen(
                                                        supportList[index]
                                                            .ticketId
                                                            .toString(),
                                                        supportList[index]
                                                                .status
                                                                .toString() ==
                                                            '1')));
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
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

  createTicket() {
    setState(() {
      loading = true;
    });
    apiUtils.createTicket(subject, message).then((CommonResponse response) {
      setState(() {
        if (response.status == true) {
          loading = false;
          customSuccessDialog(response.message.toString(), () {
            Navigator.of(context).pop(true);
            setState(() {
              loading = true;
              getSupportData();
            });
          }, context);
          _controllerMessage.clear();
          _controllerSubject.clear();
        } else {
          loading = true;
          getSupportData();
          customErrorDialog(response.message.toString(), context);
        }
      });
    }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }

  getSupportData() {
    apiUtils.getSupportList().then((SupportListData response) {
      setState(() {
        if (response.status == true) {
          loading = false;
          supportList = response.response?.supportList ?? [];
        } else {
          loading = false;
        }
      });
    }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }
}
