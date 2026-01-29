// To parse this JSON data, do
//
//     final nonliqOrderBook = nonliqOrderBookFromJson(jsonString);

// ignore_for_file: file_names, constant_identifier_names

import 'dart:convert';

/// Type aliases for screen compatibility
typedef ClosedOrder = CompletedOrder;
typedef nonopenlist = OpenOrdernon;

NonliqOrderBook nonliqOrderBookFromJson(String str) => NonliqOrderBook.fromJson(json.decode(str));

String nonliqOrderBookToJson(NonliqOrderBook data) => json.encode(data.toJson());

class NonliqOrderBook {
  List<BuyMarketDepth>? buyMarketDepth;
  List<SellMarketDepth>? sellMarketDepth;
  List<OpenOrdernon>? openOrders;
  List<CompletedOrder>? completedOrder;
  String? coinone;
  String? cointwo;
  String? userId;
  String? cointwoBal;
 // List<ClosedOrder> closedOrders;
  List<OpenOrdernon>? tradeHistory;
  String? coinoneBal;
  MarketSummary? marketSummary;

  NonliqOrderBook({
    this.buyMarketDepth = null,
    this.sellMarketDepth = null,
    this.openOrders = null,
    this.completedOrder = null,
    this.coinone = null,
    this.cointwo = null,
    this.userId = null,
    this.cointwoBal = null,
  //  this.closedOrders,
    this.tradeHistory = null,
    this.coinoneBal = null,
    this.marketSummary = null,
  });

  factory NonliqOrderBook.fromJson(Map<String, dynamic> json) => NonliqOrderBook(
    buyMarketDepth: json["buy_market_depth"] != null ? List<BuyMarketDepth>.from((json["buy_market_depth"] as List).map((x) => BuyMarketDepth.fromJson(x as Map<String, dynamic>))) : null,
    sellMarketDepth: json["sell_market_depth"] != null ? List<SellMarketDepth>.from((json["sell_market_depth"] as List).map((x) => SellMarketDepth.fromJson(x as Map<String, dynamic>))) : null,
    openOrders: json["open_orders"] != null ? List<OpenOrdernon>.from((json["open_orders"] as List).map((x) => OpenOrdernon.fromJson(x as Map<String, dynamic>))) : null,
    completedOrder: json["completed_order"] != null ? List<CompletedOrder>.from((json["completed_order"] as List).map((x) => CompletedOrder.fromJson(x as Map<String, dynamic>))) : null,
    coinone: json["coinone"]?.toString(),
    cointwo: json["cointwo"]?.toString(),
    userId: json["user_id"]?.toString(),
    cointwoBal: json["cointwo_bal"]?.toString(),
    //closedOrders: List<ClosedOrder>.from(json["closed_orders"].map((x) => ClosedOrder.fromJson(x))),
    tradeHistory: json["trade_history"] != null ? List<OpenOrdernon>.from((json["trade_history"] as List).map((x) => OpenOrdernon.fromJson(x as Map<String, dynamic>))) : null,
    coinoneBal: json["coinone_bal"]?.toString(),
    marketSummary: json["market_summary"] != null ? MarketSummary.fromJson(json["market_summary"] as Map<String, dynamic>) : null,
  );

  Map<String, dynamic> toJson() => {
    "buy_market_depth": buyMarketDepth != null ? List<dynamic>.from(buyMarketDepth!.map((x) => x.toJson())) : null,
    "sell_market_depth": sellMarketDepth != null ? List<dynamic>.from(sellMarketDepth!.map((x) => x.toJson())) : null,
    "open_orders": openOrders != null ? List<dynamic>.from(openOrders!.map((x) => x.toJson())) : null,
    "completed_order": completedOrder != null ? List<dynamic>.from(completedOrder!.map((x) => x.toJson())) : null,
    "coinone": coinone,
    "cointwo": cointwo,
    "user_id": userId,
    "cointwo_bal": cointwoBal,
  //  "closed_orders": List<dynamic>.from(closedOrders.map((x) => x.toJson())),
    "trade_history": tradeHistory != null ? List<dynamic>.from(tradeHistory!.map((x) => x.toJson())) : null,
    "coinone_bal": coinoneBal,
    "market_summary": marketSummary?.toJson(),
  };
}

