// To parse this JSON data, do
//
//     final recoveryKeyData = recoveryKeyDataFromJson(jsonString);

import 'dart:convert';

RecoveryKeyData recoveryKeyDataFromJson(String str) => RecoveryKeyData.fromJson(json.decode(str));

String recoveryKeyDataToJson(RecoveryKeyData data) => json.encode(data.toJson());

class RecoveryKeyData {
  bool? status;
  RecoveryKeyResponse? response;
  String? message;

  RecoveryKeyData({
    this.status,
    this.response,
    this.message,
  });

  factory RecoveryKeyData.fromJson(Map<String, dynamic> json) => RecoveryKeyData(
    status: json["status"],
    response: json["response"] == null ? null : RecoveryKeyResponse.fromJson(json["response"] as Map<String, dynamic>),
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class RecoveryKeyResponse {
  String? passphrase;
  int? randomCode;

  RecoveryKeyResponse({
    this.passphrase,
    this.randomCode,
  });

  factory RecoveryKeyResponse.fromJson(Map<String, dynamic> json) => RecoveryKeyResponse(
    passphrase: json["passphrase"]?.toString(),
    randomCode: json["random_code"],
  );

  Map<String, dynamic> toJson() => {
    "passphrase": passphrase,
    "random_code": randomCode,
  };
}
