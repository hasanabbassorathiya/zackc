
// class WithdrawtListData {
//   WithdrawtListData({
//     this.status,
//     this.response,
//     this.message,
//   });
//
//   bool status;
//   Response response;
//   String message;
//
//   factory WithdrawtListData.fromJson(Map<String, dynamic> json) => WithdrawtListData(
//     status: json["status"],
//     response: Response.fromJson(json["response"]),
//     message: json["message"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "response": response.toJson(),
//     "message": message,
//   };
// }
//
// class Response {
//   Response({
//     this.withdrawList,
//   });
//
//   List<WithdrawList> withdrawList;
//
//   factory Response.fromJson(Map<String, dynamic> json) => Response(
//     withdrawList: List<WithdrawList>.from(json["withdrawList"].map((x) => WithdrawList.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "withdrawList": List<dynamic>.from(withdrawList.map((x) => x.toJson())),
//   };
// }
//
// class WithdrawList {
//   WithdrawList({
//     this.address,
//     this.amount,
//     this.fee,
//     this.total,
//     this.token,
//     this.status,
//     this.dateTime,
//   });
//
//   String address;
//   String amount;
//   String fee;
//   String total;
//   String token;
//   String status;
//   String dateTime;
//
//   factory WithdrawList.fromJson(Map<String, dynamic> json) => WithdrawList(
//     address: json["address"],
//     amount: json["amount"],
//     fee: json["fee"],
//     total: json["total"],
//     token: json["token"],
//     status: json["status"],
//     dateTime: json["date_time"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "address": address,
//     "amount": amount,
//     "fee": fee,
//     "total": total,
//     "token": token,
//     "status": status,
//     "date_time": dateTime,
//   };
// }

// To parse this JSON data, do
//
//     final withdrawtListData = withdrawtListDataFromJson(jsonString);

// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

class WithdrawtListData {
  WithdrawtListData({
    this.success,
    this.response,
    this.message,
  });

  bool success;
  Response response;
  String message;

  factory WithdrawtListData.fromRawJson(String str) => WithdrawtListData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WithdrawtListData.fromJson(Map<String, dynamic> json) => WithdrawtListData(
    success: json["success"],
    response: json["response"] == null ? null : Response.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "response": response == null ? null : response.toJson(),
    "message": message,
  };
}

class Response {
  Response({
    this.withdrawList,
  });

  List<WithdrawList> withdrawList;

  factory Response.fromRawJson(String str) => Response.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    withdrawList: json["withdrawList"] == null ? null : List<WithdrawList>.from(json["withdrawList"].map((x) => WithdrawList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "withdrawList": withdrawList == null ? null : List<dynamic>.from(withdrawList.map((x) => x.toJson())),
  };
}

class WithdrawList {
  WithdrawList({
    this.address,
    this.amount,
    this.fee,
    this.total,
    this.token,
    this.status,
    this.dateTime,
  });

  String address;
  String amount;
  String fee;
  String total;
  String token;
  String status;
  String dateTime;

  factory WithdrawList.fromRawJson(String str) => WithdrawList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WithdrawList.fromJson(Map<String, dynamic> json) => WithdrawList(
    address: json["address"],
    amount: json["amount"],
    fee: json["fee"],
    total: json["total"],
    token: json["token"],
    status: json["status"],
    dateTime: json["date_time"],
  );

  Map<String, dynamic> toJson() => {
    "address": address,
    "amount": amount,
    "fee": fee,
    "total": total,
    "token": token,
    "status": status,
    "date_time": dateTime,
  };
}

