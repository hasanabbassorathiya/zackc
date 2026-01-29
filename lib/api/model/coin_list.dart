class CoinlistData {
  CoinlistData({
    this.success,
    this.message,
    this.result,
  });

  bool success;
  String message;
  List<CoinlistResult> result;

  factory CoinlistData.fromJson(Map<String, dynamic> json) => CoinlistData(
    success: json["success"],
    message: json["message"],
    result: List<CoinlistResult>.from(json["result"].map((x) => CoinlistResult.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "result": List<dynamic>.from(result.map((x) => x.toJson())),
  };
}

class CoinlistResult {
  CoinlistResult({
    this.coinsymbol,
    this.coinname,
    this.cointype,
    this.image,
  });

  String coinsymbol;
  String coinname;
  String cointype;
  String image;

  factory CoinlistResult.fromJson(Map<String, dynamic> json) => CoinlistResult(
    coinsymbol: json["coinsymbol"],
    coinname: json["coinname"],
    cointype: json["cointype"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "coinsymbol": coinsymbol,
    "coinname": coinname,
    "cointype": cointype,
    "image": image,
  };
}
