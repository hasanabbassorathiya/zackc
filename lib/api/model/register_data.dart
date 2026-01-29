// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

RegisterData registerDataFromJson(String str) =>
    RegisterData.fromJson(json.decode(str));

String registerDataToJson(RegisterData data) => json.encode(data.toJson());

class RegisterData {
  bool? status;
  String? response;
  String? message;

  RegisterData({
    this.status,
    this.response,
    this.message,
  });

  factory RegisterData.fromJson(Map<String, dynamic> json) => RegisterData(
    status: json["status"],
    response: json["response"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response,
    "message": message,
  };
}
