import 'package:equatable/equatable.dart';

class BulkUploadResult extends Equatable {
  final int total;
  final int imported;
  final List<String> errors;

  const BulkUploadResult({
    required this.total,
    required this.imported,
    required this.errors,
  });

  @override
  List<Object> get props => [total, imported, errors];

  bool get hasErrors => errors.isNotEmpty;
  int get errorCount => errors.length;
}
