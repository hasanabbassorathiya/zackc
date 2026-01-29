// ignore_for_file: file_names

import 'dart:convert';

BankList bankListFromJson(String str) => BankList.fromJson(json.decode(str));

String bankListToJson(BankList data) => json.encode(data.toJson());

class BankList {
  bool? status;
  List<BankResponse>? response;
  String? message;

  BankList({
    this.status,
    this.response,
    this.message,
  });

  factory BankList.fromJson(Map<String, dynamic> json) => BankList(
    status: json["status"],
        response: json["response"] == null
            ? []
            : json["response"] is List
                ? List<BankResponse>.from(
                    json["response"].map((x) => BankResponse.fromJson(x as Map<String, dynamic>)))
                : [BankResponse.fromJson(json["response"] as Map<String, dynamic>)],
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

class BankResponse {
  dynamic id;
  String? bankName;
  String? accountNumber;
  String? accountName;
  String? bankAddress;
  String? country;
  String? swiftCode;

  BankResponse({
    this.id,
    this.bankName,
    this.accountNumber,
    this.accountName,
    this.bankAddress,
    this.country,
    this.swiftCode,
  });

  factory BankResponse.fromJson(Map<String, dynamic> json) => BankResponse(
        id: json["id"],
        bankName: json["bank_name"] ?? json["bankName"],
        accountNumber: json["account_number"] ?? json["accountNum"],
    accountName: json["account_name"] ?? json["accountName"],
        bankAddress: json["bank_address"] ?? json["bankaddress"],
        country: json["country"],
        swiftCode: json["swift_code"],
  );

  Map<String, dynamic> toJson() => {
        "id": id,
        "bank_name": bankName,
        "account_number": accountNumber,
    "account_name": accountName,
        "bank_address": bankAddress,
        "country": country,
        "swift_code": swiftCode,
  };
}
