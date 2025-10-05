import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/extentions/exception_extentions.dart';
import '../datasources/base_auth_datasource.dart';
import '../models/user-model/user_model.dart';
import '../../domain/usecase/login_usecase.dart';
import '../../domain/usecase/register_usecase.dart';
import '../../domain/usecase/send_otp_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/token_handler.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../core/storage/storage_keys.dart';
import '../../domain/repositories/base_auth_repository.dart';

@Injectable(as: BaseAuthRepository)
class AuthRepositoryImpl implements BaseAuthRepository {
  final BaseAuthDataSource _dataSource;
  final SecureStorage _storage;
  AuthRepositoryImpl(this._dataSource, this._storage);
  @override
  Future<Either<Failure, String>> sendOtpCode(SendOtpParams params) async {
    try {
      final responseModel = await _dataSource.sendOtp(params);

      return Right(responseModel['id']);
    } on Exception catch (e) {
      return e.handleException<String>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> register(RegisterParams params) async {
    try {
      final responseModel = await _dataSource.register(params);
      UserModel userModel = UserModel.fromJson(responseModel);
      saveUserLocal(userModel);
      return Right(userModel);
    } on Exception catch (e) {
      return e.handleException<UserModel>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> login(LoginParams params) async {
    try {
      final responseModel = await _dataSource.login(params);
      UserModel userModel = UserModel.fromJson(responseModel);
      saveUserLocal(userModel);
      return Right(userModel);
    } on Exception catch (e) {
      return e.handleException<UserModel>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  saveUserLocal(UserModel userModel) async {
    if (userModel.token != null) TokenHandler.setUserToken(userModel.token!);
    if (userModel.id != null) {
      _storage.setValue(StorageKeys.userId, userModel.id!);
    }
  }
}
