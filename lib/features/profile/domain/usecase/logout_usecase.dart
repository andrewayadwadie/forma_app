import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../repositories/base_profile_repository.dart';

@injectable
class LogoutUsecase extends BaseUseCase<void, NoParams> {
  final BaseProfileRepository repository;
  LogoutUsecase({required this.repository});
  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return repository.logout(params);
  }
}
