//
//
// import 'dart:convert';
//
// ProfileDetails profileDetailsFromJson(String str) => ProfileDetails.fromJson(json.decode(str));
//
// String profileDetailsToJson(ProfileDetails data) => json.encode(data.toJson());
//
// class ProfileDetails {
//   ProfileDetails({
//     this.success,
//     this.error,
//     this.message,
//     this.result,
//   });
//
//   bool success;
//   bool error;
//   String message;
//   ProfileDetailsResponse result;
//
//   factory ProfileDetails.fromJson(Map<String, dynamic> json) => ProfileDetails(
//     success: json["success"] == null ? null : json["success"],
//     error: json["error"] == null ? null : json["error"],
//     message: json["message"] == null ? null : json["message"],
//     result: json["result"] == null ? null : ProfileDetailsResponse.fromJson(json["result"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success == null ? null : success,
//     "error": error == null ? null : error,
//     "message": message == null ? null : message,
//     "result": result == null ? null : result.toJson(),
//   };
// }
//
// class ProfileDetailsResponse {
//   ProfileDetailsResponse({
//     this.id,
//     this.affiliateId,
//     this.referralId,
//     this.name,
//     this.fullname,
//     this.email,
//     this.emailVerifiedAt,
//     this.phoneNo,
//     this.country,
//     this.birthyear,
//     this.turkTcnostatus,
//     this.tcno,
//     this.profileimg,
//     this.address,
//     this.twofa,
//     this.twofaStatus,
//     this.google2FaVerify,
//     this.emailVerify,
//     this.kycVerify,
//     this.kycLevel,
//     this.status,
//     this.appFingerStatus,
//     this.appFaceStatus,
//     this.reason,
//     this.type,
//     this.parentId,
//     this.referalId,
//     this.mobileUser,
//     this.isAddress,
//     this.isLogged,
//     this.ipaddr,
//     this.location,
//     this.tradeCount,
//     this.feedbackPer,
//     this.verifytoken,
//     this.deviceType,
//     this.deviceId,
//     this.deviceToken,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   int id;
//   dynamic affiliateId;
//   dynamic referralId;
//   String name;
//   dynamic fullname;
//   String email;
//   DateTime emailVerifiedAt;
//   String phoneNo;
//   int country;
//   String birthyear;
//   int turkTcnostatus;
//   String tcno;
//   String profileimg;
//   String address;
//   String twofa;
//   int twofaStatus;
//   int google2FaVerify;
//   int emailVerify;
//   int kycVerify;
//   int kycLevel;
//   int status;
//   int appFingerStatus;
//   int appFaceStatus;
//   dynamic reason;
//   String type;
//   dynamic parentId;
//   String referalId;
//   String mobileUser;
//   int isAddress;
//   int isLogged;
//   String ipaddr;
//   String location;
//   int tradeCount;
//   int feedbackPer;
//   String verifytoken;
//   String deviceType;
//   String deviceId;
//   String deviceToken;
//   DateTime createdAt;
//   DateTime updatedAt;
//
//   factory ProfileDetailsResponse.fromJson(Map<String, dynamic> json) => ProfileDetailsResponse(
//     id: json["id"] == null ? null : json["id"],
//     affiliateId: json["affiliate_id"],
//     referralId: json["referral_id"],
//     name: json["name"] == null ? null : json["name"],
//     fullname: json["fullname"],
//     email: json["email"] == null ? null : json["email"],
//     emailVerifiedAt: json["email_verified_at"] == null ? null : DateTime.parse(json["email_verified_at"]),
//     phoneNo: json["phone_no"] == null ? null : json["phone_no"],
//     country: json["country"] == null ? null : json["country"],
//     birthyear: json["birthyear"] == null ? null : json["birthyear"],
//     turkTcnostatus: json["turk_tcnostatus"] == null ? null : json["turk_tcnostatus"],
//     tcno: json["tcno"] == null ? null : json["tcno"],
//     profileimg: json["profileimg"] == null ? null : json["profileimg"],
//     address: json["address"] == null ? null : json["address"],
//     twofa: json["twofa"] == null ? null : json["twofa"],
//     twofaStatus: json["twofa_status"] == null ? null : json["twofa_status"],
//     google2FaVerify: json["google2fa_verify"] == null ? null : json["google2fa_verify"],
//     emailVerify: json["email_verify"] == null ? null : json["email_verify"],
//     kycVerify: json["kyc_verify"] == null ? null : json["kyc_verify"],
//     kycLevel: json["kyc_level"] == null ? null : json["kyc_level"],
//     status: json["status"] == null ? null : json["status"],
//     appFingerStatus: json["app_finger_status"] == null ? null : json["app_finger_status"],
//     appFaceStatus: json["app_face_status"] == null ? null : json["app_face_status"],
//     reason: json["reason"],
//     type: json["type"] == null ? null : json["type"],
//     parentId: json["parent_id"],
//     referalId: json["referal_id"] == null ? null : json["referal_id"],
//     mobileUser: json["mobile_user"] == null ? null : json["mobile_user"],
//     isAddress: json["is_address"] == null ? null : json["is_address"],
//     isLogged: json["is_logged"] == null ? null : json["is_logged"],
//     ipaddr: json["ipaddr"] == null ? null : json["ipaddr"],
//     location: json["location"] == null ? null : json["location"],
//     tradeCount: json["trade_count"] == null ? null : json["trade_count"],
//     feedbackPer: json["feedback_per"] == null ? null : json["feedback_per"],
//     verifytoken: json["verifytoken"] == null ? null : json["verifytoken"],
//     deviceType: json["device_type"] == null ? null : json["device_type"],
//     deviceId: json["device_id"] == null ? null : json["device_id"],
//     deviceToken: json["device_token"] == null ? null : json["device_token"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id == null ? null : id,
//     "affiliate_id": affiliateId,
//     "referral_id": referralId,
//     "name": name == null ? null : name,
//     "fullname": fullname,
//     "email": email == null ? null : email,
//     "email_verified_at": emailVerifiedAt == null ? null : emailVerifiedAt.toIso8601String(),
//     "phone_no": phoneNo == null ? null : phoneNo,
//     "country": country == null ? null : country,
//     "birthyear": birthyear == null ? null : birthyear,
//     "turk_tcnostatus": turkTcnostatus == null ? null : turkTcnostatus,
//     "tcno": tcno == null ? null : tcno,
//     "profileimg": profileimg == null ? null : profileimg,
//     "address": address == null ? null : address,
//     "twofa": twofa == null ? null : twofa,
//     "twofa_status": twofaStatus == null ? null : twofaStatus,
//     "google2fa_verify": google2FaVerify == null ? null : google2FaVerify,
//     "email_verify": emailVerify == null ? null : emailVerify,
//     "kyc_verify": kycVerify == null ? null : kycVerify,
//     "kyc_level": kycLevel == null ? null : kycLevel,
//     "status": status == null ? null : status,
//     "app_finger_status": appFingerStatus == null ? null : appFingerStatus,
//     "app_face_status": appFaceStatus == null ? null : appFaceStatus,
//     "reason": reason,
//     "type": type == null ? null : type,
//     "parent_id": parentId,
//     "referal_id": referalId == null ? null : referalId,
//     "mobile_user": mobileUser == null ? null : mobileUser,
//     "is_address": isAddress == null ? null : isAddress,
//     "is_logged": isLogged == null ? null : isLogged,
//     "ipaddr": ipaddr == null ? null : ipaddr,
//     "location": location == null ? null : location,
//     "trade_count": tradeCount == null ? null : tradeCount,
//     "feedback_per": feedbackPer == null ? null : feedbackPer,
//     "verifytoken": verifytoken == null ? null : verifytoken,
//     "device_type": deviceType == null ? null : deviceType,
//     "device_id": deviceId == null ? null : deviceId,
//     "device_token": deviceToken == null ? null : deviceToken,
//     "created_at": createdAt == null ? null : createdAt.toIso8601String(),
//     "updated_at": updatedAt == null ? null : updatedAt.toIso8601String(),
//   };
// }

