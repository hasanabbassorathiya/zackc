// To parse this JSON data, do
//
//     final binanceOrderbookModel = binanceOrderbookModelFromJson(jsonString);

import 'dart:convert';

BinanceOrderbookModel binanceOrderbookModelFromJson(String str) => BinanceOrderbookModel.fromJson(json.decode(str));

String binanceOrderbookModelToJson(BinanceOrderbookModel data) => json.encode(data.toJson());

class BinanceOrderbookModel {
  String? binanceOrderbookModelE;
  int? e;
  String? s;
  int? u;
  int? binanceOrderbookModelU;
  List<List<String>>? b;
  List<List<String>>? a;

  BinanceOrderbookModel({
    this.binanceOrderbookModelE = null,
    this.e = null,
    this.s = null,
    this.u = null,
    this.binanceOrderbookModelU = null,
    this.b = null,
    this.a = null,
  });

  factory BinanceOrderbookModel.fromJson(Map<String, dynamic> json) => BinanceOrderbookModel(
    binanceOrderbookModelE: json["e"]?.toString(),
    e: json["E"],
    s: json["s"]?.toString(),
    u: json["U"],
    binanceOrderbookModelU: json["u"],
    b: json["b"] != null ? List<List<String>>.from((json["b"] as List).map((x) => List<String>.from((x as List).map((e) => e.toString())))) : null,
    a: json["a"] != null ? List<List<String>>.from((json["a"] as List).map((x) => List<String>.from((x as List).map((e) => e.toString())))) : null,
  );

  Map<String, dynamic> toJson() => {
    "e": binanceOrderbookModelE,
    "E": e,
    "s": s,
    "U": u,
    "u": binanceOrderbookModelU,
    "b": b != null ? List<dynamic>.from(b!.map((x) => List<dynamic>.from(x.map((x) => x)))) : null,
    "a": a != null ? List<dynamic>.from(a!.map((x) => List<dynamic>.from(x.map((x) => x)))) : null,
  };
}
