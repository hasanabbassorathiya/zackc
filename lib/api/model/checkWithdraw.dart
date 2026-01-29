// ignore_for_file: file_names

import 'dart:convert';

CheckWithdrawData checkWithdrawDataFromJson(String str) =>
    CheckWithdrawData.fromJson(json.decode(str));

String checkWithdrawDataToJson(CheckWithdrawData data) =>
    json.encode(data.toJson());

class CheckWithdrawData {
  bool? status;
  String? response; // Sometimes response is just a string message?
  // Or is it an object? Based on original code it seemed to handle it loosely.
  // Original:
  // CheckWithdrawData.fromJson(Map<String, dynamic> json) => CheckWithdrawData(
  //   status: json["status"],
  //   response: json["response"],
  //   message: json["message"],
  // );
  // So response was dynamic. Let's keep it String or dynamic if unsure.
  // But standard pattern here is response object.
  // Let's assume it might be a message string for success/fail checks.

  String? message;

  CheckWithdrawData({
    this.status,
    this.response,
    this.message,
  });

  factory CheckWithdrawData.fromJson(Map<String, dynamic> json) =>
      CheckWithdrawData(
    status: json["status"],
        response: json["response"]?.toString(),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "response": response,
    "message": message,
  };
}
