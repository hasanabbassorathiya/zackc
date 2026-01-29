// To parse this JSON data, do
//
//     final ieoLaunchpadTwo = ieoLaunchpadTwoFromJson(jsonString);

import 'dart:convert';

IeoLaunchpadTwo ieoLaunchpadTwoFromJson(String str) => IeoLaunchpadTwo.fromJson(json.decode(str));

String ieoLaunchpadTwoToJson(IeoLaunchpadTwo data) => json.encode(data.toJson());

class IeoLaunchpadTwo {
  bool? status;
  Response? response;
  String? message;

  IeoLaunchpadTwo({
    this.status,
    this.response,
    this.message,
  });

  factory IeoLaunchpadTwo.fromJson(Map<String, dynamic> json) => IeoLaunchpadTwo(
    status: json["status"] == true,
    response: json["response"] != null ? Response.fromJson(json["response"] as Map<String, dynamic>) : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class Response {
  IeoDetails? ieoDetails;
  List<TokenCurrency>? currency;
  List<dynamic>? ieoHistory;

  Response({
    this.ieoDetails,
    this.currency,
    this.ieoHistory,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    ieoDetails: json["ieo_details"] != null ? IeoDetails.fromJson(json["ieo_details"] as Map<String, dynamic>) : null,
    currency: json["currency"] != null ? List<TokenCurrency>.from((json["currency"] as List).map((x) => TokenCurrency.fromJson(x as Map<String, dynamic>))) : null,
    ieoHistory: json["ieo_history"] != null ? List<dynamic>.from(json["ieo_history"] as List) : null,
  );

  Map<String, dynamic> toJson() => {
    "ieo_details": ieoDetails?.toJson(),
    "currency": currency != null ? List<dynamic>.from(currency!.map((x) => x.toJson())) : null,
    "ieo_history": ieoHistory ?? [],
  };
}

class TokenCurrency {
  String? coin;

  TokenCurrency({
    this.coin,
  });

  factory TokenCurrency.fromJson(Map<String, dynamic> json) => TokenCurrency(
    coin: json["coin"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "coin": coin,
  };
}

class IeoDetails {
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

  IeoDetails({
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

  factory IeoDetails.fromJson(Map<String, dynamic> json) => IeoDetails(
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
