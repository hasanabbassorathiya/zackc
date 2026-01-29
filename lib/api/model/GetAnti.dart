// To parse this JSON data, do
//
//     final getAntiData = getAntiDataFromJson(jsonString);

import 'dart:convert';

GetAntiData getAntiDataFromJson(String str) => GetAntiData.fromJson(json.decode(str));

String getAntiDataToJson(GetAntiData data) => json.encode(data.toJson());

class GetAntiData {
  bool? status;
  String? response;
  String? message;

  GetAntiData({
    this.status,
    this.response,
    this.message,
  });

  factory GetAntiData.fromJson(Map<String, dynamic> json) => GetAntiData(
    status: json["status"],
    response: json["response"]?.toString(),
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response,
    "message": message,
  };
}
