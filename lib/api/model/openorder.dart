// // To parse this JSON data, do
// //
// //     final openorderr = openorderrFromJson(jsonString);
//
// import 'dart:convert';
//
// Openorderr openorderrFromJson(String str) => Openorderr.fromJson(json.decode(str));
//
// String openorderrToJson(Openorderr data) => json.encode(data.toJson());
//
// class Openorderr {
//   Openorderr({
//     this.result,
//     this.success,
//     this.message,
//   });
//
//   Result result;
//   bool success;
//   String message;
//
//   factory Openorderr.fromJson(Map<String, dynamic> json) => Openorderr(
//     result: json["result"] == null ? null : Result.fromJson(json["result"]),
//     success: json["success"] == null ? null : json["success"],
//     message: json["message"] == null ? null : json["message"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "result": result == null ? null : result.toJson(),
//     "success": success == null ? null : success,
//     "message": message == null ? null : message,
//   };
// }
//
// class Result {
//   Result({
//     this.openorder,
//   });
//
//   List<Openorder> openorder;
//
//   factory Result.fromJson(Map<String, dynamic> json) => Result(
//     openorder: json["openorder"] == null ? null : List<Openorder>.from(json["openorder"].map((x) => Openorder.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "openorder": openorder == null ? null : List<dynamic>.from(openorder.map((x) => x.toJson())),
//   };
// }
//
// class Openorder {
//   Openorder({
//     this.id,
//     this.date,
//     this.pair,
//     this.price,
//     this.volume,
//     this.total,
//     this.trade,
//   });
//
//   int id;
//   String date;
//   String pair;
//   String price;
//   String volume;
//   String total;
//   int trade;
//
//   factory Openorder.fromJson(Map<String, dynamic> json) => Openorder(
//     id: json["id"] == null ? null : json["id"],
//     date: json["date"] == null ? null : json["date"],
//     pair: json["pair"] == null ? null : json["pair"],
//     price: json["price"] == null ? null : json["price"],
//     volume: json["volume"] == null ? null : json["volume"],
//     total: json["total"] == null ? null : json["total"],
//     trade: json["trade"] == null ? null : json["trade"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id == null ? null : id,
//     "date": date == null ? null : date,
//     "pair": pair == null ? null : pair,
//     "price": price == null ? null : price,
//     "volume": volume == null ? null : volume,
//     "total": total == null ? null : total,
//     "trade": trade == null ? null : trade,
//   };
// }


// To parse this JSON data, do
//
//     final openorderr = openorderrFromJson(jsonString);

// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

Openorderr openorderrFromJson(String str) => Openorderr.fromJson(json.decode(str));

String openorderrToJson(Openorderr data) => json.encode(data.toJson());

class Openorderr {
  Openorderr({
    this.result,
    this.success,
    this.message,
  });

  List<Openorder> result;
  bool success;
  String message;

  factory Openorderr.fromJson(Map<String, dynamic> json) => Openorderr(
    result: json["result"] == null ? null : List<Openorder>.from(json["result"].map((x) => Openorder.fromJson(x))),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "result": result == null ? null : List<dynamic>.from(result.map((x) => x.toJson())),
    "success": success,
    "message": message,
  };
}

class Openorder {
  Openorder({
    this.id,
    this.uid,
    this.createdAt,
    this.orderType,
    this.pair,
    this.type,
    this.price,
    this.originalPrice,
    this.volume,
    this.remaining,
    this.value,
    this.fees,
    this.status,
    this.pairString,
    this.coinone,
    this.cointwo,
    this.statusString,
    this.orderTypeString,
    this.tid,
  });

  int id;
  int uid;
  DateTime createdAt;
  int orderType;
  int pair;
  String type;
  double price;
  String originalPrice;
  String volume;
  String remaining;
  String value;
  String fees;
  int status;
  String pairString;
  String coinone;
  String cointwo;
  String statusString;
  String orderTypeString;
  String tid;

  factory Openorder.fromJson(Map<String, dynamic> json) => Openorder(
    id: json["id"],
    uid: json["uid"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    orderType: json["order_type"],
    pair: json["pair"],
    type: json["type"],
    price: json["price"] == null ? null : json["price"].toDouble(),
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
    tid: json["tid"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "uid": uid,
    "created_at": createdAt == null ? null : createdAt.toIso8601String(),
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
    "tid": tid,
  };
}