// To parse this JSON data, do
//
//     final profileDetails = profileDetailsFromJson(jsonString);

import 'dart:convert';

ProfileDetails profileDetailsFromJson(String str) => ProfileDetails.fromJson(json.decode(str));

String profileDetailsToJson(ProfileDetails data) => json.encode(data.toJson());

class ProfileDetails {
  bool? status;
  String? response;
  ProfileDetailsResponse? message;

  ProfileDetails({
    this.status,
    this.response,
    this.message,
  });

  factory ProfileDetails.fromJson(Map<String, dynamic> json) => ProfileDetails(
    status: json["status"],
    response: json["response"],
    message: json["message"] == null ? null : ProfileDetailsResponse.fromJson(json["message"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response,
    "message": message?.toJson(),
  };
}

class ProfileDetailsResponse {
  String? username;
  String? fullname;
  dynamic phone;
  dynamic countryName;
  dynamic countryId;
  dynamic profileimg;

  ProfileDetailsResponse({
    this.username,
    this.fullname,
    this.phone,
    this.countryName,
    this.countryId,
    this.profileimg,
  });

  factory ProfileDetailsResponse.fromJson(Map<String, dynamic> json) => ProfileDetailsResponse(
    username: json["username"],
    fullname: json["fullname"],
    phone: json["phone"],
    countryName: json["countryName"],
    countryId: json["countryId"],
    profileimg: json["profileimg"],
  );

  Map<String, dynamic> toJson() => {
    "username": username,
    "fullname": fullname,
    "phone": phone,
    "countryName": countryName,
    "countryId": countryId,
    "profileimg": profileimg,
  };
}
