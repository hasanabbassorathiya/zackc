
// To parse this JSON data, do
//
//     final icoCheckModel = icoCheckModelFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

IcoCheckModel icoCheckModelFromJson(String str) => IcoCheckModel.fromJson(json.decode(str));

String icoCheckModelToJson(IcoCheckModel data) => json.encode(data.toJson());

class IcoCheckModel {
  bool? status;
  IcocheckResult? response;
  String? message;

  IcoCheckModel({
    this.status,
    this.response,
    this.message,
  });

  factory IcoCheckModel.fromJson(Map<String, dynamic> json) => IcoCheckModel(
    status: json["status"],
    response: json["status"] == true && json["response"] != null
        ? IcocheckResult.fromJson(json["response"] as Map<String, dynamic>)
        : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class IcocheckResult {
  String? purchaseToken;
  String? debitValue;
  String? debitCoin;
  String? usdPriceValue;
  bool? paymentId;
  String? acceptedPayment;
  String? buyToken;

  IcocheckResult({
    this.purchaseToken,
    this.debitValue,
    this.debitCoin,
    this.usdPriceValue,
    this.paymentId,
    this.acceptedPayment,
    this.buyToken,
  });

  factory IcocheckResult.fromJson(Map<String, dynamic> json) => IcocheckResult(
    purchaseToken: json["purchase_token"],
    debitValue: json["debit_value"],
    debitCoin: json["debit_coin"],
    usdPriceValue: json["usd_price_value"],
    paymentId: json["payment_id"],
    acceptedPayment: json["accepted_payment"],
    buyToken: json["buy_token"],
  );

  Map<String, dynamic> toJson() => {
    "purchase_token": purchaseToken,
    "debit_value": debitValue,
    "debit_coin": debitCoin,
    "usd_price_value": usdPriceValue,
    "payment_id": paymentId,
    "accepted_payment": acceptedPayment,
    "buy_token": buyToken,
  };
}
