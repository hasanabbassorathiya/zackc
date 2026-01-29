//
//
// import 'dart:convert';
//
// KycDetailData kycDetailDataFromJson(String str) => KycDetailData.fromJson(json.decode(str));
//
// String kycDetailDataToJson(KycDetailData data) => json.encode(data.toJson());
//
// class KycDetailData {
//   KycDetailData({
//     this.success,
//     this.result,
//     this.message,
//   });
//
//   bool success;
//   kycResponse result;
//   String message;
//
//   factory KycDetailData.fromJson(Map<String, dynamic> json) => KycDetailData(
//     success: json["success"] == null ? null : json["success"],
//     result: json["result"] == null ? null : kycResponse.fromJson(json["result"]),
//     message: json["message"] == null ? null : json["message"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success == null ? null : success,
//     "result": result == null ? null : result.toJson(),
//     "message": message == null ? null : message,
//   };
// }
//
// class kycResponse {
//   kycResponse({
//     this.kycId,
//     this.uid,
//     this.fname,
//     this.lname,
//     this.dob,
//     this.city,
//     this.zipcode,
//     this.country,
//     this.nationality,
//     this.address,
//     this.idType,
//     this.otherType,
//     this.idNumber,
//     this.idExp,
//     this.frontImg,
//     this.backImg,
//     this.selfieImg,
//     this.addressImg,
//     this.proofpaper,
//     this.videodata,
//     this.device,
//     this.status,
//     this.level1,
//     this.level2,
//     this.remark,
//     this.createdAt,
//     this.updatedAt,
//     this.countryname,
//   });
//
//   int kycId;
//   int uid;
//   String fname;
//   String lname;
//   String dob;
//   String city;
//   String zipcode;
//   String country;
//   String nationality;
//   String address;
//   String idType;
//   dynamic otherType;
//   String idNumber;
//   String idExp;
//   String frontImg;
//   String backImg;
//   dynamic selfieImg;
//   String addressImg;
//   String proofpaper;
//   String videodata;
//   String device;
//   int status;
//   dynamic level1;
//   dynamic level2;
//   String remark;
//   DateTime createdAt;
//   DateTime updatedAt;
//   String countryname;
//
//   factory kycResponse.fromJson(Map<String, dynamic> json) => kycResponse(
//     kycId: json["kyc_id"] == null ? null : json["kyc_id"],
//     uid: json["uid"] == null ? null : json["uid"],
//     fname: json["fname"] == null ? null : json["fname"],
//     lname: json["lname"] == null ? null : json["lname"],
//     dob: json["dob"] == null ? null : json["dob"],
//     city: json["city"] == null ? null : json["city"],
//     zipcode: json["zipcode"] == null ? null : json["zipcode"],
//     country: json["country"] == null ? null : json["country"],
//     nationality: json["nationality"] == null ? null : json["nationality"],
//     address: json["address"] == null ? null : json["address"],
//     idType: json["id_type"] == null ? null : json["id_type"],
//     otherType: json["other_type"],
//     idNumber: json["id_number"] == null ? null : json["id_number"],
//     idExp: json["id_exp"] == null ? null : json["id_exp"],
//     frontImg: json["front_img"] == null ? null : json["front_img"],
//     backImg: json["back_img"] == null ? null : json["back_img"],
//     selfieImg: json["selfie_img"],
//     addressImg: json["address_img"] == null ? null : json["address_img"],
//     proofpaper: json["proofpaper"] == null ? null : json["proofpaper"],
//     videodata: json["videodata"] == null ? null : json["videodata"],
//     device: json["device"] == null ? null : json["device"],
//     status: json["status"] == null ? null : json["status"],
//     level1: json["level1"],
//     level2: json["level2"],
//     remark: json["remark"] == null ? null : json["remark"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     countryname: json["countryname"] == null ? null : json["countryname"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "kyc_id": kycId == null ? null : kycId,
//     "uid": uid == null ? null : uid,
//     "fname": fname == null ? null : fname,
//     "lname": lname == null ? null : lname,
//     "dob": dob == null ? null : dob,
//     "city": city == null ? null : city,
//     "zipcode": zipcode == null ? null : zipcode,
//     "country": country == null ? null : country,
//     "nationality": nationality == null ? null : nationality,
//     "address": address == null ? null : address,
//     "id_type": idType == null ? null : idType,
//     "other_type": otherType,
//     "id_number": idNumber == null ? null : idNumber,
//     "id_exp": idExp == null ? null : idExp,
//     "front_img": frontImg == null ? null : frontImg,
//     "back_img": backImg == null ? null : backImg,
//     "selfie_img": selfieImg,
//     "address_img": addressImg == null ? null : addressImg,
//     "proofpaper": proofpaper == null ? null : proofpaper,
//     "videodata": videodata == null ? null : videodata,
//     "device": device == null ? null : device,
//     "status": status == null ? null : status,
//     "level1": level1,
//     "level2": level2,
//     "remark": remark == null ? null : remark,
//     "created_at": createdAt == null ? null : createdAt.toIso8601String(),
//     "updated_at": updatedAt == null ? null : updatedAt.toIso8601String(),
//     "countryname": countryname == null ? null : countryname,
//   };
// }


