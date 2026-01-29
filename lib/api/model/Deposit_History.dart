// // To parse this JSON data, do
// //
// //     final depositHistory = depositHistoryFromJson(jsonString);
// // import 'dart:convert';
// //
// // DepositHistory depositHistoryFromJson(String str) => DepositHistory.fromJson(json.decode(str));
// //
// // String depositHistoryToJson(DepositHistory data) => json.encode(data.toJson());
// //
// // class DepositHistory {
// //   DepositHistory({
// //     this.result,
// //     this.success,
// //     this.message,
// //   });
// //
// //   Result result;
// //   bool success;
// //   String message;
// //
// //   factory DepositHistory.fromJson(Map<String, dynamic> json) => DepositHistory(
// //     result: json["result"] == null ? null : Result.fromJson(json["result"]),
// //     success: json["success"] == null ? null : json["success"],
// //     message: json["message"] == null ? null : json["message"],
// //   );
// //
// //   Map<String, dynamic> toJson() => {
// //     "result": result == null ? null : result.toJson(),
// //     "success": success == null ? null : success,
// //     "message": message == null ? null : message,
// //   };
// // }
// //
// // class Result {
// //   Result({
// //     this.coinname,
// //     this.cointype,
// //     this.coinlist,
// //     this.histroys,
// //     this.count,
// //   });
// //
// //   String coinname;
// //   String cointype;
// //   List<Coinlist> coinlist;
// //   List<dynamic> histroys;
// //   int count;
// //
// //   factory Result.fromJson(Map<String, dynamic> json) => Result(
// //     coinname: json["coinname"] == null ? null : json["coinname"],
// //     cointype: json["cointype"] == null ? null : json["cointype"],
// //     coinlist: json["coinlist"] == null ? null : List<Coinlist>.from(json["coinlist"].map((x) => Coinlist.fromJson(x))),
// //     histroys: json["histroys"] == null ? null : List<dynamic>.from(json["histroys"].map((x) => x)),
// //     count: json["count"] == null ? null : json["count"],
// //   );
// //
// //   Map<String, dynamic> toJson() => {
// //     "coinname": coinname == null ? null : coinname,
// //     "cointype": cointype == null ? null : cointype,
// //     "coinlist": coinlist == null ? null : List<dynamic>.from(coinlist.map((x) => x.toJson())),
// //     "histroys": histroys == null ? null : List<dynamic>.from(histroys.map((x) => x)),
// //     "count": count == null ? null : count,
// //   };
// // }
// //
// // class Coinlist {
// //   Coinlist({
// //     this.coinsymbol,
// //     this.coinname,
// //     this.cointype,
// //     this.image,
// //   });
// //
// //   String coinsymbol;
// //   String coinname;
// //   String cointype;
// //   String image;
// //
// //   factory Coinlist.fromJson(Map<String, dynamic> json) => Coinlist(
// //     coinsymbol: json["coinsymbol"] == null ? null : json["coinsymbol"],
// //     coinname: json["coinname"] == null ? null : json["coinname"],
// //     cointype: json["cointype"] == null ? null : json["cointype"],
// //     image: json["image"] == null ? null : json["image"],
// //   );
// //
// //   Map<String, dynamic> toJson() => {
// //     "coinsymbol": coinsymbol == null ? null : coinsymbol,
// //     "coinname": coinname == null ? null : coinname,
// //     "cointype": cointype == null ? null : cointype,
// //     "image": image == null ? null : image,
// //   };
// // }
//
// To parse this JSON data, do
//
//     final depositHistory = depositHistoryFromJson(jsonString);

// ignore_for_file: file_names, depend_on_referenced_packages

import 'dart:convert';

DepositHistory depositHistoryFromJson(String str) =>
    DepositHistory.fromJson(json.decode(str));

String depositHistoryToJson(DepositHistory data) => json.encode(data.toJson());

class DepositHistory {
  DepositHistory({
    required this.result,
    required this.success,
    required this.message,
  });

  final Result result;
  final bool success;
  final String message;

  factory DepositHistory.fromJson(Map<String, dynamic> json) => DepositHistory(
        result: Result.fromJson(json["result"]),
        success: json["success"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "result": result.toJson(),
        "success": success,
        "message": message,
      };
}

class Result {
  Result({
    required this.history,
  });

  final List<DepositHistoryData> history;

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        history: List<DepositHistoryData>.from(
            json["history"].map((x) => DepositHistoryData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "history": List<dynamic>.from(history.map((x) => x.toJson())),
      };
}

class DepositHistoryData {
  DepositHistoryData({
    required this.id,
    required this.type,
    required this.uid,
    required this.currency,
    required this.createdAt,
    required this.txid,
    required this.paymenttype,
    required this.fromAddr,
    required this.toAddr,
    required this.totalamount,
    required this.creditAmount,
    required this.fee,
    required this.amount,
    required this.proof,
    required this.remark,
    required this.bankName,
    required this.accountNo,
    required this.status,
    required this.statusString,
  });

  final int id;
  final String type;
  final int uid;
  final String currency;
  final DateTime createdAt;
  final String txid;
  final String paymenttype;
  final String fromAddr;
  final String toAddr;
  final String totalamount;
  final dynamic creditAmount;
  final String fee;
  final String amount;
  final String proof;
  final String remark;
  final String bankName;
  final String accountNo;
  final int status;
  final String statusString;

