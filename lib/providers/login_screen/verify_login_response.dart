


class VerifyLoginResponse {
  String tenantId;
  String userType;
  String token;

  VerifyLoginResponse({
    required this.tenantId,
    required this.userType,
    required this.token,
  });

  factory VerifyLoginResponse.fromJson(Map<String, dynamic> json) => VerifyLoginResponse(
    tenantId: json["tenantId"],
    userType: json["userType"],
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "tenantId": tenantId,
    "userType": userType,
    "token": token,
  };
}

