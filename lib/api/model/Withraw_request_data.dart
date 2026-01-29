// ignore_for_file: file_names

import 'dart:convert';

WithdrawRequestData withdrawRequestDataFromJson(String str) => WithdrawRequestData.fromJson(json.decode(str));

String withdrawRequestDataToJson(WithdrawRequestData data) => json.encode(data.toJson());

class WithdrawRequestData {
  WithdrawRequestResult result;
  bool success;
  String message;

  WithdrawRequestData({
    this.result,
    this.success,
    this.message,
  });

  factory WithdrawRequestData.fromJson(Map<String, dynamic> json) => WithdrawRequestData(
    result: json["result"]==null?WithdrawRequestResult():WithdrawRequestResult.fromJson(json["result"]),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "result": result.toJson(),
    "success": success,
    "message": message,
  };
}

class WithdrawRequestResult {
  String balance;
  String coin;
  String fromddress;
  String withdrawcommission;
  String commissionPercentage;
  String transactionFee;

  WithdrawRequestResult({
    this.balance,
    this.coin,
    this.fromddress,
    this.withdrawcommission,
    this.commissionPercentage,
    this.transactionFee,
  });

  factory WithdrawRequestResult.fromJson(Map<String, dynamic> json) => WithdrawRequestResult(
    balance: json["balance"],
    coin: json["coin"],
    fromddress: json["fromddress"],
    withdrawcommission: json["withdrawcommission"],
    commissionPercentage: json["commission_percentage"],
    transactionFee: json["transactionFee"],
  );

  Map<String, dynamic> toJson() => {
    "balance": balance,
    "coin": coin,
    "fromddress": fromddress,
    "withdrawcommission": withdrawcommission,
    "commission_percentage": commissionPercentage,
    "transactionFee": transactionFee,
  };
}
