// ignore_for_file: file_names

import 'dart:convert';

SellTrade sellTradeFromJson(String str) => SellTrade.fromJson(json.decode(str));

String sellTradeToJson(SellTrade data) => json.encode(data.toJson());

class SellTrade {
  bool success;
  dynamic result;
  dynamic message;

  SellTrade({
    this.success,
    this.result,
    this.message,
  });

  factory SellTrade.fromJson(Map<String, dynamic> json) => SellTrade(
    success: json["success"],
    result: json["result"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "result": result,
    "message": message,
  };
}
