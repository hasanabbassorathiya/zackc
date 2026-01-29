// class WalletData {
//   WalletData({
//     this.status,
//     this.response,
//     this.overallBalance,
//     this.message,
//   });
//
//   bool status;
//   List<WalletResponse> response;
//   String overallBalance;
//   String message;
//
//   factory WalletData.fromJson(Map<String, dynamic> json) => WalletData(
//     status: json["status"],
//     response: List<WalletResponse>.from(json["response"].map((x) => WalletResponse.fromJson(x))),
//     overallBalance: json["overall_balance"],
//     message: json["message"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "response": List<dynamic>.from(response.map((x) => x.toJson())),
//     "overall_balance": overallBalance,
//     "message": message,
//   };
// }
//
// class WalletResponse {
//   WalletResponse({
//     this.tokenId,
//     this.name,
//     this.fullName,
//     this.total,
//     this.escrow,
//     this.referral,
//     this.currencyBalance,
//     this.depositStatus,
//     this.withdrawStatus,
//     this.image,
//   });
//
//   int tokenId;
//   String name;
//   String fullName;
//   String total;
//   String escrow;
//   String referral;
//   String currencyBalance;
//   int depositStatus;
//   int withdrawStatus;
//   String image;
//
//   factory WalletResponse.fromJson(Map<String, dynamic> json) => WalletResponse(
//     tokenId: json["token_id"],
//     name: json["name"],
//     fullName: json["full_name"],
//     total: json["total"],
//     escrow: json["escrow"],
//     referral: json["referral"],
//     currencyBalance: json["currency_balance"],
//     depositStatus: json["deposit_status"],
//     withdrawStatus: json["withdraw_status"],
//     image: json["image"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "token_id": tokenId,
//     "name": name,
//     "full_name": fullName,
//     "total": total,
//     "escrow": escrow,
//     "referral": referral,
//     "currency_balance": currencyBalance,
//     "deposit_status": depositStatus,
//     "withdraw_status": withdrawStatus,
//     "image": image,
//   };
// }

// To parse this JSON data, do
//
//     final walletData = walletDataFromJson(jsonString);

// To parse this JSON data, do
//
//     final walletData = walletDataFromJson(jsonString);

// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

class WalletData {
  WalletData({
    this.success,
    this.response,
    this.message,
  });

  bool success;
  WalletResponse response;
  String message;

  factory WalletData.fromRawJson(String str) => WalletData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WalletData.fromJson(Map<String, dynamic> json) => WalletData(
    success: json["success"],
    response: json["response"] == null ? null : WalletResponse.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "response": response == null ? null : response.toJson(),
    "message": message,
  };
}

class WalletResponse {

  WalletResponse({
    this.tokendetails,
  });

  List<Tokendetails> tokendetails;

  factory WalletResponse.fromRawJson(String str) => WalletResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WalletResponse.fromJson(Map<String, dynamic> json) => WalletResponse(
    tokendetails: json["tokendetails"] == null ? null : List<Tokendetails>.from(json["tokendetails"].map((x) => Tokendetails.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "tokendetails": tokendetails == null ? null : List<dynamic>.from(tokendetails.map((x) => x.toJson())),
  };

}

class Tokendetails {
  Tokendetails({
    this.image,
    this.balance,
    this.locked,
    this.referral,
    this.total,
    this.transfer,
    this.withdraw,
  });

  String image;
  dynamic balance;
  dynamic locked;
  dynamic referral;
  dynamic total;
  dynamic transfer;
  dynamic withdraw;

  factory Tokendetails.fromRawJson(String str) => Tokendetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Tokendetails.fromJson(Map<String, dynamic> json) => Tokendetails(
    image: json["image"],
    balance: json["balance"],
    locked: json["locked"],
    referral: json["referral"],
    total: json["total"],
    transfer: json["transfer"],
    withdraw: json["withdraw"],
  );

  Map<String, dynamic> toJson() => {
    "image": image,
    "balance": balance,
    "locked": locked,
    "referral": referral,
    "total": total,
    "transfer": transfer,
    "withdraw": withdraw,
  };
}
