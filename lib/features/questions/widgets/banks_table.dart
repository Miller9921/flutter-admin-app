import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../domain/entities/question_bank.dart';
import '../../../core/theme/app_theme.dart';

class BanksTable extends StatelessWidget {
  final List<QuestionBank> banks;
  final Function(String) onEdit;
  final Function(String) onDelete;
  final Function(String) onView;

  const BanksTable({
    super.key,
    required this.banks,
    required this.onEdit,
    required this.onDelete,
    required this.onView,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    if (banks.isEmpty) {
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
            DataColumn(label: Text(l10n.name)),
            DataColumn(label: Text(l10n.description)),
            DataColumn(label: Text(l10n.questionsInBank)),
            DataColumn(label: Text(l10n.createdAt)),
            DataColumn(label: Text(l10n.actions)),
          ],
          rows: banks.map((bank) {
            return DataRow(
              cells: [
                DataCell(
                  SizedBox(
                    width: 200,
                    child: Text(
                      bank.name,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                DataCell(
                  SizedBox(
                    width: 300,
                    child: Text(
                      bank.description,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ),
                DataCell(Text('${bank.questionIds.length}')),
                DataCell(Text(dateFormat.format(bank.createdAt))),
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.visibility, size: 20),
                        onPressed: () => onView(bank.id),
                        tooltip: l10n.viewDetails,
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        onPressed: () => onEdit(bank.id),
                        tooltip: l10n.edit,
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete,
                          size: 20,
                          color: AppTheme.dangerColor,
                        ),
                        onPressed: () => onDelete(bank.id),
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
