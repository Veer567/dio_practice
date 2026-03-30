class LoginRequest {
  final String username;
  final String password;

  const LoginRequest({
    required this.username,
    required this.password,

  });

  // Converts to JSON for POST body
  Map<String, dynamic> toJson() => {
    'username': username,
    'password': password,
  };
}