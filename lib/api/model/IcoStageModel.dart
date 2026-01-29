// To parse this JSON data, do
//
//     final icoStagesModel = icoStagesModelFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

IcoStagesModel icoStagesModelFromJson(String str) => IcoStagesModel.fromJson(json.decode(str));

String icoStagesModelToJson(IcoStagesModel data) => json.encode(data.toJson());

class IcoStagesModel {
  bool? status;
  List<StageListResult>? response;
  String? message;

  IcoStagesModel({
    this.status,
    this.response,
    this.message,
  });

  factory IcoStagesModel.fromJson(Map<String, dynamic> json) => IcoStagesModel(
    status: json["status"],
    response: json["response"] != null
        ? List<StageListResult>.from((json["response"] as List).map((x) => StageListResult.fromJson(x as Map<String, dynamic>)))
        : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response != null ? List<dynamic>.from(response!.map((x) => x.toJson())) : null,
    "message": message,
  };
}

class StageListResult {
  int? stage;
  int? totalCoin;
  String? startDate;
  String? endDate;
  double? price;
  String? currency;
  int? minToken;
  int? maxToken;
  String? status;

  StageListResult({
    this.stage,
    this.totalCoin,
    this.startDate,
    this.endDate,
    this.price,
    this.currency,
    this.minToken,
    this.maxToken,
    this.status,
  });

  factory StageListResult.fromJson(Map<String, dynamic> json) => StageListResult(
    stage: json["stage"],
    totalCoin: json["total_coin"],
    startDate: json["start_date"]?.toString(),
    endDate: json["end_date"]?.toString(),
    price: (json["price"] as num?)?.toDouble(),
    currency: json["currency"],
    minToken: json["min_token"],
    maxToken: json["max_token"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "stage": stage,
    "total_coin": totalCoin,
    "start_date": startDate,
    "end_date": endDate,
    "price": price,
    "currency": currency,
    "min_token": minToken,
    "max_token": maxToken,
    "status": status,
  };
}
