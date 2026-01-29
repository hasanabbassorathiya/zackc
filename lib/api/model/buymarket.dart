// To parse this JSON data, do
//
//     final buymarket = buymarketFromJson(jsonString);

import 'dart:convert';

Buymarket buymarketFromJson(String str) => Buymarket.fromJson(json.decode(str));

String buymarketToJson(Buymarket data) => json.encode(data.toJson());

class Buymarket {
  bool status;
  Response response;
  String message;

  Buymarket({
    this.status,
    this.response,
    this.message,
  });

  factory Buymarket.fromJson(Map<String, dynamic> json) => Buymarket(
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
  int pair;
  int orderId;
  String buymsg;

  Response({
    this.pair,
    this.orderId,
    this.buymsg,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    pair: json["pair"],
    orderId: json["order_id"],
    buymsg: json["buymsg"],
  );

  Map<String, dynamic> toJson() => {
    "pair": pair,
    "order_id": orderId,
    "buymsg": buymsg,
  };
}
