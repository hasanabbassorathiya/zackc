// To parse this JSON data, do
//
//     final marketPair = marketPairFromJson(jsonString);

// ignore_for_file: constant_identifier_names

import 'dart:convert';

MarketPair marketPairFromJson(String str) => MarketPair.fromJson(json.decode(str));

String marketPairToJson(MarketPair data) => json.encode(data.toJson());

class MarketPair {
  MarketPair({
    this.success,
    this.error,
    this.message,
    this.result,
  });

  bool success;
  bool error;
  String message;
  List<MarketPairResult> result;

  factory MarketPair.fromJson(Map<String, dynamic> json) => MarketPair(
    success: json["success"],
    error: json["error"],
    message: json["message"],
    result: json["result"] == null ? null : List<MarketPairResult>.from(json["result"].map((x) => MarketPairResult.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "error": error,
    "message": message,
    "result": result == null ? null : List<dynamic>.from(result.map((x) => x.toJson())),
  };
}

class MarketPairResult {
  MarketPairResult({
    this.pairid,
    this.pairone,
    this.pairtwo,
    this.type,
    this.coinoneCommission,
    this.cointwoCommission,
    this.price,
    this.volume,
    this.exchange,
    this.tradePair,
    this.postPair,
    this.image,
  });

  int pairid;
  String pairone;
  String pairtwo;
  int type;
  dynamic coinoneCommission;
  dynamic cointwoCommission;
  String price;
  String volume;
  String exchange;
  String tradePair;
  String postPair;
  String image;

  factory MarketPairResult.fromJson(Map<String, dynamic> json) => MarketPairResult(
    pairid: json["pairid"],
    pairone: json["pairone"],
    pairtwo: json["pairtwo"],
    type: json["type"],
    coinoneCommission: json["coinone_commission"],
    cointwoCommission: json["cointwo_commission"],
    price: json["price"],
    volume: json["volume"],
    exchange: json["exchange"],
    tradePair: json["trade_pair"],
    postPair: json["post_pair"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "pairid": pairid,
    "pairone": pairone,
    "pairtwo": pairtwo == null ? null : pairtwoValues.reverse[pairtwo],
    "type": type,
    "coinone_commission": coinoneCommission,
    "cointwo_commission": cointwoCommission,
    "price": price,
    "volume": volume,
    "exchange": exchange,
    "trade_pair": tradePair,
    "post_pair": postPair,
    "image": image,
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
