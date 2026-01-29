// To parse this JSON data, do
//
//     final confirmmodel = confirmmodelFromJson(jsonString);

import 'dart:convert';

Confirmmodel confirmmodelFromJson(String str) => Confirmmodel.fromJson(json.decode(str));

String confirmmodelToJson(Confirmmodel data) => json.encode(data.toJson());

class Confirmmodel {
  bool? status;
  Response? response;
  String? message;

  Confirmmodel({
    this.status,
    this.response,
    this.message,
  });

  factory Confirmmodel.fromJson(Map<String, dynamic> json) => Confirmmodel(
    status: json["status"],
    response: json["response"] == null || json["response"] == ""
        ? null
        : Response.fromJson(json["response"] is Map ? json["response"] as Map<String, dynamic> : {}),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class Response {
  String? livePrice;
  String? inverseRate;
  String? getConversion;
  String? soldValue;

  Response({
    this.livePrice,
    this.inverseRate,
    this.getConversion,
    this.soldValue,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    livePrice: json["live_price"]?.toString(),
    inverseRate: json["inverse_rate"]?.toString(),
    getConversion: json["get_conversion"]?.toString(),
    soldValue: json["sold_value"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "live_price": livePrice,
    "inverse_rate": inverseRate,
    "get_conversion": getConversion,
    "sold_value": soldValue,
  };
}
