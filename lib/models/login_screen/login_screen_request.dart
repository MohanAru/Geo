class VerifyLoginRequest {
  String email;
  String password;

  VerifyLoginRequest({
    required this.email,
    required this.password,
  });

  factory VerifyLoginRequest.fromJson(Map<String, dynamic> json) =>
      VerifyLoginRequest(
        email: json["emailId"],
        password: json["password"],
      );

  Map<String, dynamic> toJson() => {
    "emailId": email,
    "password": password,
  };
}
