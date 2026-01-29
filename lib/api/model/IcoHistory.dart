// To parse this JSON data, do
//
//     final icoHIstoryModel = icoHIstoryModelFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

IcoHIstoryModel icoHIstoryModelFromJson(String str) => IcoHIstoryModel.fromJson(json.decode(str));

String icoHIstoryModelToJson(IcoHIstoryModel data) => json.encode(data.toJson());

class IcoHIstoryModel {
  bool? status;
  List<HistoryResult>? response;
  String? currency;
  String? message;

  IcoHIstoryModel({
    this.status,
    this.response,
    this.currency,
    this.message,
  });

  factory IcoHIstoryModel.fromJson(Map<String, dynamic> json) => IcoHIstoryModel(
    status: json["status"],
    response: json["response"] != null
        ? List<HistoryResult>.from((json["response"] as List).map((x) => HistoryResult.fromJson(x as Map<String, dynamic>)))
        : null,
    currency: json["currency"]?.toString(),
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response != null ? List<dynamic>.from(response!.map((x) => x.toJson())) : null,
    "currency": currency,
    "message": message,
  };
}

class HistoryResult {
  String? createdAt;
  String? orderId;
  String? tokenPriceUsd;
  String? credit;
  String? debit;
  String? remark;
  String? status;

  HistoryResult({
    this.createdAt,
    this.orderId,
    this.tokenPriceUsd,
    this.credit,
    this.debit,
    this.remark,
    this.status,
  });

  factory HistoryResult.fromJson(Map<String, dynamic> json) => HistoryResult(
    createdAt: json["created_at"],
    orderId: json["order_id"],
    tokenPriceUsd: json["token_price_usd"],
    credit: json["credit"],
    debit: json["debit"],
    remark: json["remark"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "created_at": createdAt,
    "order_id": orderId,
    "token_price_usd": tokenPriceUsd,
    "credit": credit,
    "debit": debit,
    "remark": remark,
    "status": status,
  };
}
