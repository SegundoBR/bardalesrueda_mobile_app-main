import 'package:dartz/dartz.dart';

import '../../data/exceptions/data_exception.dart';
import '../exceptions/domain_exception.dart';

class ApiRepository {
  static Future<Either<DomainException, T>> execute<R, T>({
    required Future<Either<DataException, R>> Function() remoteCall,
    required Future<T> Function(R data) mapper,
  }) async {
    final result = await remoteCall();

    return result.fold(
      (error) async {
        return Left(DomainException.fromDataException(error));
      },
      (data) async {
        return Right(await mapper(data));
      },
    );
  }
}
