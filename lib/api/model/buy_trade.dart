//
//
// import 'dart:convert';
//
// BuyTrade buyTradeFromJson(String str) => BuyTrade.fromJson(json.decode(str));
//
// String buyTradeToJson(BuyTrade data) => json.encode(data.toJson());
//
// class BuyTrade {
//   BuyTrade({
//     this.result,
//     this.success,
//     this.message,
//   });
//
//   dynamic result;
//   bool success;
//   String message;
//
//   factory BuyTrade.fromJson(Map<String, dynamic> json) => BuyTrade(
//     result: json["result"],
//     success: json["success"] == null ? null : json["success"],
//     message: json["message"] == null ? null : json["message"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "result": result,
//     "success": success == null ? null : success,
//     "message": message == null ? null : message,
//   };
// }

// To parse this JSON data, do
//
//     final buyTrade = buyTradeFromJson(jsonString);

import 'dart:convert';

BuyTrade buyTradeFromJson(String str) => BuyTrade.fromJson(json.decode(str));

String buyTradeToJson(BuyTrade data) => json.encode(data.toJson());

class BuyTrade {
  bool status;
  Response response;
  String message;

  BuyTrade({
    this.status,
    this.response,
    this.message,
  });

  factory BuyTrade.fromJson(Map<String, dynamic> json) => BuyTrade(
    status: json["status"],
    response: json["result"] == "" ? null :Response.fromJson(json["response"]),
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
