// ignore_for_file: file_names

import 'dart:convert';

OrderhistoryModel orderhistoryModelFromJson(String str) =>
    OrderhistoryModel.fromJson(json.decode(str));

String orderhistoryModelToJson(OrderhistoryModel data) =>
    json.encode(data.toJson());

class OrderhistoryModel {
  bool? status;
  List<OrderHistoryResponse>? response;
  String? message;

  OrderhistoryModel({
    this.status,
    this.response,
    this.message,
  });

  factory OrderhistoryModel.fromJson(Map<String, dynamic> json) =>
      OrderhistoryModel(
    status: json["status"],
        response: json["response"] == null
            ? []
            : List<OrderHistoryResponse>.from(
                json["response"].map((x) => OrderHistoryResponse.fromJson(x))),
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

class OrderHistoryResponse {
  dynamic id;
  dynamic price;
  dynamic volume;
  dynamic remaining;
  dynamic status;
  String? type;
  String? pair;
  String? createdAt;

  OrderHistoryResponse({
    this.id,
    this.price,
    this.volume,
    this.remaining,
    this.status,
    this.type,
    this.pair,
    this.createdAt,
  });

  factory OrderHistoryResponse.fromJson(Map<String, dynamic> json) =>
      OrderHistoryResponse(
        id: json["id"],
    price: json["price"],
    volume: json["volume"],
        remaining: json["remaining"],
    status: json["status"],
        type: json["type"],
        pair: json["pair"],
        createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
        "id": id,
    "price": price,
    "volume": volume,
        "remaining": remaining,
    "status": status,
        "type": type,
        "pair": pair,
        "created_at": createdAt,
  };
}
