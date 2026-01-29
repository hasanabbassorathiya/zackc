// To parse this JSON data, do
//
//     final supportCreateData = supportCreateDataFromJson(jsonString);

// ignore_for_file: prefer_null_aware_operators

import 'dart:convert';

SupportCreateData supportCreateDataFromJson(String str) => SupportCreateData.fromJson(json.decode(str));

String supportCreateDataToJson(SupportCreateData data) => json.encode(data.toJson());

class SupportCreateData {
  SupportCreateData({
    this.success,
    this.error,
    this.message,
    this.result,
  });

  bool? success;
  bool? error;
  String? message;
  SupportResponse? result;

  factory SupportCreateData.fromJson(Map<String, dynamic> json) => SupportCreateData(
    success: json["success"],
    error: json["error"],
    message: json["message"]?.toString(),
    result: json["result"] != null ? SupportResponse.fromJson(json["result"] as Map<String, dynamic>) : null,
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "error": error,
    "message": message,
    "result": result?.toJson(),
  };
}

class SupportResponse {
  SupportResponse({
    this.uid,
    this.ticketid,
    this.message,
    this.reply,
    this.userStatus,
    this.adminStatus,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  int? uid;
  String? ticketid;
  String? message;
  dynamic reply;
  int? userStatus;
  int? adminStatus;
  DateTime? updatedAt;
  DateTime? createdAt;
  int? id;

  factory SupportResponse.fromJson(Map<String, dynamic> json) => SupportResponse(
    uid: json["uid"],
    ticketid: json["ticketid"]?.toString(),
    message: json["message"]?.toString(),
    reply: json["reply"],
    userStatus: json["user_status"],
    adminStatus: json["admin_status"],
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"].toString()) : null,
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"].toString()) : null,
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "uid": uid,
    "ticketid": ticketid,
    "message": message,
    "reply": reply,
    "user_status": userStatus,
    "admin_status": adminStatus,
    "updated_at": updatedAt?.toIso8601String(),
    "created_at": createdAt?.toIso8601String(),
    "id": id,
  };
}
