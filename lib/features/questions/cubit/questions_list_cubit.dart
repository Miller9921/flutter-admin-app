import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/question_repository.dart';
import '../../../domain/entities/question.dart';
import 'questions_list_state.dart';

class QuestionsListCubit extends Cubit<QuestionsListState> {
  final QuestionRepository repository;

  QuestionsListCubit(this.repository) : super(const QuestionsListState());

  Future<void> loadQuestions() async {
    emit(state.copyWith(status: QuestionsListStatus.loading));

    final result = await repository.getQuestions(
      searchQuery: state.searchQuery,
      typeFilter: state.typeFilter,
      difficultyFilter: state.difficultyFilter,
    );

    result.fold(
      (error) => emit(state.copyWith(
        status: QuestionsListStatus.error,
        errorMessage: error,
      )),
      (questions) => emit(state.copyWith(
        status: QuestionsListStatus.success,
        questions: questions,
      )),
    );
  }

  void setSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
    loadQuestions();
  }

  void setTypeFilter(QuestionType? type) {
    emit(state.copyWith(typeFilter: type));
    loadQuestions();
  }

  void setDifficultyFilter(Difficulty? difficulty) {
    emit(state.copyWith(difficultyFilter: difficulty));
    loadQuestions();
  }

  Future<void> deleteQuestion(String id) async {
    final result = await repository.deleteQuestion(id);
    result.fold(
      (error) => emit(state.copyWith(
        status: QuestionsListStatus.error,
        errorMessage: error,
      )),
      (_) => loadQuestions(),
    );
  }
}
