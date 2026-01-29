// To parse this JSON data, do
//
//     final buylimitnonliq = buylimitnonliqFromJson(jsonString);

import 'dart:convert';

Buylimitnonliq buylimitnonliqFromJson(String str) => Buylimitnonliq.fromJson(json.decode(str));

String buylimitnonliqToJson(Buylimitnonliq data) => json.encode(data.toJson());

class Buylimitnonliq {

  String status;
  String buymsg;

  Buylimitnonliq({

    this.status,
    this.buymsg,
  });

  factory Buylimitnonliq.fromJson(Map<String, dynamic> json) => Buylimitnonliq(

    status: json["status"],
    buymsg: json["buymsg"],
  );

  Map<String, dynamic> toJson() => {

    "status": status,
    "buymsg": buymsg,
  };
}



