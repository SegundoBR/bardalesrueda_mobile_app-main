import '../../../data/entities/responses/user/user_response.dart';
import 'user_entity_model.dart';

class UserModel {
  final UserEntityModel? user;

  UserModel({this.user});

  factory UserModel.fromJson(UserResponse response) {
    return UserModel(
      user: response.user != null
          ? UserEntityModel.fromMap(response.user!)
          : null,
    );
  }
}
