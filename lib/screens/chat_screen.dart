// ignore_for_file: library_private_types_in_public_api, avoid_print, non_constant_identifier_names

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cryptoandcoapp/api/model/chat_list_data.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../api/model/CommonResponse.dart';
import '../New_Modules/Custom Widgets/AlertBox/custom_alert_box.dart';

class ChatScreen extends StatefulWidget {
  final bool isChatClosed;
  final String ticket_id;

  const ChatScreen(this.ticket_id, this.isChatClosed, {super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  bool loading = false;
  ApiUtils apiUtils = ApiUtils();
  List<ChatListData> chatList = [];
  List<ChatListResult> chatListRes = [];
  final GlobalKey<ScaffoldState> chatFormKey = GlobalKey<ScaffoldState>();
  TextEditingController messageController = TextEditingController();
  String username = "";
  String userImage = "";
  String adminImage = "";
  bool messageSend = false;

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      loading = true;
      getChatData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppAllColours.backgroundColor,
      appBar: customAppbar('Chat', context),
      key: chatFormKey,
      body: Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing: loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: Padding(
                padding: EdgeInsets.all(15.sp),
                child: chatListUi(),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  Widget chatListUi() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Expanded(
          child: ListView.builder(
            reverse: false,
            shrinkWrap: true,
            itemCount: chatListRes.length,
            itemBuilder: (BuildContext context, int index) {
              String adminMessage;
              String userMessage;
              String userImage;
              String adminImage;
              bool isUserMessage = false;
              bool isAdminMessage = false;

              adminMessage = chatListRes[index].reply.toString();
              userMessage = chatListRes[index].message.toString();
              userImage = chatListRes[index].profileImg.toString();
              adminImage = chatListRes[index].adminImg.toString();

              if (adminMessage.isNotEmpty && adminMessage != "null") {
                adminMessage = chatListRes[index].reply.toString();
                isAdminMessage = true;
              } else if (userMessage.isNotEmpty && userMessage != "null") {
                userMessage = chatListRes[index].message.toString();
                isUserMessage = true;
              } else if (userImage.isNotEmpty && userImage != "null") {
                userImage = chatListRes[index].profileImg.toString();
                isUserMessage = true;
              } else if (adminImage.isNotEmpty && adminImage != "null") {
                adminImage = chatListRes[index].adminImg.toString();
                isUserMessage = true;
              } else {
                isUserMessage = false;
                isAdminMessage = false;
              }
              return Column(
                children: <Widget>[
                  isAdminMessage
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                adminImage == "" ||
                                        adminImage == 'null'
                                    ? Container(
                                        width: 6.w,
                                        height: 6.h,
                                        padding: EdgeInsets.all(15.sp),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(15.sp)),
                                          color: AppAllColours.buttonBg,
                                          shape: BoxShape.circle,
                                        ),
                                        child: SvgPicture.asset(
                                          'assets/others/admin.svg',
                                          height: 15.h,
                                          width: 15.w,
                                        ))
                                    : Container(
                                        width: 6.w,
                                        height: 6.h,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(15.sp)),
                                          color: AppAllColours.buttonBg,
                                          shape: BoxShape.circle,
                                        ),
                                        child: SvgPicture.network(
                                          adminImage,
                                        ),
                                      )
                              ],
                            ),
                            SizedBox(
                              width: 10.sp,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  width:
                                      (adminMessage.length > 33) ? 60.w : null,
                                  padding: EdgeInsets.all(15.sp),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(15.sp)),
                                    color: AppAllColours.buttonBg,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        label: adminMessage,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 16.sp,
                                        fontColour: AppAllColours.text,
                                      ),
                                      SizedBox(
                                        height: 12.sp,
                                      ),
                                      CustomText(
                                        label: chatListRes[index]
                                            .dateTime
                                            .toString(),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.sp,
                                        fontColour: AppAllColours.hintText,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 15.sp,
                                ),
                              ],
                            ),
                          ],
                        )
                      : isUserMessage
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Column(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(15.sp),
                                      width: (userMessage.length > 40)
                                          ? 70.w
                                          : null,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(15.sp)),
                                        color: AppAllColours.container,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CustomText(
                                            label: userMessage,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 16.sp,
                                            fontColour: AppAllColours.text,
                                          ),
                                          SizedBox(
                                            height: 12.sp,
                                          ),
                                          CustomText(
                                            label: chatListRes[index]
                                                .dateTime
                                                .toString(),
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14.sp,
                                            fontColour: AppAllColours.hintText,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 15.sp,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 10.sp,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    userImage == "" ||
                                            userImage == 'null'
                                        ? Container(
                                            width: 6.w,
                                            height: 6.h,
                                            decoration: BoxDecoration(
                                              color: AppAllColours.container,
                                              border: Border.all(
                                                  color:
                                                      AppAllColours.blackLine,
                                                  width: 3.sp),
                                              shape: BoxShape.circle,
                                            ),
                                            child: SvgPicture.asset(
                                              'assets/others/admin.svg',
                                              height: 15.h,
                                              width: 15.w,
                                            ))
                                        : Container(
                                            width: 8.w,
                                            height: 8.h,
                                            decoration: BoxDecoration(
                                              color: AppAllColours.container,
                                              border: Border.all(
                                                  color:
                                                      AppAllColours.blackLine,
                                                  width: 3.sp),
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                  image:
                                                      NetworkImage(userImage),
                                                  fit: BoxFit.fill),
                                            )),
                                  ],
                                ),
                              ],
                            )
                          : SizedBox(
                              height: 1.sp,
                            ),
                ],
              );
            },
          ),
        ),
        Visibility(
          visible: !widget.isChatClosed,
          child: Padding(
            padding: EdgeInsets.only(bottom: 0.sp, left: 5.sp, right: 5.sp),
            child: Container(
              height: 6.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                color: AppAllColours.container,
                border: Border.all(color: AppAllColours.blackLine),
              ),
              width: MediaQuery.of(context).size.width,
              child: Row(
                children: <Widget>[
                  Flexible(
                      flex: 2,
                      child: Padding(
                        padding: EdgeInsets.only(right: 10.sp, left: 15.sp),
                        child: TextFormField(
                          textAlign: TextAlign.left,
                          controller: messageController,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp,
                            color: AppAllColours.text,
                          ),
                          cursorColor: AppAllColours.blackLine,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppAllColours.container,
                            contentPadding:
                                EdgeInsets.symmetric(vertical: 10.sp),
                            border: InputBorder.none,
                            hintText: 'Type your message here.....',
                            hintStyle: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.5.sp,
                              color: AppAllColours.hintText,
                            ),
                          ),
                        ),
                      )),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (!messageSend) {
                          loading = true;
                          messageSend = true;
                          sendMessage();
                        }
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.all(10.sp),
                      child: SvgPicture.asset(
                        'assets/basic/chatse.svg',
                        height: 30.sp,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  getChatData() {
    chatList = [];
    apiUtils.getChatlist(widget.ticket_id).then((ChatListData response) {
      setState(() {
        if (response.status == true) {
          print(response);
          chatListRes = response.response?.chatList ?? [];
          print(userImage);
          loading = false;
        } else {
          loading = false;
        }
      });
    }).catchError((e) {
      setState(() {
        loading = false;
      });
      customErrorDialog(e.toString(), context);
    });
  }

  sendMessage() {
    apiUtils
        .sendMessage(widget.ticket_id, messageController.text)
        .then((CommonResponse response) {
      if (response.status == true) {
        setState(() {
          loading = false;
          messageController.clear();
          messageSend = false;
        });
        CustomToast.show(
          msg: response.message.toString(),
          context: context,
        );
        getChatData();
      } else {
        setState(() {
          loading = false;
          messageSend = false;
        });
        customErrorDialog(response.message.toString(), context);
      }
    }).catchError((e) {
      setState(() {
        loading = false;
      });
      customErrorDialog(e.toString(), context);
    });
  }
}
