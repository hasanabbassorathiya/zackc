// // To parse this JSON data, do
// //
// //     final withdrawCoin = withdrawCoinFromJson(jsonString);
//
// import 'dart:convert';
//
// WithdrawCoin withdrawCoinFromJson(String str) => WithdrawCoin.fromJson(json.decode(str));
//
// String withdrawCoinToJson(WithdrawCoin data) => json.encode(data.toJson());
//
// class WithdrawCoin {
//   WithdrawCoin({
//     this.result,
//     this.success,
//     this.message,
//   });
//
//   Result result;
//   bool success;
//   String message;
//
//   factory WithdrawCoin.fromJson(Map<String, dynamic> json) => WithdrawCoin(
//     result: json["result"] == null ? null : Result.fromJson(json["result"]),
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
//     this.coinname,
//     this.cointype,
//     this.coinlist,
//     this.histroys,
//     this.count,
//   });
//
//   String coinname;
//   String cointype;
//   List<Coinlist> coinlist;
//   List<WithdrawHistoryCoin> histroys;
//   int count;
//
//   factory Result.fromJson(Map<String, dynamic> json) => Result(
//     coinname: json["coinname"] == null ? null : json["coinname"],
//     cointype: json["cointype"] == null ? null : json["cointype"],
//     coinlist: json["coinlist"] == null ? null : List<Coinlist>.from(json["coinlist"].map((x) => Coinlist.fromJson(x))),
//     histroys: json["histroys"] == null ? null : List<WithdrawHistoryCoin>.from(json["histroys"].map((x) => WithdrawHistoryCoin.fromJson(x))),
//     count: json["count"] == null ? null : json["count"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "coinname": coinname == null ? null : coinname,
//     "cointype": cointype == null ? null : cointype,
//     "coinlist": coinlist == null ? null : List<dynamic>.from(coinlist.map((x) => x.toJson())),
//     "histroys": histroys == null ? null : List<dynamic>.from(histroys.map((x) => x.toJson())),
//     "count": count == null ? null : count,
//   };
// }
//
// class Coinlist {
//   Coinlist({
//     this.coinsymbol,
//     this.coinname,
//     this.cointype,
//     this.image,
//   });
//
//   String coinsymbol;
//   String coinname;
//   String cointype;
//   String image;
//
//   factory Coinlist.fromJson(Map<String, dynamic> json) => Coinlist(
//     coinsymbol: json["coinsymbol"] == null ? null : json["coinsymbol"],
//     coinname: json["coinname"] == null ? null : json["coinname"],
//     cointype: json["cointype"] == null ? null : json["cointype"],
//     image: json["image"] == null ? null : json["image"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "coinsymbol": coinsymbol == null ? null : coinsymbol,
//     "coinname": coinname == null ? null : coinname,
//     "cointype": cointype == null ? null : cointype,
//     "image": image == null ? null : image,
//   };
// }
//
// class WithdrawHistoryCoin {
//   WithdrawHistoryCoin({
//     this.date,
//     this.createdAt,
//     this.txid,
//     this.from,
//     this.to,
//     this.coin,
//     this.amount,
//     this.status,
//   });
//
//   String date;
//   String createdAt;
//   String txid;
//   String from;
//   String to;
//   String coin;
//   String amount;
//   int status;
//
//   factory WithdrawHistoryCoin.fromJson(Map<String, dynamic> json) => WithdrawHistoryCoin(
//     date: json["date"] == null ? null : json["date"],
//     createdAt: json["created_at"] == null ? null : json["created_at"],
//     txid: json["txid"] == null ? null : json["txid"],
//     from: json["from"] == null ? null : json["from"],
//     to: json["to"] == null ? null : json["to"],
//     coin: json["coin"] == null ? null : json["coin"],
//     amount: json["amount"] == null ? null : json["amount"],
//     status: json["status"] == null ? null : json["status"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "date": date == null ? null : date,
//     "created_at": createdAt == null ? null : createdAt,
//     "txid": txid == null ? null : txid,
//     "from": from == null ? null : from,
//     "to": to == null ? null : to,
//     "coin": coin == null ? null : coin,
//     "amount": amount == null ? null : amount,
//     "status": status == null ? null : status,
//   };
// }

// To parse this JSON data, do
//
//     final withdrawCoin = withdrawCoinFromJson(jsonString);

// ignore_for_file: file_names, prefer_null_aware_operators

import 'dart:convert';

WithdrawCoin withdrawCoinFromJson(String str) => WithdrawCoin.fromJson(json.decode(str));

String withdrawCoinToJson(WithdrawCoin data) => json.encode(data.toJson());

class WithdrawCoin {
  WithdrawCoin({
    this.result,
    this.success,
    this.message,
  });

  Result result;
  bool success;
  String message;

  factory WithdrawCoin.fromJson(Map<String, dynamic> json) => WithdrawCoin(
    result: json["result"] == null ? null : Result.fromJson(json["result"]),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "result": result == null ? null : result.toJson(),
    "success": success,
    "message": message,
  };
}

class Result {
  Result({
    this.coinname,
    this.cointype,
    this.coinlist,
    this.histroys,
    this.count,
  });

  String coinname;
  String cointype;
  List<Coinlist> coinlist;
  List<WithdrawHistoryCoin> histroys;
  int count;

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    coinname: json["coinname"],
    cointype: json["cointype"],
    coinlist: json["coinlist"] == null ? null : List<Coinlist>.from(json["coinlist"].map((x) => Coinlist.fromJson(x))),
    histroys: json["histroys"] == null ? null : List<WithdrawHistoryCoin>.from(json["histroys"].map((x) => WithdrawHistoryCoin.fromJson(x))),
    count: json["count"],
  );

  Map<String, dynamic> toJson() => {
    "coinname": coinname,
    "cointype": cointype,
    "coinlist": coinlist == null ? null : List<dynamic>.from(coinlist.map((x) => x.toJson())),
    "histroys": histroys == null ? null : List<dynamic>.from(histroys.map((x) => x.toJson())),
    "count": count,
  };
}

class Coinlist {
  Coinlist({
    this.coinsymbol,
    this.coinname,
    this.cointype,
    this.image,
  });

  String coinsymbol;
  String coinname;
  String cointype;
  String image;

  factory Coinlist.fromJson(Map<String, dynamic> json) => Coinlist(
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

class WithdrawHistoryCoin {
  WithdrawHistoryCoin({
    this.date,
    this.createdAt,
    this.txnid,
    this.from,
    this.to,
    this.coin,
    this.amount,
    this.fee,
    this.paymenttype,
    this.status,
  });

  String date;
  String createdAt;
  dynamic txnid;
  dynamic from;
  dynamic to;
  String coin;
  String amount;
  String fee;
  String paymenttype;
  String status;

  factory WithdrawHistoryCoin.fromJson(Map<String, dynamic> json) => WithdrawHistoryCoin(
    date: json["date"],
    createdAt: json["created_at"],
    txnid: json["txnid"],
    from: json["from"],
    to: json["to"],
    coin: json["coin"],
    amount: json["amount"],
    fee: json["fee"],
    paymenttype: json["paymenttype"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "date": date,
    "created_at": createdAt,
    "txnid": txnid,
    "from": from,
    "to": to,
    "coin": coin,
    "amount": amount,
    "fee": fee,
    "paymenttype": paymenttype,
    "status": status,
  };
}
