// ignore_for_file: file_names

import 'dart:convert';

Live liveFromJson(String str) => Live.fromJson(json.decode(str));

String liveToJson(Live data) => json.encode(data.toJson());

class Live {
  bool? status;
  List<LiveResponse>? response;
  String? message;

  Live({
    this.status,
    this.response,
    this.message,
  });

  factory Live.fromJson(Map<String, dynamic> json) => Live(
    status: json["status"],
        response: json["response"] == null
            ? []
            : (json["response"]["market"] == null 
                ? [] 
                : List<LiveResponse>.from(json["response"]["market"].map((x) => LiveResponse.fromJson(x)))), // FIXED: API wraps list in 'market' key inside response
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "response": response == null
            ? []
            : List<dynamic>.from(response!.map((x) => x.toJson())),
    "message": message,
  };
}

/// Alias for LiveResponse - used by screens as "Marketlist"
typedef Marketlist = LiveResponse;

class LiveResponse {
  String? pair;
  dynamic price;
  dynamic change;
  dynamic volume;
  dynamic high;
  dynamic low;
  String? type;
  String? image;
  // Mutable fields for websocket updates (dashboard uses these)
  String? coinone;
  String? cointwo;
  dynamic lastPrice;
  dynamic the24Hrchange;
  // Fields used by trade_before_login
  dynamic id;
  dynamic buyTradeFee;
  dynamic sellTradeFee;
  dynamic minPriceMovement;

  LiveResponse({
    this.pair,
    this.price,
    this.change,
    this.volume,
    this.high,
    this.low,
    this.type,
    this.image,
    this.coinone,
    this.cointwo,
    this.lastPrice,
    this.the24Hrchange,
    this.id,
    this.buyTradeFee,
    this.sellTradeFee,
    this.minPriceMovement,
  });

  factory LiveResponse.fromJson(Map<String, dynamic> json) {
    final pair = json["pair"] ?? (json["coinone"] != null && json["cointwo"] != null
        ? "${json["coinone"]}/${json["cointwo"]}"
        : null);
    final coinone = json["coinone"]?.toString() ?? (pair?.split("/").first);
    final cointwo = json["cointwo"]?.toString() ?? (pair != null && pair.contains("/") ? pair.split("/").last : null);
    return LiveResponse(
      pair: pair,
      price: json["last_price"],
      change: json["24hrchange"],
      volume: json["volume"],
      high: json["high"],
      low: json["low"],
      type: json["type"]?.toString(),
      image: json["image"],
      coinone: coinone,
      cointwo: cointwo,
      lastPrice: json["last_price"],
      the24Hrchange: json["24hrchange"],
      id: json["id"],
      buyTradeFee: json["buy_trade_fee"] ?? json["buyTradeFee"],
      sellTradeFee: json["sell_trade_fee"] ?? json["sellTradeFee"],
      minPriceMovement: json["min_price_movement"] ?? json["minPriceMovement"],
    );
  }

  Map<String, dynamic> toJson() => {
        "pair": pair,
        "last_price": price,
        "24hrchange": change,
        "volume": volume,
        "high": high,
        "low": low,
        "type": type,
        "image": image,
      };
}
