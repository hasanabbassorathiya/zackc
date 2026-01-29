// import 'dart:convert';
//
// SellTrade sellTradeFromJson(String str) => SellTrade.fromJson(json.decode(str));
//
// String sellTradeToJson(SellTrade data) => json.encode(data.toJson());
//
// class SellTrade {
//   bool success;
//   dynamic result;
//   dynamic message;
//
//   SellTrade({
//     this.success,
//     this.result,
//     this.message,
//   });
//
//   factory SellTrade.fromJson(Map<String, dynamic> json) => SellTrade(
//     success: json["success"],
//     result: json["result"],
//     message: json["message"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "result": result,
//     "message": message,
//   };
// }

// To parse this JSON data, do
//
//     final sellTrade = sellTradeFromJson(jsonString);

import 'dart:convert';

SellTrade sellTradeFromJson(String str) => SellTrade.fromJson(json.decode(str));

String sellTradeToJson(SellTrade data) => json.encode(data.toJson());

class SellTrade {
  bool status;
  Response response;
  String message;

  SellTrade({
    this.status,
    this.response,
    this.message,
  });

  factory SellTrade.fromJson(Map<String, dynamic> json) => SellTrade(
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

  Response({
    this.pair,
    this.orderId,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    pair: json["pair"],
    orderId: json["order_id"],
  );

  Map<String, dynamic> toJson() => {
    "pair": pair,
    "order_id": orderId,
  };
}
