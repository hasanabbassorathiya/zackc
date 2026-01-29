// class Withdrawdata {
//   Withdrawdata({
//     this.status,
//     this.response,
//     this.message,
//   });
//
//   bool status;
//   WithdrawResponse response;
//   String message;
//
//   factory Withdrawdata.fromJson(Map<String, dynamic> json) => Withdrawdata(
//     status: json["status"],
//     response: WithdrawResponse.fromJson(json["response"]),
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
// class WithdrawResponse {
//   WithdrawResponse({
//     this.balance,
//     this.withdraw_fee,
//     this.minimum_withdraw,
//     this.max_withdraw_limit,
//     this.today_withdraw_limit,
//   });
//
//   String balance;
//   String withdraw_fee;
//   String minimum_withdraw;
//   int max_withdraw_limit;
//   String today_withdraw_limit;
//
//   factory WithdrawResponse.fromJson(Map<String, dynamic> json) => WithdrawResponse(
//     balance: json["balance"],
//     withdraw_fee: json["withdraw_fee"],
//     minimum_withdraw: json["minimum_withdraw"],
//     max_withdraw_limit: json["max_withdraw_limit"],
//     today_withdraw_limit: json["today_withdraw_limit"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "balance": balance,
//     "withdraw_fee": withdraw_fee,
//     "minimum_withdraw": minimum_withdraw,
//     "max_withdraw_limit": max_withdraw_limit,
//     "today_withdraw_limit": today_withdraw_limit,
//   };
// }

// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

class Withdrawdata {
  Withdrawdata({
    this.success,
    this.response,
    this.message,
  });

  bool success;
  WithdrawResponse response;
  String message;

  factory Withdrawdata.fromRawJson(String str) => Withdrawdata.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Withdrawdata.fromJson(Map<String, dynamic> json) => Withdrawdata(
    success: json["success"],
    response: json["response"] == null ? null : WithdrawResponse.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "response": response == null ? null : response.toJson(),
    "message": message,
  };
}

class WithdrawResponse {
  WithdrawResponse({
    this.currency,
    this.balance,
    this.withdrawCommission,
    this.fee,
    this.transferLimit,
    this.maxTransferLimit,
    this.minimumWithdraw,
    this.user,
    this.codeData,
    this.decimalPoint,
  });

  String currency;
  String balance;
  int withdrawCommission;
  int fee;
  String transferLimit;
  String maxTransferLimit;
  String minimumWithdraw;
  User user;
  String codeData;
  int decimalPoint;

  factory WithdrawResponse.fromRawJson(String str) => WithdrawResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WithdrawResponse.fromJson(Map<String, dynamic> json) => WithdrawResponse(
    currency: json["currency"],
    balance: json["balance"],
    withdrawCommission: json["withdraw_commission"],
    fee: json["fee"],
    transferLimit: json["transfer_limit"],
    maxTransferLimit: json["max_transfer_limit"],
    minimumWithdraw: json["minimum_withdraw"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    codeData: json["code_data"],
    decimalPoint: json["decimal_point"],
  );

  Map<String, dynamic> toJson() => {
    "currency": currency,
    "balance": balance,
    "withdraw_commission": withdrawCommission,
    "fee": fee,
    "transfer_limit": transferLimit,
    "max_transfer_limit": maxTransferLimit,
    "minimum_withdraw": minimumWithdraw,
    "user": user == null ? null : user.toJson(),
    "code_data": codeData,
    "decimal_point": decimalPoint,
  };
}

class User {
  User({
    this.id,
    this.regType,
    this.affiliateId,
    this.referralId,
    this.name,
    this.fullName,
    this.email,
    this.emailVerify,
    this.emailVerifiedAt,
    this.verifyToken,
    this.rememberToken,
    this.enableStatus,
    this.google2FaSecret,
    this.google2FaStatus,
    this.email2FaSecret,
    this.email2FaOtp,
    this.verifyCode,
    this.kycVerify,
    this.loginStatus,
    this.deviceType,
    this.deviceId,
    this.deviceToken,
    this.timezone,
  });

  int id;
  int regType;
  String affiliateId;
  dynamic referralId;
  String name;
  String fullName;
  String email;
  int emailVerify;
  dynamic emailVerifiedAt;
  String verifyToken;
  dynamic rememberToken;
  int enableStatus;
  dynamic google2FaSecret;
  int google2FaStatus;
  dynamic email2FaSecret;
  int email2FaOtp;
  int verifyCode;
  int kycVerify;
  int loginStatus;
  String deviceType;
  String deviceId;
  String deviceToken;
  dynamic timezone;

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    regType: json["reg_type"],
    affiliateId: json["affiliate_id"],
    referralId: json["referral_id"],
    name: json["name"],
    fullName: json["full_name"],
    email: json["email"],
    emailVerify: json["email_verify"],
    emailVerifiedAt: json["email_verified_at"],
    verifyToken: json["verifyToken"],
    rememberToken: json["remember_token"],
    enableStatus: json["enable_status"],
    google2FaSecret: json["google2fa_secret"],
    google2FaStatus: json["google2fa_status"],
    email2FaSecret: json["email2fa_secret"],
    email2FaOtp: json["email2fa_otp"],
    verifyCode: json["verify_code"],
    kycVerify: json["kyc_verify"],
    loginStatus: json["login_status"],
    deviceType: json["device_type"],
    deviceId: json["device_id"],
    deviceToken: json["device_token"],
    timezone: json["timezone"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "reg_type": regType,
    "affiliate_id": affiliateId,
    "referral_id": referralId,
    "name": name,
    "full_name": fullName,
    "email": email,
    "email_verify": emailVerify,
    "email_verified_at": emailVerifiedAt,
    "verifyToken": verifyToken,
    "remember_token": rememberToken,
    "enable_status": enableStatus,
    "google2fa_secret": google2FaSecret,
    "google2fa_status": google2FaStatus,
    "email2fa_secret": email2FaSecret,
    "email2fa_otp": email2FaOtp,
    "verify_code": verifyCode,
    "kyc_verify": kycVerify,
    "login_status": loginStatus,
    "device_type": deviceType,
    "device_id": deviceId,
    "device_token": deviceToken,
    "timezone": timezone,
  };
}
