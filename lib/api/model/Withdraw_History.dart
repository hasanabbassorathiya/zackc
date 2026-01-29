// ignore_for_file: file_names

import 'dart:convert';

WithdrawHistory withdrawHistoryFromJson(String str) =>
    WithdrawHistory.fromJson(json.decode(str));

String withdrawHistoryToJson(WithdrawHistory data) =>
    json.encode(data.toJson());

class WithdrawHistory {
  bool? status;
  List<WithdrawHistoryResponse>? response;
  String? message;

    WithdrawHistory({
        this.status,
        this.response,
        this.message,
    });

  factory WithdrawHistory.fromJson(Map<String, dynamic> json) =>
      WithdrawHistory(
        status: json["status"],
        response: json["response"] == null
            ? []
            : List<WithdrawHistoryResponse>.from(json["response"]
                .map((x) => WithdrawHistoryResponse.fromJson(x))),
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

class WithdrawHistoryResponse {
  dynamic amount;
  String? address;
  String? txId;
  dynamic fee;
  String? status;
  String? currency;
  String? createdAt;

  WithdrawHistoryResponse({
    this.amount,
    this.address,
    this.txId,
    this.fee,
    this.status,
    this.currency,
        this.createdAt,
    });

  factory WithdrawHistoryResponse.fromJson(Map<String, dynamic> json) =>
      WithdrawHistoryResponse(
        amount: json["amount"],
        address: json["address"],
        txId: json["tx_id"],
        fee: json["fee"],
        status: json["status"],
        currency: json["currency"],
        createdAt: json["created_at"],
    );

    Map<String, dynamic> toJson() => {
        "amount": amount,
        "address": address,
        "tx_id": txId,
        "fee": fee,
        "status": status,
        "currency": currency,
        "created_at": createdAt,
    };
}
