import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../domain/entities/question.dart';
import '../../../core/theme/app_theme.dart';

class QuestionsTable extends StatelessWidget {
  final List<Question> questions;
  final Function(String) onEdit;
  final Function(String) onDelete;
  final Function(String) onPreview;

  const QuestionsTable({
    super.key,
    required this.questions,
    required this.onEdit,
    required this.onDelete,
    required this.onPreview,
  });

  String _getQuestionTypeText(BuildContext context, QuestionType type) {
    final l10n = AppLocalizations.of(context)!;
    switch (type) {
      case QuestionType.selection:
        return l10n.questionTypeSelectionChoice;
      case QuestionType.trueFalse:
        return l10n.questionTypeTrueFalse;
      case QuestionType.image:
        return l10n.questionTypeImage;
      case QuestionType.matching:
        return l10n.questionTypeMatching;
      case QuestionType.completion:
        return l10n.questionTypeCompletion;
      case QuestionType.multimedia:
        return l10n.questionTypeMultimedia;
    }
  }

  String _getDifficultyText(BuildContext context, Difficulty difficulty) {
    final l10n = AppLocalizations.of(context)!;
    switch (difficulty) {
      case Difficulty.easy:
        return l10n.easy;
      case Difficulty.medium:
        return l10n.medium;
      case Difficulty.hard:
        return l10n.hard;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    if (questions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Text(
            l10n.noData,
            style: const TextStyle(
              color: AppTheme.secondaryTextColor,
              fontSize: 16,
            ),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Card(
        margin: const EdgeInsets.all(16),
        child: DataTable(
          columns: [
            DataColumn(label: Text(l10n.questionStatement)),
            DataColumn(label: Text(l10n.type)),
            DataColumn(label: Text(l10n.difficulty)),
            DataColumn(label: Text(l10n.tags)),
            DataColumn(label: Text(l10n.createdAt)),
            DataColumn(label: Text(l10n.actions)),
          ],
          rows: questions.map((question) {
            return DataRow(
              cells: [
                DataCell(
                  SizedBox(
                    width: 300,
                    child: Text(
                      question.statement.isEmpty
                          ? '(${l10n.questionStatement})'
                          : question.statement,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ),
                DataCell(Text(_getQuestionTypeText(context, question.type))),
                DataCell(Text(_getDifficultyText(context, question.difficulty))),
                DataCell(
                  SizedBox(
                    width: 150,
                    child: Wrap(
                      spacing: 4,
                      children: question.tags.take(2).map((tag) {
                        return Chip(
                          label: Text(
                            tag,
                            style: const TextStyle(fontSize: 12),
                          ),
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        );
                      }).toList(),
                    ),
                  ),
                ),
                DataCell(Text(dateFormat.format(question.createdAt))),
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.visibility, size: 20),
                        onPressed: () => onPreview(question.id),
                        tooltip: l10n.preview,
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        onPressed: () => onEdit(question.id),
                        tooltip: l10n.edit,
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete,
                          size: 20,
                          color: AppTheme.dangerColor,
                        ),
                        onPressed: () => onDelete(question.id),
                        tooltip: l10n.delete,
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
