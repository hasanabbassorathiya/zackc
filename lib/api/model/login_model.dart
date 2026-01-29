// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

LoginData loginDataFromJson(String str) => LoginData.fromJson(json.decode(str));

String loginDataToJson(LoginData data) => json.encode(data.toJson());

class LoginData {
  bool? status;
  Response? response;
  String? message;

  LoginData({
    this.status,
    this.response,
    this.message,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) => LoginData(
    status: json["status"],
        response: json["response"] == "" || json["response"] == null
            ? null
            : Response.fromJson(json["response"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
        "response": response?.toJson(),
    "message": message,
  };
}

class Response {
  dynamic userId;
  dynamic fullname;
  dynamic username;
  dynamic email;
  dynamic twofastatus;
  dynamic kycstatus;
  dynamic recoverycodestatus;
  dynamic antiphisingcodestatus;
  dynamic type;
  dynamic token;
  dynamic faceIdStatus;
  dynamic profileImg;

  Response({
    this.userId,
    this.fullname,
    this.username,
    this.email,
    this.twofastatus,
    this.kycstatus,
    this.recoverycodestatus,
    this.antiphisingcodestatus,
    this.type,
    this.token,
    this.faceIdStatus,
    this.profileImg,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    userId: json["user_id"],
    fullname: json["fullname"],
    username: json["username"],
    email: json["email"],
    twofastatus: json["twofastatus"],
    kycstatus: json["kycstatus"],
    recoverycodestatus: json["recoverycodestatus"],
    antiphisingcodestatus: json["antiphisingcodestatus"],
    type: json["type"],
    faceIdStatus: json["face_id_status"],
    profileImg: json["profile_img"],
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "fullname": fullname,
    "username": username,
    "email": email,
    "twofastatus": twofastatus,
    "kycstatus": kycstatus,
    "recoverycodestatus": recoverycodestatus,
    "antiphisingcodestatus": antiphisingcodestatus,
    "type": type,
    "face_id_status": faceIdStatus,
    "profile_img": profileImg,
    "token": token,
  };
}
