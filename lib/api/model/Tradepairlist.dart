// ignore_for_file: file_names

class TradePairListData {
  TradePairListData({
    this.success = null,
    this.message = null,
    this.result = null,
  });

  bool? success;
  String? message;
  List<PairListResult>? result;

  factory TradePairListData.fromJson(Map<String, dynamic> json) => TradePairListData(
    success: json["success"],
    message: json["message"]?.toString(),
    result: json["result"] != null ? List<PairListResult>.from((json["result"] as List).map((x) => PairListResult.fromJson(x as Map<String, dynamic>))) : null,
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "result": result != null ? List<dynamic>.from(result!.map((x) => x.toJson())) : null,
  };
}

class PairListResult {
  PairListResult({
    this.id = null,
    this.type = null,
    this.coinone = null,
    this.cointwo = null,
    this.pair = null,
    this.image = null,
  });

  int? id;
  int? type;
  String? coinone;
  String? cointwo;
  String? pair;
  String? image;

  factory PairListResult.fromJson(Map<String, dynamic> json) => PairListResult(
    id: json["id"],
    type: json["type"],
    coinone: json["coinone"],
    cointwo: json["cointwo"],
    pair: json["pair"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "coinone": coinone,
    "cointwo": cointwo,
    "pair": pair,
    "image": image,
  };
}