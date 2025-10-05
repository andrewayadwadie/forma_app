import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/question-model/question_model.dart';
import '../repositories/base_forma_repository.dart';

@injectable
class GetQuestionsUseCase
    extends BaseUseCase<List<QuestionModel>, GetQuestionsParams> {
  final BaseFormaRepository repository;
  GetQuestionsUseCase({required this.repository});
  @override
  Future<Either<Failure, List<QuestionModel>>> call(
      GetQuestionsParams params) async {
    return await repository.getQuestionsList(params);
  }
}

class GetQuestionsParams extends Equatable {
  const GetQuestionsParams();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}
