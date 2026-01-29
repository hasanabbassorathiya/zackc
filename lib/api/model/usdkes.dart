// To parse this JSON data, do
//
//     final usdkesvalue = usdkesvalueFromJson(jsonString);

// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

Usdkesvalue usdkesvalueFromJson(String str) => Usdkesvalue.fromJson(json.decode(str));

String usdkesvalueToJson(Usdkesvalue data) => json.encode(data.toJson());

class Usdkesvalue {
  Usdkesvalue({
    this.success,
    this.message,
    this.result,
  });

  bool success;
  String message;
  Kesresult result;

  factory Usdkesvalue.fromJson(Map<String, dynamic> json) => Usdkesvalue(
    success: json["success"],
    message: json["message"],
    result: json["result"] == null ? null : Kesresult.fromJson(json["result"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "result": result == null ? null : result.toJson(),
  };
}

class Kesresult {
  Kesresult({
    this.price,
  });

  dynamic price;

  factory Kesresult.fromJson(Map<String, dynamic> json) => Kesresult(
    price: json["price"] == null ? null : json["price"].toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "price": price,
  };
}
