// class Depositdata {
//   Depositdata({
//     this.status,
//     this.response,
//     this.message,
//   });
//
//   bool status;
//   DepositResponse response;
//   String message;
//
//   factory Depositdata.fromJson(Map<String, dynamic> json) => Depositdata(
//     status: json["status"],
//     response: DepositResponse.fromJson(json["response"]),
//     message: json["message"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "response": response.toJson(),
//     "message": message,
//   };
// }
//
// class DepositResponse {
//   DepositResponse({
//     this.address,
//     this.qrCode,
//     this.minimumDeposit,
//     this.depositFee,
//     this.user_balance,
//   });
//
//   String address;
//   String qrCode;
//   String minimumDeposit;
//   String depositFee;
//   String user_balance;
//
//   factory DepositResponse.fromJson(Map<String, dynamic> json) => DepositResponse(
//     address: json["address"],
//     qrCode: json["qr_code"],
//     minimumDeposit: json["minimum_deposit"],
//     depositFee: json["deposit_fee"],
//     user_balance: json["user_balance"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "address": address,
//     "qr_code": qrCode,
//     "minimum_deposit": minimumDeposit,
//     "deposit_fee": depositFee,
//     "user_balance": user_balance,
//   };
// }

// To parse this JSON data, do
//
//     final depositdata = depositdataFromJson(jsonString);

// To parse this JSON data, do
//
//     final depositdata = depositdataFromJson(jsonString);

// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

class Depositdata {
  Depositdata({
    this.success,
    this.result,
    this.message,
  });

  bool success;
  DepositResponse result;
  String message;

  factory Depositdata.fromRawJson(String str) => Depositdata.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Depositdata.fromJson(Map<String, dynamic> json) => Depositdata(
    success: json["success"],
    result: json["result"] == null ? null : DepositResponse.fromJson(json["result"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "result": result == null ? null : result.toJson(),
    "message": message,
  };
}

class DepositResponse {
  DepositResponse({
    this.address,
    this.currency,
    this.qrCode,
    this.minimumDeposit,
    this.depositFee,
    this.maximumDeposit,
  });

  String address;
  String currency;
  String qrCode;
  int minimumDeposit;
  int depositFee;
  int maximumDeposit;

  factory DepositResponse.fromRawJson(String str) => DepositResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DepositResponse.fromJson(Map<String, dynamic> json) => DepositResponse(
    address: json["address"],
    currency: json["currency"],
    qrCode: json["qr_code"],
    minimumDeposit: json["minimum_deposit"],
    depositFee: json["deposit_fee"],
    maximumDeposit: json["maximum_deposit"],
  );

  Map<String, dynamic> toJson() => {
    "address": address,
    "currency": currency,
    "qr_code": qrCode,
    "minimum_deposit": minimumDeposit,
    "deposit_fee": depositFee,
    "maximum_deposit": maximumDeposit,
  };
}
