import 'package:equatable/equatable.dart';

class QuestionBank extends Equatable {
  final String id;
  final String name;
  final String description;
  final List<String> questionIds;
  final DateTime createdAt;
  final DateTime updatedAt;

  const QuestionBank({
    required this.id,
    required this.name,
    required this.description,
    required this.questionIds,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object> get props => [
        id,
        name,
        description,
        questionIds,
        createdAt,
        updatedAt,
      ];

  QuestionBank copyWith({
    String? id,
    String? name,
    String? description,
    List<String>? questionIds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuestionBank(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      questionIds: questionIds ?? this.questionIds,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
