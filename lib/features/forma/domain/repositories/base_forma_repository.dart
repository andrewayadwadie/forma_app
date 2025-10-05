import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';

import '../../data/models/program-model/program_model.dart';
import '../../data/models/question-model/question_model.dart';
import '../usecase/get_questions_usecase.dart';
import '../usecase/get_recommended_program_usecase.dart';

abstract class BaseFormaRepository {
  Future<Either<Failure, List<ProgramModel>>> getFormaProgramsList(
      NoParams params);
  Future<Either<Failure, List<QuestionModel>>> getQuestionsList(
      GetQuestionsParams params);

  Future<Either<Failure, ProgramModel>> getRecomanededProgram(
      GetRecommendedProgramParams params);
}
