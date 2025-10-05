import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '/core/errors/failure.dart';

abstract class BaseUseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

class NoParams extends Equatable {
  const NoParams();
  @override
  List<Object> get props => [];
}

class BaseRemoveItemParam extends Equatable {
  final int id;
  const BaseRemoveItemParam(this.id);
  @override
  List<Object> get props => [id];
}

class BaseAddItemParam<T> {
  final T item;
  BaseAddItemParam(this.item);
}

class BaseShowItemParam {
  final String id;
  BaseShowItemParam(this.id);
}

class BasePagedParams extends Equatable {
  final int pageIndex;

  static int pageSize = 10;
  const BasePagedParams({required this.pageIndex});

  @override
  List<Object?> get props => [pageIndex, pageSize];

  Map<String, dynamic> toJson() {
    return {
      "pagedSearch": {
        "pageIndex": pageIndex,
        "pageSize": pageSize,
      }
    };
  }
}
