// ignore_for_file: file_names

import 'dart:convert';

OrderBookData orderBookDataFromJson(String str) =>
    OrderBookData.fromJson(json.decode(str));

String orderBookDataToJson(OrderBookData data) => json.encode(data.toJson());

class OrderBookData {
  bool? status;
  OrderBookResponse? response;
  String? message;

  OrderBookData({
    this.status,
    this.response,
    this.message,
  });

  factory OrderBookData.fromJson(Map<String, dynamic> json) => OrderBookData(
    status: json["status"],
        response: json["response"] == null
            ? null
            : OrderBookResponse.fromJson(json["response"]),
        message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "response": response?.toJson(),
        "message": message,
      };
}

class OrderBookResponse {
  List<Order>? buy;
  List<Order>? sell;
  dynamic currentPrice;
  dynamic marketPrice;
  dynamic change;
  dynamic high;
  dynamic low;
  dynamic volume;
  String? pair;

  OrderBookResponse({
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

  factory OrderBookResponse.fromJson(Map<String, dynamic> json) =>
      OrderBookResponse(
        buy: json["buy"] == null
            ? []
            : List<Order>.from(json["buy"].map((x) => Order.fromJson(x))),
        sell: json["sell"] == null
            ? []
            : List<Order>.from(json["sell"].map((x) => Order.fromJson(x))),
        currentPrice: json["current_price"],
        marketPrice: json["market_price"],
        change: json["change"],
        high: json["high"],
        low: json["low"],
        volume: json["volume"],
    pair: json["pair"],
  );

  Map<String, dynamic> toJson() => {
        "buy": buy == null ? [] : List<dynamic>.from(buy!.map((x) => x.toJson())),
        "sell":
            sell == null ? [] : List<dynamic>.from(sell!.map((x) => x.toJson())),
        "current_price": currentPrice,
        "market_price": marketPrice,
        "change": change,
        "high": high,
        "low": low,
    "volume": volume,
        "pair": pair,
  };
}

class Order {
  dynamic price;
  dynamic amount; // or volume
  dynamic total; // sometimes total value

  Order({
    this.price,
    this.amount,
    this.total,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        price: json["price"],
        amount: json["amount"] ?? json["volume"], // handle inconsistent naming
        total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "price": price,
        "amount": amount,
        "total": total,
  };
}
