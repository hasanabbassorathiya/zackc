// // To parse this JSON data, do
// //
// //     final withdrawDetailData = withdrawDetailDataFromJson(jsonString);
//
// import 'dart:convert';
//
// WithdrawDetailData withdrawDetailDataFromJson(String str) => WithdrawDetailData.fromJson(json.decode(str));
//
// String withdrawDetailDataToJson(WithdrawDetailData data) => json.encode(data.toJson());
//
// class WithdrawDetailData {
//   WithdrawDetailData({
//     this.result,
//     this.success,
//     this.message,
//   });
//
//   Result result;
//   bool success;
//   String message;
//
//   factory WithdrawDetailData.fromJson(Map<String, dynamic> json) => WithdrawDetailData(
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
//     this.fromaddress,
//     this.balance,
//     this.bankdetails,
//     this.coin,
//     this.coinimage,
//     this.minwithdraw,
//     this.maxwithdraw,
//     this.commissionPercentage,
//     this.commission,
//     this.netfee,
//     this.isPayment,
//     this.twofaWithdrawEnable,
//     this.twofa,
//     this.kyc,
//   });
//
//   String fromaddress;
//   String balance;
//   List<dynamic> bankdetails;
//   String coin;
//   String coinimage;
//   double minwithdraw;
//   int maxwithdraw;
//   String commissionPercentage;
//   String commission;
//   String netfee;
//   dynamic isPayment;
//   String twofaWithdrawEnable;
//   dynamic twofa;
//   int kyc;
//
//   factory Result.fromJson(Map<String, dynamic> json) => Result(
//     fromaddress: json["fromaddress"] == null ? null : json["fromaddress"],
//     balance: json["balance"] == null ? null : json["balance"],
//     bankdetails: json["bankdetails"] == null ? null : List<dynamic>.from(json["bankdetails"].map((x) => x)),
//     coin: json["coin"] == null ? null : json["coin"],
//     coinimage: json["coinimage"] == null ? null : json["coinimage"],
//     minwithdraw: json["minwithdraw"] == null ? null : json["minwithdraw"].toDouble(),
//     maxwithdraw: json["maxwithdraw"] == null ? null : json["maxwithdraw"],
//     commissionPercentage: json["commission_percentage"] == null ? null : json["commission_percentage"],
//     commission: json["commission"] == null ? null : json["commission"],
//     netfee: json["netfee"] == null ? null : json["netfee"],
//     isPayment: json["is_payment"],
//     twofaWithdrawEnable: json["twofa_withdraw_enable"] == null ? null : json["twofa_withdraw_enable"],
//     twofa: json["twofa"],
//     kyc: json["kyc"] == null ? null : json["kyc"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "fromaddress": fromaddress == null ? null : fromaddress,
//     "balance": balance == null ? null : balance,
//     "bankdetails": bankdetails == null ? null : List<dynamic>.from(bankdetails.map((x) => x)),
//     "coin": coin == null ? null : coin,
//     "coinimage": coinimage == null ? null : coinimage,
//     "minwithdraw": minwithdraw == null ? null : minwithdraw,
//     "maxwithdraw": maxwithdraw == null ? null : maxwithdraw,
//     "commission_percentage": commissionPercentage == null ? null : commissionPercentage,
//     "commission": commission == null ? null : commission,
//     "netfee": netfee == null ? null : netfee,
//     "is_payment": isPayment,
//     "twofa_withdraw_enable": twofaWithdrawEnable == null ? null : twofaWithdrawEnable,
//     "twofa": twofa,
//     "kyc": kyc == null ? null : kyc,
//   };
// }



// To parse this JSON data, do
//
//     final withdrawDetailData = withdrawDetailDataFromJson(jsonString);

// ignore_for_file: file_names, prefer_null_aware_operators

import 'dart:convert';

WithdrawDetailData withdrawDetailDataFromJson(String str) => WithdrawDetailData.fromJson(json.decode(str));

String withdrawDetailDataToJson(WithdrawDetailData data) => json.encode(data.toJson());

