// To parse this JSON data, do
//
//     final searchHistory = searchHistoryFromJson(jsonString);

import 'dart:convert';

SearchHistory searchHistoryFromJson(String str) => SearchHistory.fromJson(json.decode(str));

String searchHistoryToJson(SearchHistory data) => json.encode(data.toJson());

class SearchHistory {
  bool status;
  List<SearchResponseList> response;
  String message;

  SearchHistory({
    this.status,
    this.response,
    this.message,
  });

  factory SearchHistory.fromJson(Map<String, dynamic> json) => SearchHistory(
    status: json["status"],
    response: json["result"] == null ? null : List<SearchResponseList>.from(json["response"].map((x) => SearchResponseList.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": List<dynamic>.from(response.map((x) => x.toJson())),
    "message": message,
  };
}

class SearchResponseList {
  String createdAt;
  String pair;
  String side;
  String price;
  String volume;
  String fee;
  String total;

  SearchResponseList({
    this.createdAt,
    this.pair,
    this.side,
    this.price,
    this.volume,
    this.fee,
    this.total,
  });

  factory SearchResponseList.fromJson(Map<String, dynamic> json) => SearchResponseList(
    createdAt: json["created_at"],
    pair: json["pair"],
    side: json["side"],
    price: json["price"],
    volume: json["volume"],
    fee: json["fee"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "created_at": createdAt,
    "pair": pair,
    "side": side,
    "price": price,
    "volume": volume,
    "fee": fee,
    "total": total,
  };
}
