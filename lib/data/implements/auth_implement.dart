import 'package:dartz/dartz.dart';

import '../entities/requests/login_request.dart';
import '../entities/responses/user/user_response.dart';
import '../exceptions/data_exception.dart';

abstract class AuthImplement {
  Future<Either<DataException, UserResponse>> signIn({
    required LoginRequest request,
  });
}
