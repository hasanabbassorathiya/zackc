// To parse this JSON data, do
//
//     final ieoLaunchpad = ieoLaunchpadFromJson(jsonString);

import 'dart:convert';

IeoLaunchpad ieoLaunchpadFromJson(String str) => IeoLaunchpad.fromJson(json.decode(str));

String ieoLaunchpadToJson(IeoLaunchpad data) => json.encode(data.toJson());

class IeoLaunchpad {
  bool? status;
  List<launchpadd>? response;
  String? message;

  IeoLaunchpad({
    this.status,
    this.response,
    this.message,
  });

  factory IeoLaunchpad.fromJson(Map<String, dynamic> json) => IeoLaunchpad(
    status: json["status"],
    response: json["response"] != null
        ? List<launchpadd>.from((json["response"] as List).map((x) => launchpadd.fromJson(x as Map<String, dynamic>)))
        : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response != null ? List<dynamic>.from(response!.map((x) => x.toJson())) : null,
    "message": message,
  };
}

class launchpadd {
  dynamic ieoId;
  dynamic title;
  dynamic description;
  dynamic overview;
  dynamic startDate;
  dynamic endDate;
  dynamic tokenSymbol;
  dynamic minPurchase;
  dynamic maxPurchase;
  dynamic currentPrice;
  dynamic priceCurrency;
  dynamic tokenLeft;
  dynamic tokenSold;
  dynamic statusTxt;
  dynamic totalSupply;

  launchpadd({
    this.ieoId,
    this.title,
    this.description,
    this.overview,
    this.startDate,
    this.endDate,
    this.tokenSymbol,
    this.minPurchase,
    this.maxPurchase,
    this.currentPrice,
    this.priceCurrency,
    this.tokenLeft,
    this.tokenSold,
    this.statusTxt,
    this.totalSupply,
  });

  factory launchpadd.fromJson(Map<String, dynamic> json) => launchpadd(
    ieoId: json["ieo_id"],
    title: json["title"],
    description: json["description"],
    overview: json["overview"],
    startDate: json["start_date"],
    endDate: json["end_date"],
    tokenSymbol: json["token_symbol"],
    minPurchase: json["min_purchase"],
    maxPurchase: json["max_purchase"],
    currentPrice: json["current_price"],
    priceCurrency: json["price_currency"],
    tokenLeft: json["token_left"],
    tokenSold: json["token_sold"],
    statusTxt: json["status_txt"],
    totalSupply: json["total_supply"],
  );

  Map<String, dynamic> toJson() => {
    "ieo_id": ieoId,
    "title": title,
    "description": description,
    "overview": overview,
    "start_date": startDate,
    "end_date": endDate,
    "token_symbol": tokenSymbol,
    "min_purchase": minPurchase,
    "max_purchase": maxPurchase,
    "current_price": currentPrice,
    "price_currency": priceCurrency,
    "token_left": tokenLeft,
    "token_sold": tokenSold,
    "status_txt": statusTxt,
    "total_supply": totalSupply,
  };
}
