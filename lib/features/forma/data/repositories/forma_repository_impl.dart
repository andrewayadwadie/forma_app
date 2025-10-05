import 'package:dartz/dartz.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/extentions/exception_extentions.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../models/program-model/program_model.dart';
import '../models/question-model/question_model.dart';
import '../../domain/usecase/get_questions_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/base_forma_repository.dart';
import '../../domain/usecase/get_recommended_program_usecase.dart';
import '../datasources/base_forma_datasource.dart';

@Injectable(as: BaseFormaRepository)
class FormaRepositoryImpl implements BaseFormaRepository {
  final BaseFormaDataSource _dataSource;
  FormaRepositoryImpl(this._dataSource);
  @override
  Future<Either<Failure, List<QuestionModel>>> getQuestionsList(
      GetQuestionsParams params) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(questions);
  }

  @override
  Future<Either<Failure, List<ProgramModel>>> getFormaProgramsList(
      NoParams parms) async {
    try {
      final responseList = await _dataSource.getFormaProgramsList();
      List<ProgramModel> programs = responseList.map<ProgramModel>((e) {
        return ProgramModel.fromJson(e);
      }).toList();
      return Right(programs);
    } on Exception catch (e) {
      rethrow;
      return e.handleException<List<ProgramModel>>();
    } catch (e) {
      rethrow;
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProgramModel>> getRecomanededProgram(
      GetRecommendedProgramParams params) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(programs[2]);
  }
}

List<ProgramModel> get programs => [
      ProgramModel(
        id: "1",
        name: "Beach\n Body Blitz.",
        image: AppTestImages.maskOne,
        description: "Full body strength",
        numberOfWeeks: 2,
      ),
      ProgramModel(
        id: "2",
        name: "Dance Fit\nFiesta",
        image: AppTestImages.masktwo,
        description: "Full body strength",
        numberOfWeeks: 2,
      ),
      ProgramModel(
        id: "3",
        image: AppTestImages.maskOne,
        name: "Beach\n Body Blitz.",
        numberOfWeeks: 2,
        description: "Full body strength",
      ),
    ];

List<QuestionModel> get questions {
  return [
    QuestionModel(
        id: 1,
        questionText: "Which one of your bla bla bla do you fav?",
        questiondesc:
            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum.",
        choices: [
          ChoiceModel(id: 1, answerText: "Answer 1"),
          ChoiceModel(id: 2, answerText: "Answer 2"),
          ChoiceModel(id: 3, answerText: "Answer 3"),
        ]),
    QuestionModel(
        id: 2,
        questiondesc:
            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum.",
        questionText: "Which one of your bla bla bla do you fav?",
        choices: [
          ChoiceModel(id: 1, answerText: "Answer 1"),
          ChoiceModel(id: 2, answerText: "Answer 2"),
          ChoiceModel(id: 3, answerText: "Answer 3"),
        ]),
    QuestionModel(
        id: 3,
        questiondesc:
            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum.",
        questionText: "Which one of your bla bla bla do you fav?",
        choices: [
          ChoiceModel(id: 1, answerText: "Answer 1"),
          ChoiceModel(id: 2, answerText: "Answer 2"),
          ChoiceModel(id: 3, answerText: "Answer 3"),
        ]),
    QuestionModel(
        id: 4,
        questionText: "Which one of your bla bla bla do you fav?",
        choices: [
          ChoiceModel(id: 1, answerText: "Answer 1"),
          ChoiceModel(id: 2, answerText: "Answer 2"),
          ChoiceModel(id: 3, answerText: "Answer 3"),
        ]),
  ];
}
