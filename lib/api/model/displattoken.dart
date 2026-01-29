// To parse this JSON data, do
//
//     final dsplayToken = dsplayTokenFromJson(jsonString);

import 'dart:convert';

DsplayToken dsplayTokenFromJson(String str) => DsplayToken.fromJson(json.decode(str));

String dsplayTokenToJson(DsplayToken data) => json.encode(data.toJson());

class DsplayToken {
  DsplayToken({
    this.result,
    this.success,
    this.message,
  });

  List<DisToken> result;
  bool success;
  String message;

  factory DsplayToken.fromJson(Map<String, dynamic> json) => DsplayToken(
    result: List<DisToken>.from(json["result"].map((x) => DisToken.fromJson(x))),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "result": List<dynamic>.from(result.map((x) => x.toJson())),
    "success": success,
    "message": message,
  };
}

class DisToken {
  DisToken({
    this.network,
  });

  String network;

  factory DisToken.fromJson(Map<String, dynamic> json) => DisToken(
    network: json["network"],
  );

  Map<String, dynamic> toJson() => {
    "network": network,
  };
}
