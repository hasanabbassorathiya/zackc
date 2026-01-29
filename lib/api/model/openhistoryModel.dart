// ignore_for_file: file_names

import 'dart:convert';

OpenhistoryModel openhistoryModelFromJson(String str) =>
    OpenhistoryModel.fromJson(json.decode(str));

String openhistoryModelToJson(OpenhistoryModel data) =>
    json.encode(data.toJson());

class OpenhistoryModel {
  bool? status;
  List<OpenHistoryResponse>? response;
  String? message;

  OpenhistoryModel({
    this.status,
    this.response,
    this.message,
  });

  factory OpenhistoryModel.fromJson(Map<String, dynamic> json) =>
      OpenhistoryModel(
    status: json["status"],
        response: json["response"] == null
            ? []
            : List<OpenHistoryResponse>.from(
                json["response"].map((x) => OpenHistoryResponse.fromJson(x))),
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

class OpenHistoryResponse {
  dynamic id;
  dynamic price;
  dynamic volume;
  dynamic remaining;
  dynamic status;
  String? type;
  String? pair;
  String? createdAt;

  OpenHistoryResponse({
    this.id,
    this.price,
    this.volume,
    this.remaining,
    this.status,
    this.type,
    this.pair,
    this.createdAt,
  });

  factory OpenHistoryResponse.fromJson(Map<String, dynamic> json) =>
      OpenHistoryResponse(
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
