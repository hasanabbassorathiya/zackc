// ignore_for_file: file_names

class CommonResponseOne {
  CommonResponseOne({
    this.status,
    this.response,
    this.message,
  });

  bool status;
  String response;
  String message;

  factory CommonResponseOne.fromJson(Map<String, dynamic> json) => CommonResponseOne(
    status: json["success"],
    response: json["response"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "result": response,
    "message": message,
  };
}