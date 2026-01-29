


// To parse this JSON data, do
//
//     final icochartModel = icochartModelFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

IcochartModel icochartModelFromJson(String str) => IcochartModel.fromJson(json.decode(str));

String icochartModelToJson(IcochartModel data) => json.encode(data.toJson());

class IcochartModel {
  bool? status;
  List<TokensaleResponse>? response;
  String? message;

  IcochartModel({
    this.status,
    this.response,
    this.message,
  });

  factory IcochartModel.fromJson(Map<String, dynamic> json) => IcochartModel(
    status: json["status"],
    response: json["response"] != null
        ? List<TokensaleResponse>.from((json["response"] as List).map((x) => TokensaleResponse.fromJson(x as Map<String, dynamic>)))
        : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response != null ? List<dynamic>.from(response!.map((x) => x.toJson())) : null,
    "message": message,
  };
}

class TokensaleResponse {
  int? creditAmnt;
  String? createdAt;
  String? dateOnly;
  String? monthOnly;

  TokensaleResponse({
    this.creditAmnt,
    this.createdAt,
    this.dateOnly,
    this.monthOnly,
  });

  factory TokensaleResponse.fromJson(Map<String, dynamic> json) => TokensaleResponse(
    creditAmnt: json["credit_amnt"],
    createdAt: json["created_at"],
    dateOnly: json["date_only"],
    monthOnly: json["month_only"],
  );

  Map<String, dynamic> toJson() => {
    "credit_amnt": creditAmnt,
    "created_at": createdAt,
    "date_only": dateOnly,
    "month_only": monthOnly,
  };
}
