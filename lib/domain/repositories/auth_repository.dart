import 'package:dartz/dartz.dart';

import '../../data/entities/requests/login_request.dart';
import '../../data/remotes/auth_remote.dart';
import '../../data/repositories/token_repository.dart';
import '../exceptions/domain_exception.dart';
import 'api_repository.dart';

class AuthRepository {
  final _remote = AuthRemote();
  final _tokenRepository = TokenRepository();

  Future<Either<DomainException, bool>> loginWithGoogle({
    required String idToken,
  }) async {
    return ApiRepository.execute(
      remoteCall: () => _remote.signIn(request: LoginRequest(idToken: idToken)),
      mapper: (data) async {
        if (data.accessToken.isNotEmpty) {
          await _tokenRepository.setAccessToken(data.accessToken);
        }
        if (data.refreshToken.isNotEmpty) {
          await _tokenRepository.setRefreshToken(data.refreshToken);
        }
        return true;
      },
    );
  }
}
