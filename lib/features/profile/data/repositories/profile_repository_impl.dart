import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/extentions/exception_extentions.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../core/storage/storage_keys.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../../auth/data/models/user-model/user_model.dart';
import '../datasources/base_profile_datasource.dart';
import '../../domain/usecase/update_user_profile_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/token_handler.dart';
import '../../domain/repositories/base_profile_repository.dart';

@Injectable(as: BaseProfileRepository)
class ProfileRepositoryImpl implements BaseProfileRepository {
  final BaseProfileDataSource _dataSource;
  final SecureStorage _secureStorage;
  ProfileRepositoryImpl(this._dataSource, this._secureStorage);

  @override
  Future<Either<Failure, UserModel>> getUserProfile(NoParams params) async {
    try {
      String? id = await _secureStorage.getValue(StorageKeys.userId);
      if (id == null) {
        throw UnimplementedError();
      } else {
        final responseModel = await _dataSource.getUserProfile(id);

        return Right(UserModel.fromJson(responseModel));
      }
    } on Exception catch (e) {
      return e.handleException<UserModel>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout(NoParams params) async {
    try {
      await _dataSource.logout();
      TokenHandler.clearToken();
      _secureStorage.deleteValue(StorageKeys.userId);
      return Right(null);
    } on Exception catch (e) {
      return e.handleException<UserModel>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateUserProfile(
      UpdateProfileParams params) async {
    try {
      String? id = await _secureStorage.getValue(StorageKeys.userId);
      if (id == null) {
        throw UnimplementedError();
      } else {
        params.userId = id;
        final responseModel = await _dataSource.updateUserProfile(params);

        return Right(UserModel.fromJson(responseModel));
      }
    } on Exception catch (e) {
      return e.handleException<UserModel>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
