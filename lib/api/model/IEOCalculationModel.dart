// To parse this JSON data, do
//
//     final ieOcal = ieOcalFromJson(jsonString);

import 'dart:convert';

IeOcal ieOcalFromJson(String str) => IeOcal.fromJson(json.decode(str));

String ieOcalToJson(IeOcal data) => json.encode(data.toJson());

class IeOcal {
  bool status;
  Response response;
  String message;

  IeOcal({
    this.status,
    this.response,
    this.message,
  });

  factory IeOcal.fromJson(Map<String, dynamic> json) => IeOcal(
    status: json["status"],
    response:json["status"]== false ? null : Response.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response.toJson(),
    "message": message,
  };
}

class Response {
  String token;
  String debitCoin;
  String investCryptoAmount;

  Response({
    this.token,
    this.debitCoin,
    this.investCryptoAmount,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    token: json["token"],
    debitCoin: json["debit_coin"],
    investCryptoAmount: json["invest_crypto_amount"],
  );

  Map<String, dynamic> toJson() => {
    "token": token,
    "debit_coin": debitCoin,
    "invest_crypto_amount": investCryptoAmount,
  };
}
