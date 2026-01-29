/*
//
//
// import 'dart:convert';
//
// GoogleTfa googleTfaFromJson(String str) => GoogleTfa.fromJson(json.decode(str));
//
// String googleTfaToJson(GoogleTfa data) => json.encode(data.toJson());
//
// class GoogleTfa {
//   GoogleTfa({
//     this.success,
//     this.error,
//     this.message,
//     this.result,
//   });
//
//   bool success;
//   bool error;
//   String message;
//   GoogleResult result;
//
//   factory GoogleTfa.fromJson(Map<String, dynamic> json) => GoogleTfa(
//     success: json["success"] == null ? null : json["success"],
//     error: json["error"] == null ? null : json["error"],
//     message: json["message"] == null ? null : json["message"],
//     result: json["result"] == null ? null : GoogleResult.fromJson(json["result"]),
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
// class GoogleResult {
//   GoogleResult({
//     this.image,
//     this.secret,
//     this.verify,
//   });
//
//   String image;
//   String secret;
//   int verify;
//
//   factory GoogleResult.fromJson(Map<String, dynamic> json) => GoogleResult(
//     image: json["image"] == null ? null : json["image"],
//     secret: json["secret"] == null ? null : json["secret"],
//     verify: json["verify"] == null ? null : json["verify"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "image": image == null ? null : image,
//     "secret": secret == null ? null : secret,
//     "verify": verify == null ? null : verify,
//   };
// }


// To parse this JSON data, do
//
//     final googleTfa = googleTfaFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

GoogleTfa googleTfaFromJson(String str) => GoogleTfa.fromJson(json.decode(str));

String googleTfaToJson(GoogleTfa data) => json.encode(data.toJson());

class GoogleTfa {
  bool status;
  Response response;
  String message;

  GoogleTfa({
    this.status,
    this.response,
    this.message,
  });

  factory GoogleTfa.fromJson(Map<String, dynamic> json) => GoogleTfa(
    status: json["status"],
    response:json["status"] == true ? Response.fromJson(json["response"]) : null,
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response.toJson(),
    "message": message,
  };
}

class Response {
  dynamic secretKey;
  dynamic qrImg;
  dynamic recoveryCode;
  dynamic google2FaStatus;

  Response({
    this.secretKey,
    this.qrImg,
    this.recoveryCode,
    this.google2FaStatus,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    secretKey: json["secret_key"],
    qrImg: json["qr_img"],
    recoveryCode: json["recovery_code"],
    google2FaStatus: json["google2fa_status"],
  );

  Map<String, dynamic> toJson() => {
    "secret_key": secretKey,
    "qr_img": qrImg,
    "recovery_code": recoveryCode,
    "google2fa_status": google2FaStatus,
  };
}
*/

// To parse this JSON data, do
//
//     final googleTfa = googleTfaFromJson(jsonString);

import 'dart:convert';

GoogleTfa googleTfaFromJson(String str) => GoogleTfa.fromJson(json.decode(str));

String googleTfaToJson(GoogleTfa data) => json.encode(data.toJson());

class GoogleTfa {
  bool? status;
  Response? response;
  String? message;

  GoogleTfa({
    this.status,
    this.response,
    this.message,
  });

  factory GoogleTfa.fromJson(Map<String, dynamic> json) => GoogleTfa(
    status: json["status"],
    response: json["status"] == true && json["response"] != null
        ? Response.fromJson(json["response"] is Map ? json["response"] as Map<String, dynamic> : {})
        : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class Response {
  dynamic secretKey;
  dynamic qrImg;
  dynamic recoveryCode;
  dynamic recoveryCodeStatus;
  dynamic google2FaStatus;

  Response({
    this.secretKey,
    this.qrImg,
    this.recoveryCode,
    this.recoveryCodeStatus,
    this.google2FaStatus,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    secretKey: json["secret_key"],
    qrImg: json["qr_img"],
    recoveryCode: json["recovery_code"],
    recoveryCodeStatus: json["recovery_code_status"],
    google2FaStatus: json["google2fa_status"],
  );

  Map<String, dynamic> toJson() => {
    "secret_key": secretKey,
    "qr_img": qrImg,
    "recovery_code": recoveryCode,
    "recovery_code_status": recoveryCodeStatus,
    "google2fa_status": google2FaStatus,
  };
}
