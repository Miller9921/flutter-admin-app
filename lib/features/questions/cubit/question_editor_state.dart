import 'package:equatable/equatable.dart';
import '../../../domain/entities/question.dart';

enum QuestionEditorStatus {
  initial,
  loading,
  success,
  error,
}

class QuestionEditorState extends Equatable {
  final QuestionEditorStatus status;
  final Question? question;
  final String? errorMessage;
  final bool isEditMode;

  const QuestionEditorState({
    this.status = QuestionEditorStatus.initial,
    this.question,
    this.errorMessage,
    this.isEditMode = false,
  });

  @override
  List<Object?> get props => [status, question, errorMessage, isEditMode];

  QuestionEditorState copyWith({
    QuestionEditorStatus? status,
    Question? question,
    String? errorMessage,
    bool? isEditMode,
  }) {
    return QuestionEditorState(
      status: status ?? this.status,
      question: question ?? this.question,
      errorMessage: errorMessage ?? this.errorMessage,
      isEditMode: isEditMode ?? this.isEditMode,
    );
  }
}
