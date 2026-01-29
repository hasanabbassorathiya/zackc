// To parse this JSON data, do
//
//     final conversionRate = conversionRateFromJson(jsonString);

import 'dart:convert';

ConversionRate conversionRateFromJson(String str) => ConversionRate.fromJson(json.decode(str));

String conversionRateToJson(ConversionRate data) => json.encode(data.toJson());

class ConversionRate {
  bool? status;
  calamt? response;
  String? message;

  ConversionRate({
    this.status,
    this.response,
    this.message,
  });

  factory ConversionRate.fromJson(Map<String, dynamic> json) => ConversionRate(
    status: json["status"],
    response: json["response"] == null ? null : calamt.fromJson(json["response"] as Map<String, dynamic>),
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class calamt {
  String? livePrice;
  String? clivePrice;
  String? inverseRate;
  String? getConversion;
  String? convertCrypto;

  calamt({
    this.livePrice,
    this.clivePrice,
    this.inverseRate,
    this.getConversion,
    this.convertCrypto,
  });

  factory calamt.fromJson(Map<String, dynamic> json) => calamt(
    livePrice: json["live_price"]?.toString(),
    clivePrice: json["clive_price"]?.toString(),
    inverseRate: json["inverse_rate"]?.toString(),
    getConversion: json["get_conversion"]?.toString(),
    convertCrypto: json["convert_crypto"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "live_price": livePrice,
    "clive_price": clivePrice,
    "inverse_rate": inverseRate,
    "get_conversion": getConversion,
    "convert_crypto": convertCrypto,
  };
}
