
//
//
// import 'dart:convert';
//
// class KycStepOne {
//   KycStepOne({
//     this.success,
//     this.result,
//     this.message,
//   });
//
//   bool success;
//   Result result;
//   String message;
//
//   factory KycStepOne.fromRawJson(String str) => KycStepOne.fromJson(json.decode(str));
//
//   String toRawJson() => json.encode(toJson());
//
//   factory KycStepOne.fromJson(Map<String, dynamic> json) => KycStepOne(
//     success: json["success"] == null ? null : json["success"],
//     result: json["result"] == null ? null : Result.fromJson(json["result"]),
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
// class Result {
//   Result({
//     this.kycId,
//   });
//
//   int kycId;
//
//   factory Result.fromRawJson(String str) => Result.fromJson(json.decode(str));
//
//   String toRawJson() => json.encode(toJson());
//
//   factory Result.fromJson(Map<String, dynamic> json) => Result(
//     kycId: json["kyc_id"] == null ? null : json["kyc_id"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "kyc_id": kycId == null ? null : kycId,
//   };
// }


// To parse this JSON data, do
//
//     final kycStepOne = kycStepOneFromJson(jsonString);

// ignore_for_file: file_names, prefer_null_aware_operators

import 'dart:convert';

KycStepOne kycStepOneFromJson(String str) => KycStepOne.fromJson(json.decode(str));

String kycStepOneToJson(KycStepOne data) => json.encode(data.toJson());

class KycStepOne {
  KycStepOne({
    this.success,
    this.result,
    this.message,
  });

  bool success;
  Result result;
  String message;

  factory KycStepOne.fromJson(Map<String, dynamic> json) => KycStepOne(
    success: json["success"],
    result: json["result"] == null ? null : Result.fromJson(json["result"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "result": result == null ? null : result.toJson(),
    "message": message,
  };
}

class Result {
  Result({
    this.id,
  });

  int id;

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
  };
}
