// ignore_for_file: file_names

import 'dart:convert';

FiatDepositHistory fiatDepositHistoryFromJson(String str) =>
    FiatDepositHistory.fromJson(json.decode(str));

String fiatDepositHistoryToJson(FiatDepositHistory data) =>
    json.encode(data.toJson());

class FiatDepositHistory {
  bool? status;
  List<FiatDepositResponse>? response;
  String? message;

  FiatDepositHistory({
    this.status,
    this.response,
    this.message,
  });

  factory FiatDepositHistory.fromJson(Map<String, dynamic> json) =>
      FiatDepositHistory(
    status: json["status"],
        response: json["response"] == null
            ? []
            : List<FiatDepositResponse>.from(
                json["response"].map((x) => FiatDepositResponse.fromJson(x))),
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

class FiatDepositResponse {
  dynamic amount;
  String? proof; // Assuming proof is a URL or path string
  String? status;
  String? type;
  String? currency;
  String? createdAt;

  FiatDepositResponse({
    this.amount,
    this.proof,
    this.status,
    this.type,
    this.currency,
    this.createdAt,
  });

  factory FiatDepositResponse.fromJson(Map<String, dynamic> json) =>
      FiatDepositResponse(
        amount: json["amount"],
        proof: json["proof"],
        status: json["status"],
        type: json["type"],
        currency: json["currency"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "proof": proof,
        "status": status,
        "type": type,
        "currency": currency,
    "created_at": createdAt,
  };
}
