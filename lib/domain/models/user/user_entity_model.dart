import '../../../data/entities/responses/user/user_entity_response.dart';

class UserEntityModel {
  final String firstName;
  final String lastName;
  final String email;

  UserEntityModel({
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  factory UserEntityModel.fromMap(UserEntityResponse response) {
    return UserEntityModel(
      firstName: response.firstName,
      lastName: response.lastName,
      email: response.email,
    );
  }
}
