// To parse this JSON data, do
//
//     final icoPrice = icoPriceFromJson(jsonString);

import 'dart:convert';

IcoPrice icoPriceFromJson(String str) => IcoPrice.fromJson(json.decode(str));

String icoPriceToJson(IcoPrice data) => json.encode(data.toJson());

class IcoPrice {
  bool? status;
  dynamic response;
  String? message;

  IcoPrice({
    this.status,
    this.response,
    this.message,
  });

  factory IcoPrice.fromJson(Map<String, dynamic> json) => IcoPrice(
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
