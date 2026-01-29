// ignore_for_file: file_names

import 'dart:convert';

DepositCoin depositCoinFromJson(String str) =>
    DepositCoin.fromJson(json.decode(str));

String depositCoinToJson(DepositCoin data) => json.encode(data.toJson());

class DepositCoin {
  bool? status;
  List<DepositCoinResponse>? response;
  String? message;

  DepositCoin({
    this.status,
    this.response,
    this.message,
  });

  factory DepositCoin.fromJson(Map<String, dynamic> json) => DepositCoin(
    status: json["status"],
        response: json["response"] == null
            ? []
            : List<DepositCoinResponse>.from(
                json["response"].map((x) => DepositCoinResponse.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "response": response == null
            ? []
            : List<dynamic>.from(response!.map((x) => x.toJson())),
    "message": message,
  };
}

class DepositCoinResponse {
  dynamic amount;
  String? address;
  String? txId;
  String? status;
  String? type;
  String? currency;
  String? createdAt;

  DepositCoinResponse({
    this.amount,
    this.address,
    this.txId,
    this.status,
    this.type,
    this.currency,
    this.createdAt,
  });

  factory DepositCoinResponse.fromJson(Map<String, dynamic> json) =>
      DepositCoinResponse(
        amount: json["amount"],
        address: json["address"],
        txId: json["txid"],
        status: json["status"],
        type: json["type"],
        currency: json["currency"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "address": address,
        "txid": txId,
        "status": status,
        "type": type,
        "currency": currency,
    "created_at": createdAt,
  };
}
