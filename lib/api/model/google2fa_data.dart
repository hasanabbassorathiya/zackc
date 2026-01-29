// ignore_for_file: non_constant_identifier_names

class Google2Fa {
  Google2Fa({
    this.success,
    this.result,
    this.message,
  });

  bool success;
  GoogleResult result;
  String message;

  factory Google2Fa.fromJson(Map<String, dynamic> json) => Google2Fa(
    success: json["success"],
    result: json["result"]==null|| json["result"]=="" || json["result"]=="null"?GoogleResult():GoogleResult.fromJson(json["result"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "result": result.toJson(),
    "message": message,
  };
}

class GoogleResult {
  GoogleResult({
    this.secret,
    this.qr_image,
  });
  String secret;
  String qr_image;
  factory GoogleResult.fromJson(Map<String, dynamic> json) => GoogleResult(
    secret: json["secret"],
    qr_image: json["qr_image"],
  );
  Map<String, dynamic> toJson() => {
    "secret": secret,
    "qr_image": qr_image,
  };

}