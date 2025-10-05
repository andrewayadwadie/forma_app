import 'dart:developer';

import 'package:dartz/dartz.dart';

import '../errors/exception.dart';
import '../errors/failure.dart';

extension ExceptionHandler on Exception {
  Either<Failure, T> handleException<T>() {
    if (this is ServerException) {
      return Left(ServerFailure(message: (this as ServerException).msg ?? ""));
    } else if (this is UnAuthorizeException) {
      return Left(UnauthorizedFailure(
          message: (this as UnAuthorizeException).msg ?? ""));
    } else if (this is UnprocessableContent) {
      log("message ${(this as UnprocessableContent).msg}");
      return Left(UnprocessableContentFailure(
          message: (this as UnprocessableContent).msg ?? ""));
    } else if (this is NotFoundException) {
      return Left(
          NotFoundFailure(message: (this as NotFoundException).msg ?? ""));
    } else if (this is ConnectivityException) {
      return Left(
          TimeoutFailure(message: (this as ConnectivityException).msg ?? ""));
    } else if (this is AppException) {
      return Left(Failure(message: (this as AppException).msg ?? ""));
    } else {
      return Left(Failure(message: toString()));
    }
  }
}
