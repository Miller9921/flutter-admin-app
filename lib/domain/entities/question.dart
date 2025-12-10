import 'package:equatable/equatable.dart';

enum QuestionType {
  selection,
  trueFalse,
  image,
  matching,
  completion,
  multimedia,
}

enum Difficulty {
  easy,
  medium,
  hard,
}

class AnswerOption extends Equatable {
  final String id;
  final String text;
  final bool isCorrect;
  final String? imageUrl;

  const AnswerOption({
    required this.id,
    required this.text,
    required this.isCorrect,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, text, isCorrect, imageUrl];

  AnswerOption copyWith({
    String? id,
    String? text,
    bool? isCorrect,
    String? imageUrl,
  }) {
    return AnswerOption(
      id: id ?? this.id,
      text: text ?? this.text,
      isCorrect: isCorrect ?? this.isCorrect,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

class MatchingPair extends Equatable {
  final String id;
  final String columnA;
  final String columnB;

  const MatchingPair({
    required this.id,
    required this.columnA,
    required this.columnB,
  });

  @override
  List<Object> get props => [id, columnA, columnB];

  MatchingPair copyWith({
    String? id,
    String? columnA,
    String? columnB,
  }) {
    return MatchingPair(
      id: id ?? this.id,
      columnA: columnA ?? this.columnA,
      columnB: columnB ?? this.columnB,
    );
  }
}

class Question extends Equatable {
  final String id;
  final String statement;
  final QuestionType type;
  final Difficulty difficulty;
  final List<String> tags;
  final List<AnswerOption> options;
  final List<MatchingPair> matchingPairs;
  final String? imageUrl;
  final String? multimediaUrl;
  final int pointValue;
  final int? timeLimit;
  final bool allowMultipleAnswers;
  final String? bankId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Question({
    required this.id,
    required this.statement,
    required this.type,
    required this.difficulty,
    required this.tags,
    required this.options,
    required this.matchingPairs,
    this.imageUrl,
    this.multimediaUrl,
    required this.pointValue,
    this.timeLimit,
    required this.allowMultipleAnswers,
    this.bankId,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        statement,
        type,
        difficulty,
        tags,
        options,
        matchingPairs,
        imageUrl,
        multimediaUrl,
        pointValue,
        timeLimit,
        allowMultipleAnswers,
        bankId,
        createdAt,
        updatedAt,
      ];

  Question copyWith({
    String? id,
    String? statement,
    QuestionType? type,
    Difficulty? difficulty,
    List<String>? tags,
    List<AnswerOption>? options,
    List<MatchingPair>? matchingPairs,
    String? imageUrl,
    String? multimediaUrl,
    int? pointValue,
    int? timeLimit,
    bool? allowMultipleAnswers,
    String? bankId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Question(
      id: id ?? this.id,
      statement: statement ?? this.statement,
      type: type ?? this.type,
      difficulty: difficulty ?? this.difficulty,
      tags: tags ?? this.tags,
      options: options ?? this.options,
      matchingPairs: matchingPairs ?? this.matchingPairs,
      imageUrl: imageUrl ?? this.imageUrl,
      multimediaUrl: multimediaUrl ?? this.multimediaUrl,
      pointValue: pointValue ?? this.pointValue,
      timeLimit: timeLimit ?? this.timeLimit,
      allowMultipleAnswers: allowMultipleAnswers ?? this.allowMultipleAnswers,
      bankId: bankId ?? this.bankId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
