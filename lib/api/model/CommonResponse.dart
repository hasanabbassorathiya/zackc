// ignore_for_file: file_names

import 'dart:convert';

CommonResponse commonResponseFromJson(String str) =>
    CommonResponse.fromJson(json.decode(str));

String commonResponseToJson(CommonResponse data) => json.encode(data.toJson());

class CommonResponse {
  bool? status;
  String? response;
  String? message;

  CommonResponse({
    this.status,
    this.response,
    this.message,
  });

  factory CommonResponse.fromJson(Map<String, dynamic> json) => CommonResponse(
    status: json["status"],
    response: json["response"] == "" ? null : json["response"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "response": response,
    "message": message,
  };
}
