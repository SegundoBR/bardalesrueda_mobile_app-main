import 'user_entity_response.dart';

class UserResponse {
  final String accessToken;
  final String refreshToken;
  final UserEntityResponse? user;

  UserResponse({
    required this.accessToken,
    required this.refreshToken,
    this.user,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      accessToken: (json['access_token'] ?? '') as String,
      refreshToken: (json['refresh_token'] ?? '') as String,
      user: json['user'] != null
          ? UserEntityResponse.fromJson(json['user'])
          : null,
    );
  }
}
