// ignore_for_file: file_names

import 'dart:convert';

TradehistorydataModel tradehistorydataModelFromJson(String str) =>
    TradehistorydataModel.fromJson(json.decode(str));

String tradehistorydataModelToJson(TradehistorydataModel data) =>
    json.encode(data.toJson());

class TradehistorydataModel {
  bool? status;
  List<TradeHistoryDataResponse>? response;
  String? message;

  TradehistorydataModel({
    this.status,
    this.response,
    this.message,
  });

  factory TradehistorydataModel.fromJson(Map<String, dynamic> json) =>
      TradehistorydataModel(
    status: json["status"],
        response: json["response"] == null
            ? []
            : List<TradeHistoryDataResponse>.from(json["response"]
                .map((x) => TradeHistoryDataResponse.fromJson(x))),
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

class TradeHistoryDataResponse {
  dynamic price;
  dynamic volume;
  dynamic value;
  dynamic fees;
  dynamic commission;
  String? type;
  String? pair;
  String? createdAt;

  TradeHistoryDataResponse({
    this.price,
    this.volume,
    this.value,
    this.fees,
    this.commission,
    this.type,
    this.pair,
    this.createdAt,
  });

  factory TradeHistoryDataResponse.fromJson(Map<String, dynamic> json) =>
      TradeHistoryDataResponse(
        price: json["price"],
        volume: json["volume"],
        value: json["value"],
        fees: json["fees"],
        commission: json["commission"],
        type: json["type"],
        pair: json["pair"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
        "price": price,
        "volume": volume,
        "value": value,
        "fees": fees,
        "commission": commission,
        "type": type,
        "pair": pair,
    "created_at": createdAt,
      };
}
