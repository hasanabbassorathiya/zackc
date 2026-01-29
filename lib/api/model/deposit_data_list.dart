// class DepositListData {
//   DepositListData({
//     this.status,
//     this.response,
//     this.message,
//   });
//
//   bool status;
//   Response response;
//   String message;
//
//   factory DepositListData.fromJson(Map<String, dynamic> json) => DepositListData(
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
//     this.depositList,
//   });
//
//   List<DepositList> depositList;
//
//   factory Response.fromJson(Map<String, dynamic> json) => Response(
//     depositList: List<DepositList>.from(json["depositList"].map((x) => DepositList.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "depositList": List<dynamic>.from(depositList.map((x) => x.toJson())),
//   };
// }
//
// class DepositList {
//   DepositList({
//     this.txid,
//     this.url,
//     this.sender,
//     this.receiver,
//     this.amount,
//     this.token,
//     this.dateTime,
//   });
//
//   String txid;
//   String url;
//   String sender;
//   String receiver;
//   String amount;
//   String token;
//   String dateTime;
//
//   factory DepositList.fromJson(Map<String, dynamic> json) => DepositList(
//     txid: json["txid"],
//     url: json["url"],
//     sender: json["sender"],
//     receiver: json["receiver"],
//     amount: json["amount"],
//     token: json["token"],
//     dateTime: json["date_time"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "txid": txid,
//     "url": url,
//     "sender": sender,
//     "receiver": receiver,
//     "amount": amount,
//     "token": token,
//     "date_time": dateTime,
//   };
// }

// To parse this JSON data, do
//
//     final depositListData = depositListDataFromJson(jsonString);

// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

class DepositListData {
  DepositListData({
    this.success,
    this.response,
    this.message,
  });

  bool success;
  Response response;
  String message;

  factory DepositListData.fromRawJson(String str) => DepositListData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DepositListData.fromJson(Map<String, dynamic> json) => DepositListData(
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
    this.depositList,
  });

  List<DepositList> depositList;

  factory Response.fromRawJson(String str) => Response.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    depositList: json["depositList"] == null ? null : List<DepositList>.from(json["depositList"].map((x) => DepositList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "depositList": depositList == null ? null : List<dynamic>.from(depositList.map((x) => x.toJson())),
  };
}

class DepositList {
  DepositList({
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

  factory DepositList.fromRawJson(String str) => DepositList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DepositList.fromJson(Map<String, dynamic> json) => DepositList(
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
