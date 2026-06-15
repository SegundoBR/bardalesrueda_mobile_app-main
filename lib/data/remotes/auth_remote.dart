import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/entities/requests/login_request.dart';
import 'package:mobile_app/data/entities/responses/user/user_response.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';
import 'package:mobile_app/data/implements/auth_implement.dart';
import 'package:mobile_app/data/remotes/api_remote.dart';

class AuthRemote extends AuthImplement {
  @override
  Future<Either<DataException, UserResponse>> signIn({
    required LoginRequest request,
  }) async {
    return ApiRemote.safeApiCall<UserResponse>(
      url: 'account/auth/google/',
      method: HttpMethod.POST,
      body: request.toJson(),
      fromMap: UserResponse.fromJson,
    );
  }
}
