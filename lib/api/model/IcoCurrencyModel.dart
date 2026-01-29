// ignore_for_file: file_names

import 'dart:convert';

IcoCurrencyModel icoCurrencyModelFromJson(String str) =>
    IcoCurrencyModel.fromJson(json.decode(str));

String icoCurrencyModelToJson(IcoCurrencyModel data) =>
    json.encode(data.toJson());

class IcoCurrencyModel {
  bool? status;
  List<IcoCurrencyResponse>? response;
  String? message;

  IcoCurrencyModel({
    this.status,
    this.response,
    this.message,
  });

  factory IcoCurrencyModel.fromJson(Map<String, dynamic> json) =>
      IcoCurrencyModel(
    status: json["status"],
        response: json["response"] == null
            ? []
            : List<IcoCurrencyResponse>.from(
                json["response"].map((x) => IcoCurrencyResponse.fromJson(x))),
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

class IcoCurrencyResponse {
  dynamic id;
  String? source;
  String? symbol;
  dynamic image;

  IcoCurrencyResponse({
    this.id,
    this.source,
    this.symbol,
    this.image,
  });

  factory IcoCurrencyResponse.fromJson(Map<String, dynamic> json) =>
      IcoCurrencyResponse(
        id: json["id"],
        source: json["source"],
        symbol: json["symbol"],
        image: json["image"],
  );

  Map<String, dynamic> toJson() => {
        "id": id,
        "source": source,
        "symbol": symbol,
        "image": image,
  };
}
