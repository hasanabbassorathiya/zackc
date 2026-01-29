// To parse this JSON data, do
//
//     final convertHistoryModel = convertHistoryModelFromJson(jsonString);

import 'dart:convert';

ConvertHistoryModel convertHistoryModelFromJson(String str) => ConvertHistoryModel.fromJson(json.decode(str));

String convertHistoryModelToJson(ConvertHistoryModel data) => json.encode(data.toJson());

class ConvertHistoryModel {
  bool? status;
  Response? response;
  String? message;

  ConvertHistoryModel({
    this.status,
    this.response,
    this.message,
  });

  factory ConvertHistoryModel.fromJson(Map<String, dynamic> json) => ConvertHistoryModel(
    status: json["status"],
    response: json["response"] == null ? null : Response.fromJson(json["response"] as Map<String, dynamic>),
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class Response {
  List<ConversionHistoryResult> transaction;
  List<GetAllPair> getAllPair;
  String? currency;

  Response({
    this.transaction = const [],
    this.getAllPair = const [],
    this.currency,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    transaction: json["transaction"] == null
        ? []
        : List<ConversionHistoryResult>.from(json["transaction"].map((x) => ConversionHistoryResult.fromJson(x as Map<String, dynamic>))),
    getAllPair: json["get_all_pair"] == null
        ? []
        : List<GetAllPair>.from(json["get_all_pair"].map((x) => GetAllPair.fromJson(x as Map<String, dynamic>))),
    currency: json["currency"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "transaction": List<dynamic>.from(transaction.map((x) => x.toJson())),
    "get_all_pair": List<dynamic>.from(getAllPair.map((x) => x.toJson())),
    "currency": currency,
  };
}

class GetAllPair {
  String? token;
  String? name;
  String? networkType;

  GetAllPair({
    this.token,
    this.name,
    this.networkType,
  });

  factory GetAllPair.fromJson(Map<String, dynamic> json) => GetAllPair(
    token: json["token"],
    name: json["name"],
    networkType: json["network_type"],
  );

  Map<String, dynamic> toJson() => {
    "token": token,
    "name": name,
    "network_type": networkType,
  };
}

class ConversionHistoryResult {
  int? id;
  int? uid;
  int? type;
  int? limitType;
  String? coinone;
  String? cointwo;
  double? livePrice;
  double? inversePrice;
  double? conversionPrice;
  double? soldCrypto;
  dynamic expiryDay;
  dynamic expiryDate;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  ConversionHistoryResult({
    this.id,
    this.uid,
    this.type,
    this.limitType,
    this.coinone,
    this.cointwo,
    this.livePrice,
    this.inversePrice,
    this.conversionPrice,
    this.soldCrypto,
    this.expiryDay,
    this.expiryDate,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory ConversionHistoryResult.fromJson(Map<String, dynamic> json) => ConversionHistoryResult(
    id: json["id"],
    uid: json["uid"],
    type: json["type"],
    limitType: json["limit_type"],
    coinone: json["coinone"]?.toString(),
    cointwo: json["cointwo"]?.toString(),
    livePrice: (json["live_price"] as num?)?.toDouble(),
    inversePrice: (json["inverse_price"] as num?)?.toDouble(),
    conversionPrice: (json["conversion_price"] as num?)?.toDouble(),
    soldCrypto: (json["sold_crypto"] as num?)?.toDouble(),
    expiryDay: json["expiry_day"],
    expiryDate: json["expiry_date"],
    status: json["status"],
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"].toString()) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"].toString()) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "uid": uid,
    "type": type,
    "limit_type": limitType,
    "coinone": coinone,
    "cointwo": cointwo,
    "live_price": livePrice,
    "inverse_price": inversePrice,
    "conversion_price": conversionPrice,
    "sold_crypto": soldCrypto,
    "expiry_day": expiryDay,
    "expiry_date": expiryDate,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