// To parse this JSON data, do
//
//     final kycDetailData = kycDetailDataFromJson(jsonString);

// ignore_for_file: camel_case_types

import 'dart:convert';

KycDetailData kycDetailDataFromJson(String str) => KycDetailData.fromJson(json.decode(str));

String kycDetailDataToJson(KycDetailData data) => json.encode(data.toJson());

class KycDetailData {
  bool? status;
  String? response;
  kycResponse? message;

  KycDetailData({
    this.status,
    this.response,
    this.message,
  });

  factory KycDetailData.fromJson(Map<String, dynamic> json) => KycDetailData(
    status: json["status"],
    response: json["response"]?.toString(),
    message: json["message"] != null ? kycResponse.fromJson(json["message"] as Map<String, dynamic>) : null,
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response,
    "message": message?.toJson(),
  };
}

class kycResponse {
  int? kycId;
  int? uid;
  String? fname;
  String? lname;
  dynamic email;
  String? dob;
  String? city;
  dynamic country;
  String? address;
  String? proofOfAddress;
  String? idType;
  String? idNumber;
  String? idExp;
  dynamic proofofaddress;
  String? frontImg;
  String? backImg;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  kycResponse({
    this.kycId,
    this.uid,
    this.fname,
    this.lname,
    this.email,
    this.dob,
    this.city,
    this.country,
    this.address,
    this.proofOfAddress,
    this.idType,
    this.idNumber,
    this.idExp,
    this.proofofaddress,
    this.frontImg,
    this.backImg,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory kycResponse.fromJson(Map<String, dynamic> json) => kycResponse(
    kycId: json["kyc_id"],
    uid: json["uid"],
    fname: json["fname"]?.toString(),
    lname: json["lname"]?.toString(),
    email: json["email"],
    dob: json["dob"]?.toString(),
    city: json["city"]?.toString(),
    country: json["country"],
    address: json["address"]?.toString(),
    proofOfAddress: json["proof_of_address"]?.toString(),
    idType: json["id_type"]?.toString(),
    idNumber: json["id_number"]?.toString(),
    idExp: json["id_exp"]?.toString(),
    proofofaddress: json["proofofaddress"],
    frontImg: json["front_img"]?.toString(),
    backImg: json["back_img"]?.toString(),
    status: json["status"],
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"].toString()) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"].toString()) : null,
  );

  Map<String, dynamic> toJson() => {
    "kyc_id": kycId,
    "uid": uid,
    "fname": fname,
    "lname": lname,
    "email": email,
    "dob": dob,
    "city": city,
    "country": country,
    "address": address,
    "proof_of_address": proofOfAddress,
    "id_type": idType,
    "id_number": idNumber,
    "id_exp": idExp,
    "proofofaddress": proofofaddress,
    "front_img": frontImg,
    "back_img": backImg,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
