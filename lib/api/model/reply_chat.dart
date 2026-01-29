// To parse this JSON data, do
//
//     final replyChatData = replyChatDataFromJson(jsonString);

// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

ReplyChatData replyChatDataFromJson(String str) => ReplyChatData.fromJson(json.decode(str));

String replyChatDataToJson(ReplyChatData data) => json.encode(data.toJson());

class ReplyChatData {
  ReplyChatData({
    this.success,
    this.error,
    this.message,
    this.result,
  });

  bool success;
  bool error;
  String message;
  Result result;

  factory ReplyChatData.fromJson(Map<String, dynamic> json) => ReplyChatData(
    success: json["success"],
    error: json["error"],
    message: json["message"],
    result: json["result"] == null ? null : Result.fromJson(json["result"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "error": error,
    "message": message,
    "result": result == null ? null : result.toJson(),
  };
}

class Result {
  Result({
    this.subject,
    this.message,
    this.status,
    this.chat,
  });

  String subject;
  String message;
  int status;
  List<Chat> chat;

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    subject: json["subject"],
    message: json["message"],
    status: json["status"],
    chat: json["chat"] == null ? null : List<Chat>.from(json["chat"].map((x) => Chat.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "subject": subject,
    "message": message,
    "status": status,
    "chat": chat == null ? null : List<dynamic>.from(chat.map((x) => x.toJson())),
  };
}

class Chat {
  Chat({
    this.sno,
    this.message,
    this.reply,
    this.date,
  });

  int sno;
  String message;
  dynamic reply;
  String date;

  factory Chat.fromJson(Map<String, dynamic> json) => Chat(
    sno: json["sno"],
    message: json["message"],
    reply: json["reply"],
    date: json["date"],
  );

  Map<String, dynamic> toJson() => {
    "sno": sno,
    "message": message,
    "reply": reply,
    "date": date,
  };
}
