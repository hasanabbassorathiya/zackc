// To parse this JSON data, do
//
//     final emailVerify = emailVerifyFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

EmailVerify emailVerifyFromJson(String str) => EmailVerify.fromJson(json.decode(str));

String emailVerifyToJson(EmailVerify data) => json.encode(data.toJson());

class EmailVerify {
  EmailVerify({
    this.success,
    this.error,
    this.message,
    this.result,
  });

  bool success;
  bool error;
  String message;
  String result;

  factory EmailVerify.fromJson(Map<String, dynamic> json) => EmailVerify(
    success: json["success"],
    error: json["error"],
    message: json["message"],
    result: json["result"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "error": error,
    "message": message,
    "result": result,
  };
}
