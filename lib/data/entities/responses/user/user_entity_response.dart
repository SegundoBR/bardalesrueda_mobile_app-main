class UserEntityResponse {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String photoUrl;

  UserEntityResponse({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.photoUrl,
  });

  factory UserEntityResponse.fromJson(Map<String, dynamic> json) {
    return UserEntityResponse(
      id: json['id'] ?? '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      photoUrl: json['photo_url'] ?? '',
    );
  }
}
