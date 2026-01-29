//
//
// import 'dart:convert';
//
// SupportListData supportListDataFromJson(String str) => SupportListData.fromJson(json.decode(str));
//
// String supportListDataToJson(SupportListData data) => json.encode(data.toJson());
//
// class SupportListData {
//   SupportListData({
//     this.success,
//     this.error,
//     this.message,
//     this.result,
//   });
//
//   bool success;
//   bool error;
//   String message;
//   Result result;
//
//   factory SupportListData.fromJson(Map<String, dynamic> json) => SupportListData(
//     success: json["success"] == null ? null : json["success"],
//     error: json["error"] == null ? null : json["error"],
//     message: json["message"] == null ? null : json["message"],
//     result: json["result"] == null ? null : Result.fromJson(json["result"]),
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
// class Result {
//   Result({
//     this.list,
//     this.count,
//   });
//
//   List<SupportListResult> list;
//   int count;
//
//   factory Result.fromJson(Map<String, dynamic> json) => Result(
//     list: json["list"] == null ? null : List<SupportListResult>.from(json["list"].map((x) => SupportListResult.fromJson(x))),
//     count: json["count"] == null ? null : json["count"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "list": list == null ? null : List<dynamic>.from(list.map((x) => x.toJson())),
//     "count": count == null ? null : count,
//   };
// }
//
// class SupportListResult {
//   SupportListResult({
//     this.id,
//     this.uid,
//     this.ticketId,
//     this.subject,
//     this.message,
//     this.status,
//     this.closedStatus,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   int id;
//   int uid;
//   String ticketId;
//   String subject;
//   String message;
//   int status;
//   int closedStatus;
//   DateTime createdAt;
//   DateTime updatedAt;
//
//   factory SupportListResult.fromJson(Map<String, dynamic> json) => SupportListResult(
//     id: json["id"] == null ? null : json["id"],
//     uid: json["uid"] == null ? null : json["uid"],
//     ticketId: json["ticket_id"] == null ? null : json["ticket_id"],
//     subject: json["subject"] == null ? null : json["subject"],
//     message: json["message"] == null ? null : json["message"],
//     status: json["status"] == null ? null : json["status"],
//     closedStatus: json["closed_status"] == null ? null : json["closed_status"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id == null ? null : id,
//     "uid": uid == null ? null : uid,
//     "ticket_id": ticketId == null ? null : ticketId,
//     "subject": subject == null ? null : subject,
//     "message": message == null ? null : message,
//     "status": status == null ? null : status,
//     "closed_status": closedStatus == null ? null : closedStatus,
//     "created_at": createdAt == null ? null : createdAt.toIso8601String(),
//     "updated_at": updatedAt == null ? null : updatedAt.toIso8601String(),
//   };
// }



// To parse this JSON data, do
//
//     final supportListData = supportListDataFromJson(jsonString);

import 'dart:convert';

SupportListData supportListDataFromJson(String str) => SupportListData.fromJson(json.decode(str));

String supportListDataToJson(SupportListData data) => json.encode(data.toJson());

class SupportListData {
  bool? status;
  Response? response;
  String? message;

  SupportListData({
    this.status,
    this.response,
    this.message,
  });

  factory SupportListData.fromJson(Map<String, dynamic> json) => SupportListData(
    status: json["status"],
    response: json["response"] != null ? Response.fromJson(json["response"] as Map<String, dynamic>) : null,
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "response": response?.toJson(),
    "message": message,
  };
}

class Response {
  List<SupportListResult>? supportList;

  Response({
    this.supportList,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
    supportList: json["supportList"] != null
        ? List<SupportListResult>.from((json["supportList"] as List).map((x) => SupportListResult.fromJson(x as Map<String, dynamic>)))
        : null,
  );

  Map<String, dynamic> toJson() => {
    "supportList": supportList != null ? List<dynamic>.from(supportList!.map((x) => x.toJson())) : null,
  };
}

class SupportListResult {
  String? ticketId;
  String? subject;
  String? message;
  String? status;
  String? dateTime;

  SupportListResult({
    this.ticketId,
    this.subject,
    this.message,
    this.status,
    this.dateTime,
  });

  factory SupportListResult.fromJson(Map<String, dynamic> json) => SupportListResult(
    ticketId: json["ticket_id"],
    subject: json["subject"],
    message: json["message"],
    status: json["status"],
    dateTime: json["date_time"],
  );

  Map<String, dynamic> toJson() => {
    "ticket_id": ticketId,
    "subject": subject,
    "message": message,
    "status": status,
    "date_time": dateTime,
  };
}
