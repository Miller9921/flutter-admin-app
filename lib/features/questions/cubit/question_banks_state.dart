import 'package:equatable/equatable.dart';
import '../../../domain/entities/question_bank.dart';
import '../../../domain/entities/bulk_upload_result.dart';

enum QuestionBanksStatus {
  initial,
  loading,
  success,
  error,
}

class QuestionBanksState extends Equatable {
  final QuestionBanksStatus status;
  final List<QuestionBank> banks;
  final BulkUploadResult? uploadResult;
  final String? errorMessage;

  const QuestionBanksState({
    this.status = QuestionBanksStatus.initial,
    this.banks = const [],
    this.uploadResult,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [status, banks, uploadResult, errorMessage];

  QuestionBanksState copyWith({
    QuestionBanksStatus? status,
    List<QuestionBank>? banks,
    BulkUploadResult? uploadResult,
    String? errorMessage,
  }) {
    return QuestionBanksState(
      status: status ?? this.status,
      banks: banks ?? this.banks,
      uploadResult: uploadResult ?? this.uploadResult,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
