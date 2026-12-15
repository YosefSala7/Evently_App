class SignUpRequest {
  String name;
  String email;
  String password;
  SignUpRequest({
    required this.email,
    required this.password,
    required this.name,
  });
}

class SignInRequest {
  String email;
  String password;
  SignInRequest({required this.email, required this.password});
}
