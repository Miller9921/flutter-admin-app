import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/theme/app_theme.dart';

class BulkUploadModal extends StatefulWidget {
  final Function(String filePath, String? bankId) onUpload;

  const BulkUploadModal({
    super.key,
    required this.onUpload,
  });

  @override
  State<BulkUploadModal> createState() => _BulkUploadModalState();
}

class _BulkUploadModalState extends State<BulkUploadModal> {
  String? _selectedFilePath;
  String? _selectedBankId;

  void _selectFile() {
    // In a real implementation, this would use file_picker package
    setState(() {
      _selectedFilePath = '/mock/path/to/questions.csv';
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Dialog(
      child: Container(
        width: 500,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.bulkUpload,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: _selectFile,
              icon: const Icon(Icons.upload_file),
              label: Text(l10n.selectFile),
            ),
            if (_selectedFilePath != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.backgroundColor,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppTheme.borderColor),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.insert_drive_file, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _selectedFilePath!,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: l10n.selectBank,
                border: const OutlineInputBorder(),
              ),
              value: _selectedBankId,
              items: const [
                DropdownMenuItem(
                  value: null,
                  child: Text('Sin banco'),
                ),
                // In a real implementation, this would load from banks list
              ],
              onChanged: (value) {
                setState(() {
                  _selectedBankId = value;
                });
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.cancel),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _selectedFilePath != null
                      ? () {
                          widget.onUpload(_selectedFilePath!, _selectedBankId);
                          Navigator.of(context).pop();
                        }
                      : null,
                  child: Text(l10n.uploadFile),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
