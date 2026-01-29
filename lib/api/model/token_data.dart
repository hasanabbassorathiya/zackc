// class TokenData {
//   TokenData({
//     this.iss,
//     this.iat,
//     this.exp,
//     this.nbf,
//     this.jti,
//     this.sub,
//     this.prv,
//     this.name,
//     this.email,
//     this.twoauth,
//     this.authverf,
//     this.image,
//     this.kyc,
//     this.kycEnable,
//     this.twofaWithdraw,
//     this.appFingerStatus,
//     this.appFaceStatus,
//   });
//
//   String iss;
//   int iat;
//   int exp;
//   int nbf;
//   String jti;
//   int sub;
//   String prv;
//   String name;
//   String email;
//   String twoauth;
//   int authverf;
//   dynamic image;
//   int kyc;
//   String kycEnable;
//   String twofaWithdraw;
//   int appFingerStatus;
//   int appFaceStatus;
//
//   factory TokenData.fromJson(Map<String, dynamic> json) => TokenData(
//     iss: json["iss"],
//     iat: json["iat"],
//     exp: json["exp"],
//     nbf: json["nbf"],
//     jti: json["jti"],
//     sub: json["sub"],
//     prv: json["prv"],
//     name: json["name"],
//     email: json["email"],
//     twoauth: json["twoauth"],
//     authverf: json["authverf"],
//     image: json["image"],
//     kyc: json["kyc"],
//     kycEnable: json["kyc_enable"],
//     twofaWithdraw: json["twofa_withdraw"],
//     appFingerStatus: json["app_finger_status"],
//     appFaceStatus: json["app_face_status"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "iss": iss,
//     "iat": iat,
//     "exp": exp,
//     "nbf": nbf,
//     "jti": jti,
//     "sub": sub,
//     "prv": prv,
//     "name": name,
//     "email": email,
//     "twoauth": twoauth,
//     "authverf": authverf,
//     "image": image,
//     "kyc": kyc,
//     "kyc_enable": kycEnable,
//     "twofa_withdraw": twofaWithdraw,
//     "app_finger_status": appFingerStatus,
//     "app_face_status": appFaceStatus,
//   };
// }
// To parse this JSON data, do
//
//     final tokenData = tokenDataFromJson(jsonString);

import 'dart:convert';

TokenData tokenDataFromJson(String str) => TokenData.fromJson(json.decode(str));

String tokenDataToJson(TokenData data) => json.encode(data.toJson());

class TokenData {
  TokenData({
    this.iss,
    this.iat,
    this.exp,
    this.nbf,
    this.jti,
    this.sub,
    this.prv,
    this.name,
    this.email,
    this.twoauth,
    this.authverf,
    this.image,
    this.kyc,
    this.kycEnable,
    this.twofaWithdraw,
    this.appFingerStatus,
    this.appFaceStatus,
    this.kycdetails,
  });

  String iss;
  int iat;
  int exp;
  int nbf;
  String jti;
  int sub;
  String prv;
  String name;
  String email;
  String twoauth;
  int authverf;
  dynamic image;
  int kyc;
  dynamic kycEnable;
  dynamic twofaWithdraw;
  dynamic appFingerStatus;
  dynamic appFaceStatus;
  dynamic kycdetails;

  factory TokenData.fromJson(Map<String, dynamic> json) => TokenData(
    iss: json["iss"],
    iat: json["iat"],
    exp: json["exp"],
    nbf: json["nbf"],
    jti: json["jti"],
    sub: json["sub"],
    prv: json["prv"],
    name: json["name"],
    email: json["email"],
    twoauth: json["twoauth"],
    authverf: json["authverf"],
    image: json["image"],
    kyc: json["kyc"],
    kycEnable: json["kyc_enable"],
    twofaWithdraw: json["twofa_withdraw"],
    appFingerStatus: json["app_finger_status"],
    appFaceStatus: json["app_face_status"],
    kycdetails: json["kycdetails"],
  );

  Map<String, dynamic> toJson() => {
    "iss": iss,
    "iat": iat,
    "exp": exp,
    "nbf": nbf,
    "jti": jti,
    "sub": sub,
    "prv": prv,
    "name": name,
    "email": email,
    "twoauth": twoauth,
    "authverf": authverf,
    "image": image,
    "kyc": kyc,
    "kyc_enable": kycEnable,
    "twofa_withdraw": twofaWithdraw,
    "app_finger_status": appFingerStatus,
    "app_face_status": appFaceStatus,
    "kycdetails": kycdetails,
  };
}
