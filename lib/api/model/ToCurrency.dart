//
//
// import 'dart:convert';
//
// Tocurrencyy tocurrencyyFromJson(String str) => Tocurrencyy.fromJson(json.decode(str));
//
// String tocurrencyyToJson(Tocurrencyy data) => json.encode(data.toJson());
//
// class Tocurrencyy {
//   bool status;
//   List<curlist> response;
//   String message;
//
//   Tocurrencyy({
//     this.status,
//     this.response,
//     this.message,
//   });
//
//   factory Tocurrencyy.fromJson(Map<String, dynamic> json) => Tocurrencyy(
//     status: json["status"],
//     response: List<curlist>.from(json["response"].map((x) => curlist.fromJson(x))),
//     message: json["message"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "response": List<dynamic>.from(response.map((x) => x.toJson())),
//     "message": message,
//   };
// }
//
// class curlist {
//   String scalar;
//
//   curlist({
//     this.scalar,
//   });
//
//   factory curlist.fromJson(Map<String, dynamic> json) => curlist(
//     scalar: json["scalar"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "scalar": scalar,
//   };
// }



// To parse this JSON data, do
//
//     final tocurrencyy = tocurrencyyFromJson(jsonString);

import 'dart:convert';

Tocurrencyy tocurrencyyFromJson(String str) => Tocurrencyy.fromJson(json.decode(str));

String tocurrencyyToJson(Tocurrencyy data) => json.encode(data.toJson());

class Tocurrencyy {
  bool? status;
  List<curlist> response;
  String? message;

  Tocurrencyy({
    this.status,
    this.response = const [],
    this.message,
  });

  factory Tocurrencyy.fromJson(Map<String, dynamic> json) => Tocurrencyy(
    status: json["status"],
    response: json["response"] == null
        ? []
        : List<curlist>.from(json["response"].map((x) => curlist.fromJson(x as Map<String, dynamic>))),
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": List<dynamic>.from(response.map((x) => x.toJson())),
    "message": message,
  };
}

class curlist {
  String? convertToken;
  String? imgeUrl;

  curlist({
    this.convertToken,
    this.imgeUrl,
  });

  factory curlist.fromJson(Map<String, dynamic> json) => curlist(
    convertToken: json["convert_token"]?.toString(),
    imgeUrl: json["imge_url"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "convert_token": convertToken,
    "imge_url": imgeUrl,
  };
}
