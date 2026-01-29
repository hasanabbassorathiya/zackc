// To parse this JSON data, do
//
//     final userSecurity = userSecurityFromJson(jsonString);

// ignore_for_file: camel_case_types

import 'dart:convert';

UserSecurity userSecurityFromJson(String str) => UserSecurity.fromJson(json.decode(str));

String userSecurityToJson(UserSecurity data) => json.encode(data.toJson());

class UserSecurity {
  bool? status;
  securitypageResponse? response;
  String? message;

  UserSecurity({
    this.status,
    this.response,
    this.message,
  });

  factory UserSecurity.fromJson(Map<String, dynamic> json) => UserSecurity(
    status: json["status"],
    response: json["response"] == null || json["response"] == ""
        ? null
        : securitypageResponse.fromJson(json["response"] is Map ? json["response"] as Map<String, dynamic> : {}),
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class securitypageResponse {
  int? recoveryKey;
  int? googleTwofa;
  int? email2FaStatus;
  String? antiPhishingCode;
  int? antiPhishingStatus;
  int? kycstatus;

  securitypageResponse({
    this.recoveryKey,
    this.googleTwofa,
    this.email2FaStatus,
    this.antiPhishingCode,
    this.antiPhishingStatus,
    this.kycstatus,
  });

  factory securitypageResponse.fromJson(Map<String, dynamic> json) => securitypageResponse(
    recoveryKey: json["recovery_key"],
    googleTwofa: json["google_twofa"],
    email2FaStatus: json["email2fa_status"],
    antiPhishingCode: json["anti_phishing_code"]?.toString(),
    antiPhishingStatus: json["anti_phishing_status"],
    kycstatus: json["kycstatus"],
  );

  Map<String, dynamic> toJson() => {
    "recovery_key": recoveryKey,
    "google_twofa": googleTwofa,
    "email2fa_status": email2FaStatus,
    "anti_phishing_code": antiPhishingCode,
    "anti_phishing_status": antiPhishingStatus,
    "kycstatus": kycstatus,
  };
}

