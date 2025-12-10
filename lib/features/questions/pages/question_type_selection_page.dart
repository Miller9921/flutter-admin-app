import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/question.dart';

@RoutePage()
class QuestionTypeSelectionPage extends StatelessWidget {
  const QuestionTypeSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final questionTypes = [
      _QuestionTypeCard(
        type: QuestionType.selection,
        title: l10n.questionTypeSelectionChoice,
        description: l10n.questionTypeSelectionChoiceDesc,
        icon: Icons.checklist,
      ),
      _QuestionTypeCard(
        type: QuestionType.trueFalse,
        title: l10n.questionTypeTrueFalse,
        description: l10n.questionTypeTrueFalseDesc,
        icon: Icons.check_circle_outline,
      ),
      _QuestionTypeCard(
        type: QuestionType.image,
        title: l10n.questionTypeImage,
        description: l10n.questionTypeImageDesc,
        icon: Icons.image,
      ),
      _QuestionTypeCard(
        type: QuestionType.matching,
        title: l10n.questionTypeMatching,
        description: l10n.questionTypeMatchingDesc,
        icon: Icons.compare_arrows,
      ),
      _QuestionTypeCard(
        type: QuestionType.completion,
        title: l10n.questionTypeCompletion,
        description: l10n.questionTypeCompletionDesc,
        icon: Icons.edit_note,
      ),
      _QuestionTypeCard(
        type: QuestionType.multimedia,
        title: l10n.questionTypeMultimedia,
        description: l10n.questionTypeMultimediaDesc,
        icon: Icons.play_circle_outline,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.questionTypeSelection),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.selectType,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: questionTypes.map((card) {
                  return InkWell(
                    onTap: () {
                      context.router.push(
                        QuestionEditorRoute(type: card.type),
                      );
                    },
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              card.icon,
                              size: 48,
                              color: AppTheme.mainColor,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              card.title,
                              style: Theme.of(context).textTheme.titleMedium,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: Text(
                                card.description,
                                style: Theme.of(context).textTheme.bodySmall,
                                textAlign: TextAlign.center,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuestionTypeCard {
  final QuestionType type;
  final String title;
  final String description;
  final IconData icon;

  _QuestionTypeCard({
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
  });
}