class WithdrawDetailData {
  WithdrawDetailData({
    this.result,
    this.success,
    this.message,
  });

  Result result;
  bool success;
  String message;

  factory WithdrawDetailData.fromJson(Map<String, dynamic> json) => WithdrawDetailData(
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
    this.bankdetails,
    this.fromaddress,
    this.balance,
    this.coin,
    this.coinimage,
    this.minwithdraw,
    this.maxwithdraw,
    this.commissionPercentage,
    this.commission,
    this.netfee,
    this.isPayment,
    this.twofaWithdrawEnable,
    this.twofa,
    this.kyc,
  });

  List<Bankdetail> bankdetails;
  String fromaddress;
  String balance;
  String coin;
  String coinimage;
  double minwithdraw;
  int maxwithdraw;
  String commissionPercentage;
  String commission;
  String netfee;
  dynamic isPayment;
  String twofaWithdrawEnable;
  dynamic twofa;
  int kyc;

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    bankdetails: json["bankdetails"] == null ? null : List<Bankdetail>.from(json["bankdetails"].map((x) => Bankdetail.fromJson(x))),
    fromaddress: json["fromaddress"],
    balance: json["balance"],
    coin: json["coin"],
    coinimage: json["coinimage"],
    minwithdraw: json["minwithdraw"] == null ? null : json["minwithdraw"].toDouble(),
    maxwithdraw: json["maxwithdraw"],
    commissionPercentage: json["commission_percentage"],
    commission: json["commission"],
    netfee: json["netfee"],
    isPayment: json["is_payment"],
    twofaWithdrawEnable: json["twofa_withdraw_enable"],
    twofa: json["twofa"],
    kyc: json["kyc"],
  );

  Map<String, dynamic> toJson() => {
    "bankdetails": bankdetails == null ? null : List<dynamic>.from(bankdetails.map((x) => x.toJson())),
    "fromaddress": fromaddress,
    "balance": balance,
    "coin": coin,
    "coinimage": coinimage,
    "minwithdraw": minwithdraw,
    "maxwithdraw": maxwithdraw,
    "commission_percentage": commissionPercentage,
    "commission": commission,
    "netfee": netfee,
    "is_payment": isPayment,
    "twofa_withdraw_enable": twofaWithdrawEnable,
    "twofa": twofa,
    "kyc": kyc,
  };
}

class Bankdetail {
  Bankdetail({
    this.id,
    this.uid,
    this.isAdmin,
    this.currency,
    this.accountName,
    this.accounttype,
    this.accountNo,
    this.bankName,
    this.bankBranch,
    this.bankAddress,
    this.swiftCode,
    this.branchCode,
    this.createdAt,
    this.updatedAt,
  });

  int id;
  int uid;
  int isAdmin;
  String currency;
  String accountName;
  String accounttype;
  String accountNo;
  String bankName;
  String bankBranch;
  String bankAddress;
  String swiftCode;
  String branchCode;
  DateTime createdAt;
  DateTime updatedAt;

  factory Bankdetail.fromJson(Map<String, dynamic> json) => Bankdetail(
    id: json["id"],
    uid: json["uid"],
    isAdmin: json["is_admin"],
    currency: json["currency"],
    accountName: json["account_name"],
    accounttype: json["accounttype"],
    accountNo: json["account_no"],
    bankName: json["bank_name"],
    bankBranch: json["bank_branch"],
    bankAddress: json["bank_address"],
    swiftCode: json["swift_code"],
    branchCode: json["branch_code"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "uid": uid,
    "is_admin": isAdmin,
    "currency": currency,
    "account_name": accountName,
    "accounttype": accounttype,
    "account_no": accountNo,
    "bank_name": bankName,
    "bank_branch": bankBranch,
    "bank_address": bankAddress,
    "swift_code": swiftCode,
    "branch_code": branchCode,
    "created_at": createdAt == null ? null : createdAt.toIso8601String(),
    "updated_at": updatedAt == null ? null : updatedAt.toIso8601String(),
  };
}