class BuyMarketDepth {
  Last? price;
  String? remaining;
  String? total;

  BuyMarketDepth({
    this.price,
    this.remaining,
    this.total,
  });

  factory BuyMarketDepth.fromJson(Map<String, dynamic> json) => BuyMarketDepth(
    price: lastValues.map[json["price"]],
    remaining: json["remaining"]?.toString(),
    total: json["total"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "price": price != null ? lastValues.reverse[price!] : null,
    "remaining": remaining,
    "total": total,
  };
}

class SellMarketDepth {
  Last? price;
  String? remaining;
  String? total;

  SellMarketDepth({
    this.price,
    this.remaining,
    this.total,
  });

  factory SellMarketDepth.fromJson(Map<String, dynamic> json) => SellMarketDepth(
    price: lastValues.map[json["price"]],
    remaining: json["remaining"]?.toString(),
    total: json["total"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "price": price != null ? lastValues.reverse[price!] : null,
    "remaining": remaining,
    "total": total,
  };
}

enum Last { THE_00800, SPOT_MARKET }

final lastValues = EnumValues({
  "Spot Market": Last.SPOT_MARKET,
  "0.0800": Last.THE_00800
});

// class ClosedOrder {
//   CreatedAt createdAt;
//   Pair pair;
//   TradeType tradeType;
//   OrderType orderType;
//   Last avgPrice;
//   Last price;
//   String filled;
//   String volume;
//   Total total;
//   Status status;
//
//   ClosedOrder({
//     this.createdAt,
//     this.pair,
//     this.tradeType,
//     this.orderType,
//     this.avgPrice,
//     this.price,
//     this.filled,
//     this.volume,
//     this.total,
//     this.status,
//   });
//
//   factory ClosedOrder.fromJson(Map<String, dynamic> json) => ClosedOrder(
//     createdAt: createdAtValues.map[json["created_at"]],
//     pair: pairValues.map[json["pair"]],
//     tradeType: tradeTypeValues.map[json["trade_type"]],
//     orderType: orderTypeValues.map[json["order_type"]],
//     avgPrice: lastValues.map[json["avg_price"]],
//     price: lastValues.map[json["price"]],
//     filled: json["filled"],
//     volume: json["volume"],
//     total: totalValues.map[json["total"]],
//     status: statusValues.map[json["status"]],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "created_at": createdAtValues.reverse[createdAt],
//     "pair": pairValues.reverse[pair],
//     "trade_type": tradeTypeValues.reverse[tradeType],
//     "order_type": orderTypeValues.reverse[orderType],
//     "avg_price": lastValues.reverse[avgPrice],
//     "price": lastValues.reverse[price],
//     "filled": filled,
//     "volume": volume,
//     "total": totalValues.reverse[total],
//     "status": statusValues.reverse[status],
//   };
// }

enum CreatedAt { THE_20062023, THE_21062023 }

final createdAtValues = EnumValues({
  "20-06-2023": CreatedAt.THE_20062023,
  "21-06-2023": CreatedAt.THE_21062023
});

enum OrderType { BUY, SELL }

final orderTypeValues = EnumValues({
  "Buy": OrderType.BUY,
  "Sell": OrderType.SELL
});

enum Pair { DOGE_TRX }

final pairValues = EnumValues({
  "DOGE/TRX": Pair.DOGE_TRX
});

enum Status { FILLED }

final statusValues = EnumValues({
  "FILLED": Status.FILLED
});

enum Total { THE_0800000_TRX, THE_1600000_TRX }

final totalValues = EnumValues({
  "0.800000 TRX": Total.THE_0800000_TRX,
  "1.600000 TRX": Total.THE_1600000_TRX
});

enum TradeType { SPOT_LIMIT, SPOT_MARKET }

final tradeTypeValues = EnumValues({
  "Spot Limit": TradeType.SPOT_LIMIT,
  "Spot Market": TradeType.SPOT_MARKET
});

class CompletedOrder {
  String? executedPrice;
  String? executedVolume;
  CreatedAt? createdAt;

