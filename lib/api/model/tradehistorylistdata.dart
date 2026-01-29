// class TradeBuyHistory {
//   TradeBuyHistoryResult result;
//   bool success;
//   String message;
//
//   TradeBuyHistory({this.result, this.success, this.message});
//
//   TradeBuyHistory.fromJson(Map<String, dynamic> json) {
//     result =
//     json['result'] != null ? new TradeBuyHistoryResult.fromJson(json['result']) : null;
//     success = json['success'];
//     message = json['message'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.result != null) {
//       data['result'] = this.result.toJson();
//     }
//     data['success'] = this.success;
//     data['message'] = this.message;
//     return data;
//   }
// }
//
// class TradeBuyHistoryResult {
//   List<Market> market;
//   List<TradeBuyHistroyData> histroy;
//   int count;
//
//   TradeBuyHistoryResult({this.market, this.histroy, this.count});
//
//   TradeBuyHistoryResult.fromJson(Map<String, dynamic> json) {
//     if (json['market'] != null) {
//       market = new List<Market>();
//       json['market'].forEach((v) {
//         market.add(new Market.fromJson(v));
//       });
//     }
//     if (json['histroy'] != null) {
//       histroy = new List<TradeBuyHistroyData>();
//       json['histroy'].forEach((v) {
//         histroy.add(new TradeBuyHistroyData.fromJson(v));
//       });
//     }
//     count = json['count'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.market != null) {
//       data['market'] = this.market.map((v) => v.toJson()).toList();
//     }
//     if (this.histroy != null) {
//       data['histroy'] = this.histroy.map((v) => v.toJson()).toList();
//     }
//     data['count'] = this.count;
//     return data;
//   }
// }
//
// class Market {
//   String pairone;
//   String pairtwo;
//   String pair;
//
//   Market({this.pairone, this.pairtwo, this.pair});
//
//   Market.fromJson(Map<String, dynamic> json) {
//     pairone = json['pairone'];
//     pairtwo = json['pairtwo'];
//     pair = json['pair'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['pairone'] = this.pairone;
//     data['pairtwo'] = this.pairtwo;
//     data['pair'] = this.pair;
//     return data;
//   }
// }
//
// class TradeBuyHistroyData {
//   String date;
//   String createdAt;
//   String pair;
//   String type;
//   String ordertype;
//   String price;
//   String quantity;
//   String remaining;
//   String fee;
//   String total;
//   String status;
//   String tid;
//
//   TradeBuyHistroyData(
//       {this.date,
//         this.createdAt,
//         this.pair,
//         this.type,
//         this.ordertype,
//         this.price,
//         this.quantity,
//         this.remaining,
//         this.fee,
//         this.total,
//         this.status,
//         this.tid});
//
//   TradeBuyHistroyData.fromJson(Map<String, dynamic> json) {
//     date = json['date'];
//     createdAt = json['created_at'];
//     pair = json['pair'];
//     type = json['type'];
//     ordertype = json['ordertype'];
//     price = json['price'];
//     quantity = json['quantity'];
//     remaining = json['remaining'];
//     fee = json['fee'];
//     total = json['total'];
//     status = json['status'];
//     tid = json['tid'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['date'] = this.date;
//     data['created_at'] = this.createdAt;
//     data['pair'] = this.pair;
//     data['type'] = this.type;
//     data['ordertype'] = this.ordertype;
//     data['price'] = this.price;
//     data['quantity'] = this.quantity;
//     data['remaining'] = this.remaining;
//     data['fee'] = this.fee;
//     data['total'] = this.total;
//     data['status'] = this.status;
//     data['tid'] = this.tid;
//     return data;
//   }
// }
// To parse this JSON data, do
//
//     final tradeBuyHistory = tradeBuyHistoryFromJson(jsonString);

// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';

TradeBuyHistory tradeBuyHistoryFromJson(String str) => TradeBuyHistory.fromJson(json.decode(str));

String tradeBuyHistoryToJson(TradeBuyHistory data) => json.encode(data.toJson());

class TradeBuyHistory {
  TradeBuyHistory({
    required this.result,
    required this.success,
    required this.message,
  });

  final Result result;
  final bool success;
  final String message;

  factory TradeBuyHistory.fromJson(Map<String, dynamic> json) => TradeBuyHistory(
    result: Result.fromJson(json["result"]),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "result": result.toJson(),
    "success": success,
    "message": message,
  };
}

class Result {
  Result({
    required this.history,
  });

  final List<TradeBuyHistroyData> history;

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    history: List<TradeBuyHistroyData>.from(json["history"].map((x) => TradeBuyHistroyData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "history": List<dynamic>.from(history.map((x) => x.toJson())),
  };
}

class TradeBuyHistroyData {
  TradeBuyHistroyData({
    required this.id,
    required this.uid,
    required this.createdAt,
    required this.orderType,
    required this.pair,
    required this.type,
    required this.price,
    required this.originalPrice,
    required this.volume,
    required this.remaining,
    required this.value,
    required this.fees,
    required this.status,
    required this.pairString,
    required this.coinone,
    required this.cointwo,
    required this.statusString,
    required this.orderTypeString,
  });

  final int id;
  final int uid;
  final DateTime createdAt;
  final int orderType;
  final int pair;
  final String type;
  final dynamic price;
  final String originalPrice;
  final String volume;
  final String remaining;
  final String value;
  final String fees;
  final int status;
  final String pairString;
  final String coinone;
  final String cointwo;
  final String statusString;
  final String orderTypeString;

  factory TradeBuyHistroyData.fromJson(Map<String, dynamic> json) => TradeBuyHistroyData(
    id: json["id"],
    uid: json["uid"],
    createdAt: DateTime.parse(json["created_at"]),
    orderType: json["order_type"],
    pair: json["pair"],
    type: json["type"],
    price: json["price"],
    originalPrice: json["original_price"],
    volume: json["volume"],
    remaining: json["remaining"],
    value: json["value"],
    fees: json["fees"],
    status: json["status"],
    pairString: json["pair_string"],
    coinone: json["coinone"],
    cointwo: json["cointwo"],
    statusString: json["status_string"],
    orderTypeString: json["order_type_string"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "uid": uid,
    "created_at": createdAt.toIso8601String(),
    "order_type": orderType,
    "pair": pair,
    "type": type,
    "price": price,
    "original_price": originalPrice,
    "volume": volume,
    "remaining": remaining,
    "value": value,
    "fees": fees,
    "status": status,
    "pair_string": pairString,
    "coinone": coinone,
    "cointwo": cointwo,
    "status_string": statusString,
    "order_type_string": orderTypeString,
  };
}
