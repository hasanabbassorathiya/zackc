/*
import 'dart:convert';

ChatListData chatListDataFromJson(String str) => ChatListData.fromJson(json.decode(str));

String chatListDataToJson(ChatListData data) => json.encode(data.toJson());

class ChatListData {
  bool status;
  Response response;
  String message;

  ChatListData({
    this.status,
    this.response,
    this.message,
  });

  factory ChatListData.fromJson(Map<String, dynamic> json) => ChatListData(
    status: json["status"],
    response: Response.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response.toJson(),
    "message": message,
  };
}

class Response {
  List<ChatListResult> chatList;

  Response({
    this.chatList,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    chatList: List<ChatListResult>.from(json["chatList"].map((x) => ChatListResult.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "chatList": List<dynamic>.from(chatList.map((x) => x.toJson())),
  };
}

class ChatListResult {
  String message;
  String reply;
  int userStatus;
  int adminStatus;
  String dateTime;

  ChatListResult({
    this.message,
    this.reply,
    this.userStatus,
    this.adminStatus,
    this.dateTime,
  });

  factory ChatListResult.fromJson(Map<String, dynamic> json) => ChatListResult(
    message: json["message"],
    reply: json["reply"],
    userStatus: json["user_status"],
    adminStatus: json["admin_status"],
    dateTime: json["date_time"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "reply": reply,
    "user_status": userStatus,
    "admin_status": adminStatus,
    "date_time": dateTime,
  };
}*/


// To parse this JSON data, do
//
//     final chatListData = chatListDataFromJson(jsonString);

import 'dart:convert';

ChatListData chatListDataFromJson(String str) => ChatListData.fromJson(json.decode(str));

String chatListDataToJson(ChatListData data) => json.encode(data.toJson());

class ChatListData {
  bool? status;
  Response? response;
  String? message;

  ChatListData({
    this.status,
    this.response,
    this.message,
  });

  factory ChatListData.fromJson(Map<String, dynamic> json) => ChatListData(
    status: json["status"],
    response: json["response"] != null ? Response.fromJson(json["response"] as Map<String, dynamic>) : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class Response {
  List<ChatListResult>? chatList;

  Response({
    this.chatList,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    chatList: json["chatList"] != null
        ? List<ChatListResult>.from((json["chatList"] as List).map((x) => ChatListResult.fromJson(x as Map<String, dynamic>)))
        : null,
  );

  Map<String, dynamic> toJson() => {
    "chatList": chatList != null ? List<dynamic>.from(chatList!.map((x) => x.toJson())) : null,
  };
}

class ChatListResult {
  String? message;
  String? reply;
  int? userStatus;
  int? adminStatus;
  String? dateTime;
  String? profileImg;
  String? adminImg;

  ChatListResult({
    this.message,
    this.reply,
    this.userStatus,
    this.adminStatus,
    this.dateTime,
    this.profileImg,
    this.adminImg,
  });

  factory ChatListResult.fromJson(Map<String, dynamic> json) => ChatListResult(
    message: json["message"],
    reply: json["reply"],
    userStatus: json["user_status"],
    adminStatus: json["admin_status"],
    dateTime: json["date_time"],
    profileImg: json["profile_img"],
    adminImg: json["admin_img"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "reply": reply,
    "user_status": userStatus,
    "admin_status": adminStatus,
    "date_time": dateTime,
    "profile_img": profileImg,
    "admin_img": adminImg,
  };
}
