// ignore_for_file: file_names

import 'dart:convert';

TradeBuyHistory tradeBuyHistoryFromJson(String str) =>
    TradeBuyHistory.fromJson(json.decode(str));

String tradeBuyHistoryToJson(TradeBuyHistory data) =>
    json.encode(data.toJson());

class TradeBuyHistory {
  bool? status;
  List<TradeBuyResponse>? response;
  String? message;

  TradeBuyHistory({
    this.status,
    this.response,
    this.message,
  });

  factory TradeBuyHistory.fromJson(Map<String, dynamic> json) =>
      TradeBuyHistory(
        status: json["status"],
        response: json["response"] == null
            ? []
            : List<TradeBuyResponse>.from(
                json["response"].map((x) => TradeBuyResponse.fromJson(x))),
        message: json["message"],
    );

  Map<String, dynamic> toJson() => {
        "status": status,
        "response": response == null
            ? []
            : List<dynamic>.from(response!.map((x) => x.toJson())),
        "message": message,
      };
}

class TradeBuyResponse {
  dynamic price;
  dynamic volume;
  dynamic value; // or total?
  dynamic fees;
  dynamic commission;
  String? type;
  String? createdAt;

  TradeBuyResponse({
    this.price,
    this.volume,
    this.value,
    this.fees,
    this.commission,
    this.type,
    this.createdAt,
  });

  factory TradeBuyResponse.fromJson(Map<String, dynamic> json) =>
      TradeBuyResponse(
      price: json["price"],
      volume: json["volume"],
      value: json["value"],
      fees: json["fees"],
      commission: json["commission"],
        type: json["type"],
        createdAt: json["created_at"],
      );

  Map<String, dynamic> toJson() => {
        "price": price,
        "volume": volume,
        "value": value,
        "fees": fees,
        "commission": commission,
        "type": type,
        "created_at": createdAt,
      };
  }
