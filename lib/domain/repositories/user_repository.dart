import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/remotes/user_remote.dart';

import '../exceptions/domain_exception.dart';
import '../models/user/user_model.dart';
import 'api_repository.dart';

class UserRepository {
  final _remote = UserRemote();

  Future<Either<DomainException, UserModel>> getProfile({
    bool isOwner = false,
  }) async {
    return ApiRepository.execute(
      remoteCall: () => _remote.getProfile(),
      mapper: (data) async => UserModel.fromJson(data),
    );
  }
}
