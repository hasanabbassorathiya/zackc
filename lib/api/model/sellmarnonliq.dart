// To parse this JSON data, do
//
//     final sellMarketnonliq = sellMarketnonliqFromJson(jsonString);

import 'dart:convert';

SellMarketnonliq sellMarketnonliqFromJson(String str) => SellMarketnonliq.fromJson(json.decode(str));

String sellMarketnonliqToJson(SellMarketnonliq data) => json.encode(data.toJson());

class SellMarketnonliq {

  String status;
  String sellmarketmsg;

  SellMarketnonliq({

    this.status,
    this.sellmarketmsg,
  });

  factory SellMarketnonliq.fromJson(Map<String, dynamic> json) => SellMarketnonliq(

    status: json["status"],
    sellmarketmsg: json["sellmarketmsg"],
  );

  Map<String, dynamic> toJson() => {

    "status": status,
    "sellmarketmsg": sellmarketmsg,
  };
}

