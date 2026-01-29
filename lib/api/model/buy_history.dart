// To parse this JSON data, do
//
//     final buyHistory = buyHistoryFromJson(jsonString);

// ignore_for_file: prefer_null_aware_operators, constant_identifier_names

import 'dart:convert';

BuyHistoryModel buyHistoryFromJson(String str) => BuyHistoryModel.fromJson(json.decode(str));

String buyHistoryToJson(BuyHistoryModel data) => json.encode(data.toJson());

class BuyHistoryModel {
  BuyHistoryModel({
    this.result,
    this.success,
    this.message,
  });

  Result? result;
  bool? success;
  String? message;

  factory BuyHistoryModel.fromJson(Map<String, dynamic>? json) => BuyHistoryModel(
    result: json?["result"] == null ? null : Result.fromJson(json?["result"]),
    success: json?["success"],
    message: json?  ["message"],
  );

  Map<String, dynamic> toJson() => {
    "result": result == null ? null : result?.toJson(),
    "success": success,
    "message": message,
  };
}

class Result {
  Result({
    this.market,
    this.histroy,
    this.count,
  });

  List<Market> market;
  List<dynamic> histroy;
  int count;

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    market: json["market"] == null ? null : List<Market>.from(json["market"].map((x) => Market.fromJson(x))),
    histroy: json["histroy"] == null ? null : List<dynamic>.from(json["histroy"].map((x) => x)),
    count: json["count"],
  );

  Map<String, dynamic> toJson() => {
    "market": market == null ? null : List<dynamic>.from(market.map((x) => x.toJson())),
    "histroy": histroy == null ? null : List<dynamic>.from(histroy.map((x) => x)),
    "count": count,
  };
}

class Market {
  Market({
    this.pairone,
    this.pairtwo,
    this.pair,
  });

  String pairone;
  Pairtwo pairtwo;
  String pair;

  factory Market.fromJson(Map<String, dynamic> json) => Market(
    pairone: json["pairone"],
    pairtwo: json["pairtwo"] == null ? null : pairtwoValues.map[json["pairtwo"]],
    pair: json["pair"],
  );

  Map<String, dynamic> toJson() => {
    "pairone": pairone,
    "pairtwo": pairtwo == null ? null : pairtwoValues.reverse[pairtwo],
    "pair": pair,
  };
}

enum Pairtwo { USD, EUR }

final pairtwoValues = EnumValues({
  "EUR": Pairtwo.EUR,
  "USD": Pairtwo.USD
});

class EnumValues<T> {
  Map<String, T> map;
  Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap ??= map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
