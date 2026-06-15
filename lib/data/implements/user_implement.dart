import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/entities/responses/user/user_response.dart';

import '../exceptions/data_exception.dart';

abstract class UserImplement {
  Future<Either<DataException, UserResponse>> getProfile();
}
