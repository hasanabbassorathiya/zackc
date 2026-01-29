import 'dart:convert';

CancelOrder cancelOrderFromJson(String str) => CancelOrder.fromJson(json.decode(str));

String cancelOrderToJson(CancelOrder data) => json.encode(data.toJson());

class CancelOrder {
  bool? status;
  String? response;
  int? pair;
  String? message;

  CancelOrder({
    this.status,
    this.response,
    this.pair,
    this.message,
  });

  factory CancelOrder.fromJson(Map<String, dynamic> json) => CancelOrder(
    status: json["status"],
    response: json["response"],
    pair: json["pair"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response,
    "pair": pair,
    "message": message,
  };
}
