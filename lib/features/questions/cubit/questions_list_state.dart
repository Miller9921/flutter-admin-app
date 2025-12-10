import 'package:equatable/equatable.dart';
import '../../../domain/entities/question.dart';

enum QuestionsListStatus {
  initial,
  loading,
  success,
  error,
}

class QuestionsListState extends Equatable {
  final QuestionsListStatus status;
  final List<Question> questions;
  final String? searchQuery;
  final QuestionType? typeFilter;
  final Difficulty? difficultyFilter;
  final String? errorMessage;

  const QuestionsListState({
    this.status = QuestionsListStatus.initial,
    this.questions = const [],
    this.searchQuery,
    this.typeFilter,
    this.difficultyFilter,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [
        status,
        questions,
        searchQuery,
        typeFilter,
        difficultyFilter,
        errorMessage,
      ];

  QuestionsListState copyWith({
    QuestionsListStatus? status,
    List<Question>? questions,
    String? searchQuery,
    QuestionType? typeFilter,
    Difficulty? difficultyFilter,
    String? errorMessage,
  }) {
    return QuestionsListState(
      status: status ?? this.status,
      questions: questions ?? this.questions,
      searchQuery: searchQuery ?? this.searchQuery,
      typeFilter: typeFilter ?? this.typeFilter,
      difficultyFilter: difficultyFilter ?? this.difficultyFilter,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
