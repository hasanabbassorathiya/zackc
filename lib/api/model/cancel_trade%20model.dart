// ignore_for_file: file_names

import 'dart:convert';

CancelOrder cancelOrderFromJson(String str) =>
    CancelOrder.fromJson(json.decode(str));

String cancelOrderToJson(CancelOrder data) => json.encode(data.toJson());

class CancelOrder {
  bool? status;
  String? response;
  String? message;

  CancelOrder({
    this.status = null,
    this.response = null,
    this.message = null,
  });

  factory CancelOrder.fromJson(Map<String, dynamic> json) => CancelOrder(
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


