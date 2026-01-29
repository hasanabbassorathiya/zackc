//
//
// import 'dart:convert';
//
// CountryList countryListFromJson(String str) => CountryList.fromJson(json.decode(str));
//
// String countryListToJson(CountryList data) => json.encode(data.toJson());
//
// class CountryList {
//   CountryList({
//     this.success,
//     this.result,
//   });
//
//   bool success;
//   List<CountryListResponse> result;
//
//   factory CountryList.fromJson(Map<String, dynamic> json) => CountryList(
//     success: json["success"] == null ? null : json["success"],
//     result: json["result"] == null ? null : List<CountryListResponse>.from(json["result"].map((x) => CountryListResponse.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success == null ? null : success,
//     "result": result == null ? null : List<dynamic>.from(result.map((x) => x.toJson())),
//   };
// }
//
// class CountryListResponse {
//   CountryListResponse({
//     this.id,
//     this.name,
//     this.code,
//     this.dialCode,
//     this.currencyName,
//     this.currencySymbol,
//     this.currencyCode,
//     this.currencyPrice,
//     this.fedx,
//     this.createdAt,
//     this.updatedAt,
//     this.coin,
//   });
//
//   int id;
//   String name;
//   String code;
//   String dialCode;
//   String currencyName;
//   String currencySymbol;
//   String currencyCode;
//   double currencyPrice;
//   int fedx;
//   dynamic createdAt;
//   DateTime updatedAt;
//   Map<String, double> coin;
//
//   factory CountryListResponse.fromJson(Map<String, dynamic> json) => CountryListResponse(
//     id: json["id"] == null ? null : json["id"],
//     name: json["name"] == null ? null : json["name"],
//     code: json["code"] == null ? null : json["code"],
//     dialCode: json["dial_code"] == null ? null : json["dial_code"],
//     currencyName: json["currency_name"] == null ? null : json["currency_name"],
//     currencySymbol: json["currency_symbol"] == null ? null : json["currency_symbol"],
//     currencyCode: json["currency_code"] == null ? null : json["currency_code"],
//     currencyPrice: json["currency_price"] == null ? null : json["currency_price"].toDouble(),
//     fedx: json["fedx"] == null ? null : json["fedx"],
//     createdAt: json["created_at"],
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     coin: json["coin"] == null ? null : Map.from(json["coin"]).map((k, v) => MapEntry<String, double>(k, v.toDouble())),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id == null ? null : id,
//     "name": name == null ? null : name,
//     "code": code == null ? null : code,
//     "dial_code": dialCode == null ? null : dialCode,
//     "currency_name": currencyName == null ? null : currencyName,
//     "currency_symbol": currencySymbol == null ? null : currencySymbol,
//     "currency_code": currencyCode == null ? null : currencyCode,
//     "currency_price": currencyPrice == null ? null : currencyPrice,
//     "fedx": fedx == null ? null : fedx,
//     "created_at": createdAt,
//     "updated_at": updatedAt == null ? null : updatedAt.toIso8601String(),
//     "coin": coin == null ? null : Map.from(coin).map((k, v) => MapEntry<String, dynamic>(k, v)),
//   };
// }


// To parse this JSON data, do
//
//     final countryList = countryListFromJson(jsonString);

import 'dart:convert';

CountryList countryListFromJson(String str) => CountryList.fromJson(json.decode(str));

String countryListToJson(CountryList data) => json.encode(data.toJson());

class CountryList {
  bool? status;
  List<CountryListResponse>? response;
  String? message;

  CountryList({
    this.status,
    this.response,
    this.message,
  });

  factory CountryList.fromJson(Map<String, dynamic> json) => CountryList(
    status: json["status"],
    response: json["response"] == null ? null : List<CountryListResponse>.from(json["response"].map((x) => CountryListResponse.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response == null ? null : List<dynamic>.from(response!.map((x) => x.toJson())),
    "message": message,
  };
}

class CountryListResponse {
  int? id;
  String? name;
  String? code;
  String? dialCode;

  CountryListResponse({
    this.id,
    this.name,
    this.code,
    this.dialCode,
  });

  factory CountryListResponse.fromJson(Map<String, dynamic> json) => CountryListResponse(
    id: json["id"],
    name: json["name"],
    code: json["code"],
    dialCode: json["dial_code"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "code": code,
    "dial_code": dialCode,
  };
}
