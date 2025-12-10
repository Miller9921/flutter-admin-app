import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/question_repository.dart';
import '../../../domain/entities/question.dart';
import 'question_editor_state.dart';

class QuestionEditorCubit extends Cubit<QuestionEditorState> {
  final QuestionRepository repository;

  QuestionEditorCubit(this.repository) : super(const QuestionEditorState());

  void initializeNewQuestion(QuestionType type) {
    final newQuestion = Question(
      id: '',
      statement: '',
      type: type,
      difficulty: Difficulty.medium,
      tags: [],
      options: type == QuestionType.trueFalse
          ? [
              // Note: text values are placeholders; UI should display localized 'true'/'false'
              const AnswerOption(
                id: '1',
                text: 'true',
                isCorrect: false,
              ),
              const AnswerOption(
                id: '2',
                text: 'false',
                isCorrect: false,
              ),
            ]
          : [],
      matchingPairs: [],
      pointValue: 1,
      allowMultipleAnswers: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    emit(state.copyWith(
      question: newQuestion,
      isEditMode: false,
      status: QuestionEditorStatus.initial,
    ));
  }

  Future<void> loadQuestion(String id) async {
    emit(state.copyWith(status: QuestionEditorStatus.loading));
    final result = await repository.getQuestionById(id);
    result.fold(
      (error) => emit(state.copyWith(
        status: QuestionEditorStatus.error,
        errorMessage: error,
      )),
      (question) => emit(state.copyWith(
        status: QuestionEditorStatus.success,
        question: question,
        isEditMode: true,
      )),
    );
  }

  void updateQuestion(Question question) {
    emit(state.copyWith(question: question));
  }

  Future<void> saveQuestion() async {
    if (state.question == null) return;

    emit(state.copyWith(status: QuestionEditorStatus.loading));

    final result = state.isEditMode
        ? await repository.updateQuestion(state.question!)
        : await repository.createQuestion(state.question!);

    result.fold(
      (error) => emit(state.copyWith(
        status: QuestionEditorStatus.error,
        errorMessage: error,
      )),
      (question) => emit(state.copyWith(
        status: QuestionEditorStatus.success,
        question: question,
      )),
    );
  }
}
