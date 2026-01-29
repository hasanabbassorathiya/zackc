//
//
// import 'dart:convert';
//
// Convertmodel convertmodelFromJson(String str) => Convertmodel.fromJson(json.decode(str));
//
// String convertmodelToJson(Convertmodel data) => json.encode(data.toJson());
//
// class Convertmodel {
//   Convertmodel({
//     this.result,
//     this.success,
//     this.message,
//   });
//
//   Result result;
//   bool success;
//   String message;
//
//   factory Convertmodel.fromJson(Map<String, dynamic> json) => Convertmodel(
//     result: json["success"] == true
//         ? json["result"] == null ? null : Result.fromJson(json["result"]) : null,
//     success: json["success"] == null ? null : json["success"],
//     message: json["message"] == null ? null : json["message"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "result": result == null ? null : result.toJson(),
//     "success": success == null ? null : success,
//     "message": message == null ? null : message,
//   };
// }
//
// class Result {
//   Result({
//     this.fromcurrency,
//     this.coin,
//   });
//
//   List<Fromcurrency> fromcurrency;
//   String coin;
//
//   factory Result.fromJson(Map<String, dynamic> json) => Result(
//     fromcurrency: json["fromcurrency"] == null ? null : List<Fromcurrency>.from(json["fromcurrency"].map((x) => Fromcurrency.fromJson(x))),
//     coin: json["coin"] == null ? null : json["coin"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "fromcurrency": fromcurrency == null ? null : List<dynamic>.from(fromcurrency.map((x) => x.toJson())),
//     "coin": coin == null ? null : coin,
//   };
// }
//
// class Fromcurrency {
//   Fromcurrency({
//     this.fromcurr,
//   });
//
//   String fromcurr;
//
//   factory Fromcurrency.fromJson(Map<String, dynamic> json) => Fromcurrency(
//     fromcurr: json["fromcurr"] == null ? null : json["fromcurr"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "fromcurr": fromcurr == null ? null : fromcurr,
//   };
// }



// To parse this JSON data, do
//
//     final convertmodel = convertmodelFromJson(jsonString);

import 'dart:convert';

Convertmodel convertmodelFromJson(String str) => Convertmodel.fromJson(json.decode(str));

String convertmodelToJson(Convertmodel data) => json.encode(data.toJson());

class Convertmodel {
  bool? status;
  Response? response;
  String? message;

  Convertmodel({
    this.status = null,
    this.response = null,
    this.message = null,
  });

  factory Convertmodel.fromJson(Map<String, dynamic> json) => Convertmodel(
    status: json["status"],
    response: json["response"] != null ? Response.fromJson(json["response"] as Map<String, dynamic>) : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class Response {
  dynamic cointwo;
  dynamic coinone;
  dynamic cointwoDecimal;
  dynamic coinoneDecimal;
  List<GetAllPair>? getAllPair;
  dynamic minCoinoneconvert;
  dynamic maxCoinoneconvert;
  dynamic minCointwoconvert;
  dynamic maxCointwoconvert;
  GetCoinone? getCoinone;
  dynamic networkType;
  dynamic cnetworkType;
  dynamic livePrice;

  Response({
    this.cointwo = null,
    this.coinone = null,
    this.cointwoDecimal = null,
    this.coinoneDecimal = null,
    this.getAllPair = null,
    this.minCoinoneconvert = null,
    this.maxCoinoneconvert = null,
    this.minCointwoconvert = null,
    this.maxCointwoconvert = null,
    this.getCoinone = null,
    this.networkType = null,
    this.cnetworkType = null,
    this.livePrice = null,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    cointwo: json["cointwo"],
    coinone: json["coinone"],
    cointwoDecimal: json["cointwo_decimal"],
    coinoneDecimal: json["coinone_decimal"],
    getAllPair: json["get_all_pair"] != null ? List<GetAllPair>.from((json["get_all_pair"] as List).map((x) => GetAllPair.fromJson(x as Map<String, dynamic>))) : null,
    minCoinoneconvert: json["min_coinoneconvert"],
    maxCoinoneconvert: json["max_coinoneconvert"],
    minCointwoconvert: json["min_cointwoconvert"],
    maxCointwoconvert: json["max_cointwoconvert"],
    getCoinone: json["get_coinone"] != null ? GetCoinone.fromJson(json["get_coinone"] as Map<String, dynamic>) : null,
    networkType: json["network_type"],
    cnetworkType: json["cnetwork_type"],
    livePrice: json["live_price"],
  );

  Map<String, dynamic> toJson() => {
    "cointwo": cointwo,
    "coinone": coinone,
    "cointwo_decimal": cointwoDecimal,
    "coinone_decimal": coinoneDecimal,
    "get_all_pair": getAllPair != null ? List<dynamic>.from(getAllPair!.map((x) => x.toJson())) : null,
    "min_coinoneconvert": minCoinoneconvert,
    "max_coinoneconvert": maxCoinoneconvert,
    "min_cointwoconvert": minCointwoconvert,
    "max_cointwoconvert": maxCointwoconvert,
    "get_coinone": getCoinone?.toJson(),
    "network_type": networkType,
    "cnetwork_type": cnetworkType,
    "live_price": livePrice,
  };
}

class GetAllPair {
  dynamic token;
  dynamic name;
  dynamic networkType;
  dynamic convertToken;
  dynamic convertActive;
  String? image;

  GetAllPair({
    this.token = null,
    this.name = null,
    this.networkType = null,
    this.convertToken = null,
    this.convertActive = null,
    this.image = null,
  });

  factory GetAllPair.fromJson(Map<String, dynamic> json) => GetAllPair(
    token: json["token"],
    name: json["name"],
    networkType: json["network_type"],
    convertToken: json["convert_token"],
    convertActive: json["convert_active"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "token": token,
    "name": name,
    "network_type": networkType,
    "convert_token": convertToken,
    "convert_active": convertActive,
    "image": image,
  };
}

class GetCoinone {
  dynamic id;
  dynamic token;
  dynamic name;
  dynamic convertToken;
  dynamic networkType;
  dynamic logoUrl;
  dynamic usdValue;
  dynamic decimalPoint;
  dynamic minConvert;
  dynamic maxConvert;

  GetCoinone({
    this.id = null,
    this.token = null,
    this.name = null,
    this.convertToken = null,
    this.networkType = null,
    this.logoUrl = null,
    this.usdValue = null,
    this.decimalPoint = null,
    this.minConvert = null,
    this.maxConvert = null,
  });

  factory GetCoinone.fromJson(Map<String, dynamic> json) => GetCoinone(
    id: json["id"],
    token: json["token"],
    name: json["name"],
    convertToken: json["convert_token"],
    networkType: json["network_type"],
    logoUrl: json["logo_url"],
    usdValue: json["usd_value"].toDouble(),
    decimalPoint: json["decimal_point"],
    minConvert: json["min_convert"],
    maxConvert: json["max_convert"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "token": token,
    "name": name,
    "convert_token": convertToken,
    "network_type": networkType,
    "logo_url": logoUrl,
    "usd_value": usdValue,
    "decimal_point": decimalPoint,
    "min_convert": minConvert,
    "max_convert": maxConvert,
  };
}
