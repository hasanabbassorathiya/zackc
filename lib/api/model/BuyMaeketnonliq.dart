// To parse this JSON data, do
//
//     final buyMarketnonliq = buyMarketnonliqFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

BuyMarketnonliq buyMarketnonliqFromJson(String str) => BuyMarketnonliq.fromJson(json.decode(str));

String buyMarketnonliqToJson(BuyMarketnonliq data) => json.encode(data.toJson());

class BuyMarketnonliq {

  String? status;
  String? buymarketmsg;

  BuyMarketnonliq({
    this.status,
    this.buymarketmsg,
  });

  factory BuyMarketnonliq.fromJson(Map<String, dynamic> json) => BuyMarketnonliq(

    status: json["status"],
    buymarketmsg: json["buymarketmsg"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "buymarketmsg": buymarketmsg,
  };
}



