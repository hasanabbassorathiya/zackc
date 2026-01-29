
// ignore_for_file: file_names

import 'dart:convert';

BuyTrade buyTradeFromJson(String str) => BuyTrade.fromJson(json.decode(str));

String buyTradeToJson(BuyTrade data) => json.encode(data.toJson());

class BuyTrade {
  bool success;
  dynamic result;
  dynamic message;

  BuyTrade({
    this.success,
    this.result,
    this.message,
  });

  factory BuyTrade.fromJson(Map<String, dynamic> json) => BuyTrade(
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
