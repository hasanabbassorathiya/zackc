// ignore_for_file: file_names

import 'dart:convert';

/// Type aliases for screen compatibility
typedef nonselllist = NonLiqOrder;
typedef nonbuylist = NonLiqOrder;

Getnonliqorderbookmodel getnonliqorderbookmodelFromJson(String str) =>
    Getnonliqorderbookmodel.fromJson(json.decode(str));

String getnonliqorderbookmodelToJson(Getnonliqorderbookmodel data) =>
    json.encode(data.toJson());

class Getnonliqorderbookmodel {
  bool? status;
  NonLiqResponse? response;
  String? message;

  Getnonliqorderbookmodel({
    this.status,
    this.response,
    this.message,
  });

  factory Getnonliqorderbookmodel.fromJson(Map<String, dynamic> json) =>
      Getnonliqorderbookmodel(
    status: json["status"],
        response: json["mobile"] == null // FIXED: Backend sends 'mobile' key for orderbook details
            ? null
            : NonLiqResponse.fromJson(json["mobile"]),
        message: json["message"] ?? json["mesaage"], // Handle typo in backend 'mesaage'
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "mobile": response?.toJson(),
    "message": message,
  };
}

class NonLiqResponse {
  List<NonLiqOrder>? buy;
  List<NonLiqOrder>? sell;
  dynamic currentPrice;
  dynamic marketPrice;
  dynamic change;
  dynamic high;
  dynamic low;
  dynamic volume;
  String? pair;

  NonLiqResponse({
    this.buy,
    this.sell,
    this.currentPrice,
    this.marketPrice,
    this.change,
    this.high,
    this.low,
    this.volume,
    this.pair,
  });

  factory NonLiqResponse.fromJson(Map<String, dynamic> json) => NonLiqResponse(
        buy: json["buytrades"] == null
            ? []
            : List<NonLiqOrder>.from(
                json["buytrades"].map((x) => NonLiqOrder.fromJson(x))), // FIXED: 'buytrades'
        sell: json["selltrades"] == null
            ? []
            : List<NonLiqOrder>.from(
                json["selltrades"].map((x) => NonLiqOrder.fromJson(x))), // FIXED: 'selltrades'
        currentPrice: json["get_last_price"], // FIXED: 'get_last_price'
        marketPrice: json["market_price"],
        change: json["price_move"], // FIXED: 'price_move'
        high: json["high"],
        low: json["low"],
        volume: json["volume"],
        pair: json["pair"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
        "buytrades": buy == null ? [] : List<dynamic>.from(buy!.map((x) => x.toJson())),
        "selltrades":
            sell == null ? [] : List<dynamic>.from(sell!.map((x) => x.toJson())),
        "get_last_price": currentPrice,
        "market_price": marketPrice,
        "price_move": change,
        "high": high,
        "low": low,
        "volume": volume,
        "pair": pair,
  };
}

class NonLiqOrder {
  dynamic price;
  dynamic amount;
  dynamic total;

  NonLiqOrder({
    this.price,
    this.amount,
    this.total,
  });

  factory NonLiqOrder.fromJson(Map<String, dynamic> json) => NonLiqOrder(
    price: json["price"],
        amount: json["remaining"], // FIXED: Backend sends 'remaining'
        total: json["value"], // FIXED: Backend sends 'value'
  );

  Map<String, dynamic> toJson() => {
    "price": price,
        "remaining": amount,
        "value": total,
  };
}
