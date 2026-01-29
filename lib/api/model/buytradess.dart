// To parse this JSON data, do
//
//     final buytrade = buytradeFromJson(jsonString);

import 'dart:convert';

Buytrade buytradeFromJson(String str) => Buytrade.fromJson(json.decode(str));

String buytradeToJson(Buytrade data) => json.encode(data.toJson());

class Buytrade {
  bool status;
  Response response;
  String message;

  Buytrade({
    this.status,
    this.response,
    this.message,
  });

  factory Buytrade.fromJson(Map<String, dynamic> json) => Buytrade(
    status: json["status"],
    response: Response.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response.toJson(),
    "message": message,
  };
}

class Response {
  String status;
  int pair;
  int orderId;
  String buymsg;

  Response({
    this.status,
    this.pair,
    this.orderId,
    this.buymsg,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    status: json["status"],
    pair: json["pair"],
    orderId: json["order_id"],
    buymsg: json["buymsg"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "pair": pair,
    "order_id": orderId,
    "buymsg": buymsg,
  };
}
