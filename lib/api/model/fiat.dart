// To parse this JSON data, do
//
//     final fiat = fiatFromJson(jsonString);

import 'dart:convert';

Fiat fiatFromJson(String str) => Fiat.fromJson(json.decode(str));

String fiatToJson(Fiat data) => json.encode(data.toJson());

class Fiat {
  Fiat({
    this.success,
    this.message,
    this.result,
  });

  bool success;
  String message;
  dynamic result;

  factory Fiat.fromJson(Map<String, dynamic> json) => Fiat(
    success: json["success"],
    message: json["message"],
    result: json["result"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "result": result,
  };
}
