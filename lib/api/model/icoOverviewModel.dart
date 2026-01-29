// To parse this JSON data, do
//
//     final icoOverviewModel = icoOverviewModelFromJson(jsonString);

// ignore_for_file: file_names, camel_case_types

import 'dart:convert';

IcoOverviewModel icoOverviewModelFromJson(String str) => IcoOverviewModel.fromJson(json.decode(str));

String icoOverviewModelToJson(IcoOverviewModel data) => json.encode(data.toJson());

class IcoOverviewModel {
  bool? status;
  icoOverviewDetailsResponse? response;
  String? message;

  IcoOverviewModel({
    this.status,
    this.response,
    this.message,
  });

  factory IcoOverviewModel.fromJson(Map<String, dynamic> json) => IcoOverviewModel(
    status: json["status"],
    response: json["response"] != null ? icoOverviewDetailsResponse.fromJson(json["response"] as Map<String, dynamic>) : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class icoOverviewDetailsResponse {
  String? tokenSupply;
  String? purhasedTokens;
  String? currentToken;

  icoOverviewDetailsResponse({
    this.tokenSupply,
    this.purhasedTokens,
    this.currentToken,
  });

  factory icoOverviewDetailsResponse.fromJson(Map<String, dynamic> json) => icoOverviewDetailsResponse(
    tokenSupply: json["tokenSupply"],
    purhasedTokens: json["purhasedTokens"],
    currentToken: json["current_token"],
  );

  Map<String, dynamic> toJson() => {
    "tokenSupply": tokenSupply,
    "purhasedTokens": purhasedTokens,
    "current_token": currentToken,
  };
}
