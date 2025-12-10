import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../domain/entities/question.dart';
import '../../../core/theme/app_theme.dart';

class MatchingPairsEditor extends StatelessWidget {
  final List<MatchingPair> pairs;
  final Function(List<MatchingPair>) onPairsChanged;

  const MatchingPairsEditor({
    super.key,
    required this.pairs,
    required this.onPairsChanged,
  });

  void _addPair() {
    final newPairs = List<MatchingPair>.from(pairs);
    newPairs.add(
      MatchingPair(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        columnA: '',
        columnB: '',
      ),
    );
    onPairsChanged(newPairs);
  }

  void _removePair(int index) {
    final newPairs = List<MatchingPair>.from(pairs);
    newPairs.removeAt(index);
    onPairsChanged(newPairs);
  }

  void _updateColumnA(int index, String text) {
    final newPairs = List<MatchingPair>.from(pairs);
    newPairs[index] = newPairs[index].copyWith(columnA: text);
    onPairsChanged(newPairs);
  }

  void _updateColumnB(int index, String text) {
    final newPairs = List<MatchingPair>.from(pairs);
    newPairs[index] = newPairs[index].copyWith(columnB: text);
    onPairsChanged(newPairs);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.matchingPairs,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: pairs.length,
          itemBuilder: (context, index) {
            final pair = pairs[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: l10n.columnA,
                          border: const OutlineInputBorder(),
                        ),
                        controller: TextEditingController(text: pair.columnA)
                          ..selection = TextSelection.fromPosition(
                            TextPosition(offset: pair.columnA.length),
                          ),
                        onChanged: (text) => _updateColumnA(index, text),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Icon(Icons.arrow_forward),
                    ),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: l10n.columnB,
                          border: const OutlineInputBorder(),
                        ),
                        controller: TextEditingController(text: pair.columnB)
                          ..selection = TextSelection.fromPosition(
                            TextPosition(offset: pair.columnB.length),
                          ),
                        onChanged: (text) => _updateColumnB(index, text),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: AppTheme.dangerColor,
                      ),
                      onPressed: () => _removePair(index),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: _addPair,
          icon: const Icon(Icons.add),
          label: Text(l10n.addPair),
        ),
      ],
    );
  }
}
