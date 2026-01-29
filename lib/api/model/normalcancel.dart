// To parse this JSON data, do
//
//     final normalcancel = normalcancelFromJson(jsonString);

import 'dart:convert';

Normalcancel normalcancelFromJson(String str) => Normalcancel.fromJson(json.decode(str));

String normalcancelToJson(Normalcancel data) => json.encode(data.toJson());

class Normalcancel {
  bool status;
  String response;
  String message;

  Normalcancel({
    this.status,
    this.response,
    this.message,
  });

  factory Normalcancel.fromJson(Map<String, dynamic> json) => Normalcancel(
    status: json["status"],
    response: json["response"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response,
    "message": message,
  };
}
