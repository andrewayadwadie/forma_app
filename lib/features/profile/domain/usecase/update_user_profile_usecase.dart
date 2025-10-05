import 'dart:io';

import 'package:dartz/dartz.dart';
import '../../../auth/data/models/user-model/user_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../repositories/base_profile_repository.dart';

@injectable
class UpdateUserProfileUsecase
    extends BaseUseCase<UserModel, UpdateProfileParams> {
  final BaseProfileRepository repository;
  UpdateUserProfileUsecase({required this.repository});
  @override
  Future<Either<Failure, UserModel>> call(UpdateProfileParams params) async {
    return repository.updateUserProfile(params);
  }
}

class UpdateProfileParams {
  String? userId;
  final String? name;
  final String? phone;
  final String? email;
  final String? fcmToken;
  final String? birthDate;
  final File? image;
  UpdateProfileParams(
      {this.userId,
      this.name,
      this.phone,
      this.email,
      this.fcmToken,
      this.birthDate,
      this.image});
}
