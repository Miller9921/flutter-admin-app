import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../domain/entities/question.dart';
import '../../../core/theme/app_theme.dart';

class AnswerOptionsEditor extends StatelessWidget {
  final List<AnswerOption> options;
  final bool allowMultiple;
  final Function(List<AnswerOption>) onOptionsChanged;
  final Function(bool) onAllowMultipleChanged;

  const AnswerOptionsEditor({
    super.key,
    required this.options,
    required this.allowMultiple,
    required this.onOptionsChanged,
    required this.onAllowMultipleChanged,
  });

  void _addOption() {
    final newOptions = List<AnswerOption>.from(options);
    newOptions.add(
      AnswerOption(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: '',
        isCorrect: false,
      ),
    );
    onOptionsChanged(newOptions);
  }

  void _removeOption(int index) {
    final newOptions = List<AnswerOption>.from(options);
    newOptions.removeAt(index);
    onOptionsChanged(newOptions);
  }

  void _updateOptionText(int index, String text) {
    final newOptions = List<AnswerOption>.from(options);
    newOptions[index] = newOptions[index].copyWith(text: text);
    onOptionsChanged(newOptions);
  }

  void _toggleCorrect(int index) {
    final newOptions = List<AnswerOption>.from(options);
    if (!allowMultiple) {
      // If single answer, uncheck all others
      for (int i = 0; i < newOptions.length; i++) {
        newOptions[i] = newOptions[i].copyWith(isCorrect: i == index);
      }
    } else {
      newOptions[index] = newOptions[index].copyWith(
        isCorrect: !newOptions[index].isCorrect,
      );
    }
    onOptionsChanged(newOptions);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.answerOptions,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Row(
              children: [
                Checkbox(
                  value: allowMultiple,
                  onChanged: (value) => onAllowMultipleChanged(value ?? false),
                ),
                Text(l10n.multipleAnswers),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: options.length,
          itemBuilder: (context, index) {
            final option = options[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Checkbox(
                      value: option.isCorrect,
                      onChanged: (_) => _toggleCorrect(index),
                    ),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: '${l10n.addOption} ${index + 1}',
                          border: const OutlineInputBorder(),
                        ),
                        controller: TextEditingController(
                          text: option.text == 'true'
                              ? l10n.true
                              : option.text == 'false'
                                  ? l10n.false
                                  : option.text,
                        )..selection = TextSelection.fromPosition(
                            TextPosition(
                              offset: (option.text == 'true'
                                      ? l10n.true
                                      : option.text == 'false'
                                          ? l10n.false
                                          : option.text)
                                  .length,
                            ),
                          ),
                        onChanged: (text) => _updateOptionText(index, text),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: AppTheme.dangerColor,
                      ),
                      onPressed: () => _removeOption(index),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: _addOption,
          icon: const Icon(Icons.add),
          label: Text(l10n.addOption),
        ),
      ],
    );
  }
}
