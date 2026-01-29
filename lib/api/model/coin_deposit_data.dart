import 'dart:convert';

CoinDepositData coinDepositDataFromJson(String str) =>
    CoinDepositData.fromJson(json.decode(str));

String coinDepositDataToJson(CoinDepositData data) =>
    json.encode(data.toJson());

class CoinDepositData {
  bool? status;
  DepositResponse? response;
  String? message;

  CoinDepositData({
    this.status,
    this.response,
    this.message,
  });

  factory CoinDepositData.fromJson(Map<String, dynamic> json) =>
      CoinDepositData(
    status: json["status"],
        response: json["response"] == null
            ? null
            : DepositResponse.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "response": response?.toJson(),
    "message": message,
  };
}

class DepositResponse {
  String? address;
  String? qrcode;
  String? tag;
  String? minimumDeposit;
  String? depositFee;

  DepositResponse({
    this.address,
    this.qrcode,
    this.tag,
    this.minimumDeposit,
    this.depositFee,
  });

  factory DepositResponse.fromJson(Map<String, dynamic> json) =>
      DepositResponse(
    address: json["address"],
        qrcode: json["qrcode"] ?? json["qrCode"],
    tag: json["tag"],
    minimumDeposit: json["minimum_deposit"]?.toString() ?? json["minimumDeposit"]?.toString(),
    depositFee: json["deposit_fee"]?.toString() ?? json["depositFee"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "address": address,
        "qrcode": qrcode,
    "tag": tag,
  };
}
