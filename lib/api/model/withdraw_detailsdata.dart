// ignore_for_file: file_names

import 'dart:convert';

WithdrawDetailsData withdrawDetailsDataFromJson(String str) =>
    WithdrawDetailsData.fromJson(json.decode(str));

String withdrawDetailsDataToJson(WithdrawDetailsData data) =>
    json.encode(data.toJson());

class WithdrawDetailsData {
  bool? status;
  WithdrawResponse? response;
  String? message;

  WithdrawDetailsData({
    this.status,
    this.response,
    this.message,
  });

  factory WithdrawDetailsData.fromJson(Map<String, dynamic> json) =>
      WithdrawDetailsData(
    status: json["status"],
        response: json["response"] == null
            ? null
            : WithdrawResponse.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "response": response?.toJson(),
    "message": message,
  };
}

class WithdrawResponse {
  dynamic withdrawCommission;
  dynamic minWithdraw;
  dynamic maxWithdraw;
  dynamic balance;
  dynamic spotWallet;
  dynamic fee;
  dynamic minimumTransfer;

  WithdrawResponse({
    this.withdrawCommission,
    this.minWithdraw,
    this.maxWithdraw,
    this.balance,
    this.spotWallet,
    this.fee,
    this.minimumTransfer,
  });

  factory WithdrawResponse.fromJson(Map<String, dynamic> json) =>
      WithdrawResponse(
        withdrawCommission: json["withdraw_commission"],
        minWithdraw: json["min_withdraw"],
        maxWithdraw: json["max_withdraw"],
        balance: json["balance"],
        spotWallet: json["spot_wallet"] ?? json["balance"],
        fee: json["fee"] ?? json["withdraw_commission"],
        minimumTransfer: json["minimum_transfer"],
  );

  Map<String, dynamic> toJson() => {
        "withdraw_commission": withdrawCommission,
        "min_withdraw": minWithdraw,
        "max_withdraw": maxWithdraw,
        "balance": balance,
  };
}
