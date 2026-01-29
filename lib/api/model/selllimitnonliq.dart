// To parse this JSON data, do
//
//     final selllimitnonliq = selllimitnonliqFromJson(jsonString);

import 'dart:convert';

Selllimitnonliq selllimitnonliqFromJson(String str) => Selllimitnonliq.fromJson(json.decode(str));

String selllimitnonliqToJson(Selllimitnonliq data) => json.encode(data.toJson());

class Selllimitnonliq {

  String status;
  String sellmsg;

  Selllimitnonliq({

    this.status,
    this.sellmsg,
  });

  factory Selllimitnonliq.fromJson(Map<String, dynamic> json) => Selllimitnonliq(

    status: json["status"],
    sellmsg: json["sellmsg"],
  );

  Map<String, dynamic> toJson() => {

    "status": status,
    "sellmsg": sellmsg,
  };
}

