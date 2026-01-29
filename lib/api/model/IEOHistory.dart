// To parse this JSON data, do
//
//     final ieoHistory = ieoHistoryFromJson(jsonString);

import 'dart:convert';

IeoHistory ieoHistoryFromJson(String str) => IeoHistory.fromJson(json.decode(str));

String ieoHistoryToJson(IeoHistory data) => json.encode(data.toJson());

class IeoHistory {
  bool? status;
  Response? response;
  String? message;

  IeoHistory({
    this.status,
    this.response,
    this.message,
  });

  factory IeoHistory.fromJson(Map<String, dynamic> json) => IeoHistory(
    status: json["status"],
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
  List<IeoCurrency>? ieoCurrency;
  List<IeoPurchasedHistory>? ieoPurchasedHistory;

  Response({
    this.ieoCurrency,
    this.ieoPurchasedHistory,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    ieoCurrency: json["ieo_currency"] != null
        ? List<IeoCurrency>.from((json["ieo_currency"] as List).map((x) => IeoCurrency.fromJson(x as Map<String, dynamic>)))
        : null,
    ieoPurchasedHistory: json["ieo_purchased_history"] != null
        ? List<IeoPurchasedHistory>.from((json["ieo_purchased_history"] as List).map((x) => IeoPurchasedHistory.fromJson(x as Map<String, dynamic>)))
        : null,
  );

  Map<String, dynamic> toJson() => {
    "ieo_currency": ieoCurrency != null ? List<dynamic>.from(ieoCurrency!.map((x) => x.toJson())) : null,
    "ieo_purchased_history": ieoPurchasedHistory != null ? List<dynamic>.from(ieoPurchasedHistory!.map((x) => x.toJson())) : null,
  };
}

class IeoCurrency {
  String? coin;

  IeoCurrency({
    this.coin,
  });

  factory IeoCurrency.fromJson(Map<String, dynamic> json) => IeoCurrency(
    coin: json["coin"],
  );

  Map<String, dynamic> toJson() => {
    "coin": coin,
  };
}

class IeoPurchasedHistory {
  String? dateTime;
  String? creditCoin;
  String? debitCoin;
  String? tokenPrice;
  String? credit;
  String? debitAmount;
  String? status;

  IeoPurchasedHistory({
    this.dateTime,
    this.creditCoin,
    this.debitCoin,
    this.tokenPrice,
    this.credit,
    this.debitAmount,
    this.status,
  });

  factory IeoPurchasedHistory.fromJson(Map<String, dynamic> json) => IeoPurchasedHistory(
    dateTime: json["date_time"],
    creditCoin: json["credit_coin"],
    debitCoin: json["debit_coin"],
    tokenPrice: json["token_price"],
    credit: json["credit"],
    debitAmount: json["debit_amount"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "date_time": dateTime,
    "credit_coin": creditCoin,
    "debit_coin": debitCoin,
    "token_price": tokenPrice,
    "credit": credit,
    "debit_amount": debitAmount,
    "status": status,
  };
}
