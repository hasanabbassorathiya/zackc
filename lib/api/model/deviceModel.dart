// To parse this JSON data, do
//
//     final deviceMan = deviceManFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

DeviceMan deviceManFromJson(String str) => DeviceMan.fromJson(json.decode(str));

String deviceManToJson(DeviceMan data) => json.encode(data.toJson());

class DeviceMan {
  bool? status;
  List<DeviceMangelist>? response;
  String? message;

  DeviceMan({
    this.status,
    this.response,
    this.message,
  });

  factory DeviceMan.fromJson(Map<String, dynamic> json) => DeviceMan(
    status: json["status"],
    response: json["response"] != null
        ? List<DeviceMangelist>.from((json["response"] as List).map((x) => DeviceMangelist.fromJson(x as Map<String, dynamic>)))
        : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response != null ? List<dynamic>.from(response!.map((x) => x.toJson())) : null,
    "message": message,
  };
}

class DeviceMangelist {
  String? dateTime;
  String? browser;
  String? platform;
  String? ipaddress;
  String? country;

  DeviceMangelist({
    this.dateTime,
    this.browser,
    this.platform,
    this.ipaddress,
    this.country,
  });

  factory DeviceMangelist.fromJson(Map<String, dynamic> json) => DeviceMangelist(
    dateTime: json["date_time"],
    browser: json["browser"],
    platform: json["platform"],
    ipaddress: json["ipaddress"],
    country: json["country"],
  );

  Map<String, dynamic> toJson() => {
    "date_time": dateTime,
    "browser": browser,
    "platform": platform,
    "ipaddress": ipaddress,
    "country": country,
  };
}
