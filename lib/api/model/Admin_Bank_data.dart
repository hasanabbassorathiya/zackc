// ignore_for_file: file_names

import 'dart:convert';

AdminData adminDataFromJson(String str) => AdminData.fromJson(json.decode(str));

String adminDataToJson(AdminData data) => json.encode(data.toJson());

class AdminData {
  bool? status;
  AdminResponse? response;
  String? message;

  AdminData({
    this.status,
    this.response,
    this.message,
  });

  factory AdminData.fromJson(Map<String, dynamic> json) => AdminData(
        status: json["status"],
        response: json["response"] == null
            ? null
            : AdminResponse.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
        "status": status,
        "response": response?.toJson(),
    "message": message,
  };
}

class AdminResponse {
  String? adminBankId;
  String? bankName;
  String? accountNumber;
  String? accountName;
  String? bankAddress;
  String? swiftCode;
  String? bankCode;

  AdminResponse({
    this.adminBankId,
    this.bankName,
    this.accountNumber,
    this.accountName,
    this.bankAddress,
    this.swiftCode,
    this.bankCode,
  });

  factory AdminResponse.fromJson(Map<String, dynamic> json) => AdminResponse(
        adminBankId: json["admin_bank_id"]?.toString(),
        bankName: json["bank_name"],
        accountNumber: json["account_number"],
    accountName: json["account_name"],
        bankAddress: json["bank_address"],
    swiftCode: json["swift_code"],
        bankCode: json["bank_code"],
  );

  Map<String, dynamic> toJson() => {
        "admin_bank_id": adminBankId,
        "bank_name": bankName,
        "account_number": accountNumber,
    "account_name": accountName,
        "bank_address": bankAddress,
    "swift_code": swiftCode,
        "bank_code": bankCode,
  };
}
