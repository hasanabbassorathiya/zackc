class UpdateProfile {
  final bool success;
  final dynamic result;
  final String message;

  UpdateProfile({this.success, this.result, this.message});

  factory UpdateProfile.fromJson(Map<String, dynamic> json) {
    return UpdateProfile(
      success: json['success'],
      result: json['result'],
      message: json['message'],
    );
  }
}

class UpdateProfileResponse {
  final String imgUrl;

  UpdateProfileResponse({this.imgUrl});

  factory UpdateProfileResponse.fromJson(Map<String, dynamic> json) {
    return UpdateProfileResponse(
      imgUrl: json['img_url'],
    );
  }
}
