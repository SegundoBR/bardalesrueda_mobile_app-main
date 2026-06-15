import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/entities/responses/user/user_response.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';
import 'package:mobile_app/data/implements/user_implement.dart';

import '../api/end_points_constants.dart';
import 'api_remote.dart';

class UserRemote extends UserImplement {
  @override
  Future<Either<DataException, UserResponse>> getProfile() async {
    return ApiRemote.safeApiCall<UserResponse>(
      url: EndPointsConstants.userProfile,
      method: HttpMethod.GET,
      fromMap: UserResponse.fromJson,
    );
  }
}
