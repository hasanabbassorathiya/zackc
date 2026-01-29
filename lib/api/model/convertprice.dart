// To parse this JSON data, do
//
//     final convertprice = convertpriceFromJson(jsonString);

import 'dart:convert';

Convertprice convertpriceFromJson(String str) => Convertprice.fromJson(json.decode(str));

String convertpriceToJson(Convertprice data) => json.encode(data.toJson());

class Convertprice {
  Convertprice({
    this.result,
    this.success,
    this.message,
  });

  convpricee result;
  bool success;
  String message;

  factory Convertprice.fromJson(Map<String, dynamic> json) => Convertprice(
    result: json["result"] == null ? null : convpricee.fromJson(json["result"]),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "result": result.toJson(),
    "success": success,
    "message": message,
  };
}

class convpricee {
  convpricee({
    this.convprice,
  });

  String convprice;

  factory convpricee.fromJson(Map<String, dynamic> json) => convpricee(
    convprice: json["convprice"],
  );

  Map<String, dynamic> toJson() => {
    "convprice": convprice,
  };
}
