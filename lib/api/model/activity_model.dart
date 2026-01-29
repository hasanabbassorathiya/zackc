// To parse this JSON data, do
//
//     final activitylog = activitylogFromJson(jsonString);

import 'dart:convert';

Activitylog activitylogFromJson(String str) => Activitylog.fromJson(json.decode(str));

String activitylogToJson(Activitylog data) => json.encode(data.toJson());

class Activitylog {
  bool? status;
  List<ActResponse>? response;
  String? message;

  Activitylog({
    this.status,
    this.response,
    this.message,
  });

  factory Activitylog.fromJson(Map<String, dynamic> json) => Activitylog(
    status: json["status"],
    response: json["response"] == null
        ? []
        : List<ActResponse>.from(json["response"].map((x) => ActResponse.fromJson(x as Map<String, dynamic>))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response == null ? [] : List<dynamic>.from(response!.map((x) => x.toJson())),
    "message": message,
  };
}

class ActResponse {
  String? dateTime;
  String? loginType;
  String? loginIp;
  dynamic location;

  ActResponse({
    this.dateTime,
    this.loginType,
    this.loginIp,
    this.location,
  });

  factory ActResponse.fromJson(Map<String, dynamic> json) => ActResponse(
    dateTime: json["date_time"]?.toString(),
    loginType: json["login_type"]?.toString(),
    loginIp: json["login_ip"]?.toString(),
    location: json["location"],
  );

  Map<String, dynamic> toJson() => {
    "date_time": dateTime,
    "login_type": loginType,
    "login_ip": loginIp,
    "location": location,
  };
}