  factory DepositHistoryData.fromJson(Map<String, dynamic> json) =>
      DepositHistoryData(
        id: json["id"],
        type: json["type"],
        uid: json["uid"],
        currency: json["currency"],
        createdAt: DateTime.parse(json["created_at"]),
        txid: json["txid"],
        paymenttype: json["paymenttype"],
        fromAddr: json["from_addr"],
        toAddr: json["to_addr"],
        totalamount: json["totalamount"],
        creditAmount: json["credit_amount"],
        fee: json["fee"],
        amount: json["amount"],
        proof: json["proof"],
        remark: json["remark"],
        bankName: json["bank_name"],
        accountNo: json["account_no"],
        status: json["status"],
        statusString: json["status_string"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "uid": uid,
        "currency": currency,
        "created_at": createdAt.toIso8601String(),
        "txid": txid,
        "paymenttype": paymenttype,
        "from_addr": fromAddr,
        "to_addr": toAddr,
        "totalamount": totalamount,
        "credit_amount": creditAmount,
        "fee": fee,
        "amount": amount,
        "proof": proof,
        "remark": remark,
        "bank_name": bankName,
        "account_no": accountNo,
        "status": status,
        "status_string": statusString,
      };
}

// class DepositHistory {
//   DepositHistoryResult result;
//   bool success;
//   String message;
//
//   DepositHistory({this.result, this.success, this.message});
//
//   DepositHistory.fromJson(Map<String, dynamic> json) {
//     result =
//     json['result'] != null ? new DepositHistoryResult.fromJson(json['result']) : null;
//     success = json['success'];
//     message = json['message'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.result != null) {
//       data['result'] = this.result.toJson();
//     }
//     data['success'] = this.success;
//     data['message'] = this.message;
//     return data;
//   }
// }
//
// class DepositHistoryResult {
//   String coinname;
//   String cointype;
//   List<Coinlist> coinlist;
//   List<DepositHistoryData> histroys;
//   int count;
//
//   DepositHistoryResult(
//       {this.coinname, this.cointype, this.coinlist, this.histroys, this.count});
//
//   DepositHistoryResult.fromJson(Map<String, dynamic> json) {
//     coinname = json['coinname'];
//     cointype = json['cointype'];
//     if (json['coinlist'] != null) {
//       coinlist = new List<Coinlist>();
//       json['coinlist'].forEach((v) {
//         coinlist.add(new Coinlist.fromJson(v));
//       });
//     }
//     if (json['histroys'] != null) {
//       histroys = new List<DepositHistoryData>();
//       json['histroys'].forEach((v) {
//         histroys.add(new DepositHistoryData.fromJson(v));
//       });
//     }
//     count = json['count'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['coinname'] = this.coinname;
//     data['cointype'] = this.cointype;
//     if (this.coinlist != null) {
//       data['coinlist'] = this.coinlist.map((v) => v.toJson()).toList();
//     }
//     if (this.histroys != null) {
//       data['histroys'] = this.histroys.map((v) => v.toJson()).toList();
//     }
//     data['count'] = this.count;
//     return data;
//   }
// }
//
// class Coinlist {
//   String coinsymbol;
//   String coinname;
//   String cointype;
//   String image;
//
//   Coinlist({this.coinsymbol, this.coinname, this.cointype, this.image});
//
//   Coinlist.fromJson(Map<String, dynamic> json) {
//     coinsymbol = json['coinsymbol'];
//     coinname = json['coinname'];
//     cointype = json['cointype'];
//     image = json['image'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['coinsymbol'] = this.coinsymbol;
//     data['coinname'] = this.coinname;
//     data['cointype'] = this.cointype;
//     data['image'] = this.image;
//     return data;
//   }
// }
//
// class DepositHistoryData {
//   dynamic date;
//   dynamic createdAt;
//   dynamic depositid;
//   dynamic amount;
//   dynamic camount;
//   dynamic coin;
//   dynamic status;
//   dynamic txid;
//   dynamic paymenttype;
//   String proof;
//
//   DepositHistoryData(
//       {this.date,
//         this.createdAt,
//         this.depositid,
//         this.amount,
//         this.camount,
//         this.coin,
//         this.status,
//         this.txid,
//         this.paymenttype,
//         this.proof});
//
//   DepositHistoryData.fromJson(Map<String, dynamic> json) {
//     date = json['date'];
//     createdAt = json['created_at'];
//     depositid = json['depositid'];
//     amount = json['amount'];
//     camount = json['camount'];
//     coin = json['coin'];
//     status = json['status'];
//     proof = json['proof'];
//     txid = json['txid'];
//     paymenttype = json['paymenttype'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['date'] = this.date;
//     data['created_at'] = this.createdAt;
//     data['depositid'] = this.depositid;
//     data['amount'] = this.amount;
//     data['camount'] = this.camount;
//     data['coin'] = this.coin;
//     data['status'] = this.status;
//     data['proof'] = this.proof;
//     data['txid'] = this.txid;
//     data['paymenttype'] = this.paymenttype;
//     return data;
//   }
// }