  CompletedOrder({
    this.executedPrice,
    this.executedVolume,
    this.createdAt,
  });

  factory CompletedOrder.fromJson(Map<String, dynamic> json) => CompletedOrder(
    executedPrice: json["executed_price"]?.toString(),
    executedVolume: json["executed_volume"]?.toString(),
    createdAt: createdAtValues.map[json["created_at"]],
  );

  Map<String, dynamic> toJson() => {
    "executed_price": executedPrice,
    "executed_volume": executedVolume,
    "created_at": createdAt != null ? createdAtValues.reverse[createdAt!] : null,
  };
}

class MarketSummary {
  Last? last;
  Last? low;
  String? high;
  String? volume;
  String? exchange;

  MarketSummary({
    this.last,
    this.low,
    this.high,
    this.volume,
    this.exchange,
  });

  factory MarketSummary.fromJson(Map<String, dynamic> json) => MarketSummary(
    last: lastValues.map[json["Last"]],
    low: lastValues.map[json["Low"]],
    high: json["High"]?.toString(),
    volume: json["Volume"]?.toString(),
    exchange: json["Exchange"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "Last": last != null ? lastValues.reverse[last!] : null,
    "Low": low != null ? lastValues.reverse[low!] : null,
    "High": high,
    "Volume": volume,
    "Exchange": exchange,
  };
}

class OpenOrdernon {
  CreatedAt? createdAt;
  Pair? pair;
  TradeType? tradeType;
  OrderType? orderType;
  Last? price;
  String? volume;
  String? filled;
  Value? value;
  Fee? fee;

  OpenOrdernon({
    this.createdAt,
    this.pair,
    this.tradeType,
    this.orderType,
    this.price,
    this.volume,
    this.filled,
    this.value,
    this.fee,
  });

  factory OpenOrdernon.fromJson(Map<String, dynamic> json) => OpenOrdernon(
    createdAt: createdAtValues.map[json["created_at"]],
    pair: pairValues.map[json["pair"]],
    tradeType: tradeTypeValues.map[json["trade_type"]],
    orderType: orderTypeValues.map[json["order_type"]],
    price: lastValues.map[json["price"]],
    volume: json["volume"]?.toString(),
    filled: json["filled"]?.toString(),
    value: valueValues.map[json["value"]],
    fee: feeValues.map[json["fee"]],
  );

  Map<String, dynamic> toJson() => {
    "created_at": createdAt != null ? createdAtValues.reverse[createdAt!] : null,
    "pair": pair != null ? pairValues.reverse[pair!] : null,
    "trade_type": tradeType != null ? tradeTypeValues.reverse[tradeType!] : null,
    "order_type": orderType != null ? orderTypeValues.reverse[orderType!] : null,
    "price": price != null ? lastValues.reverse[price!] : null,
    "volume": volume,
    "filled": filled,
    "value": value != null ? valueValues.reverse[value!] : null,
    "fee": fee != null ? feeValues.reverse[fee!] : null,
  };
}

enum Fee { THE_002000000_DOGE, THE_010000000_DOGE, THE_001600000_TRX }

final feeValues = EnumValues({
  "0.01600000 TRX": Fee.THE_001600000_TRX,
  "0.02000000 DOGE": Fee.THE_002000000_DOGE,
  "0.10000000 DOGE": Fee.THE_010000000_DOGE
});

enum Value { THE_0800000, THE_0160000_TRX, THE_0800000_TRX }

final valueValues = EnumValues({
  "0.160000 TRX": Value.THE_0160000_TRX,
  "0.800000": Value.THE_0800000,
  "0.800000 TRX": Value.THE_0800000_TRX
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
