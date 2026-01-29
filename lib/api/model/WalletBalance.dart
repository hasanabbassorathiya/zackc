// ignore_for_file: file_names

import 'dart:convert';

WalletBalData walletBalDataFromJson(String str) =>
    WalletBalData.fromJson(json.decode(str));

String walletBalDataToJson(WalletBalData data) => json.encode(data.toJson());

class WalletBalData {
  bool? status;
  List<WalletResponse>? response;
  String? message;
  dynamic totalBtcAmount;

  WalletBalData({
    this.status,
    this.response,
    this.message,
    this.totalBtcAmount,
  });

  factory WalletBalData.fromJson(Map<String, dynamic> json) => WalletBalData(
    status: json["status"],
        response: json["response"] == null
            ? []
            : List<WalletResponse>.from(
                json["response"].map((x) => WalletResponse.fromJson(x))),
    message: json["message"],
    totalBtcAmount: json["total_btc_amount"] ?? json["totalBtcAmount"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "response": response == null
            ? []
            : List<dynamic>.from(response!.map((x) => x.toJson())),
    "message": message,
  };
}

class WalletResponse {
  String? currency;
  String? name;
  dynamic balance; 
  dynamic escrow; 
  dynamic image;
  String? type;
  dynamic total;  // Alias for balance/total amount

  String? get token => currency;  // Alias for currency (backend sends 'token')

  WalletResponse({
    this.currency,
    this.name,
    this.balance,
    this.escrow,
    this.image,
    this.type,
    this.total,
  });

  factory WalletResponse.fromJson(Map<String, dynamic> json) => WalletResponse(
        currency: json["token"],
    name: json["name"],
    balance: json["balance"],
    escrow: json["escrow"],
        image: json["image"],
        type: json["type"],
        total: json["total"] ?? json["balance"],
  );

  Map<String, dynamic> toJson() => {
        "token": currency,
    "name": name,
    "balance": balance,
    "escrow": escrow,
        "image": image,
        "type": type,
  };
}
