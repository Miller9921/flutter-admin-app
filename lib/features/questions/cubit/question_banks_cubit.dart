import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/question_repository.dart';
import '../../../domain/entities/question_bank.dart';
import 'question_banks_state.dart';

class QuestionBanksCubit extends Cubit<QuestionBanksState> {
  final QuestionRepository repository;

  QuestionBanksCubit(this.repository) : super(const QuestionBanksState());

  Future<void> loadBanks() async {
    emit(state.copyWith(status: QuestionBanksStatus.loading));

    final result = await repository.getBanks();

    result.fold(
      (error) => emit(state.copyWith(
        status: QuestionBanksStatus.error,
        errorMessage: error,
      )),
      (banks) => emit(state.copyWith(
        status: QuestionBanksStatus.success,
        banks: banks,
      )),
    );
  }

  Future<void> createBank(QuestionBank bank) async {
    emit(state.copyWith(status: QuestionBanksStatus.loading));

    final result = await repository.createBank(bank);

    result.fold(
      (error) => emit(state.copyWith(
        status: QuestionBanksStatus.error,
        errorMessage: error,
      )),
      (_) => loadBanks(),
    );
  }

  Future<void> updateBank(QuestionBank bank) async {
    emit(state.copyWith(status: QuestionBanksStatus.loading));

    final result = await repository.updateBank(bank);

    result.fold(
      (error) => emit(state.copyWith(
        status: QuestionBanksStatus.error,
        errorMessage: error,
      )),
      (_) => loadBanks(),
    );
  }

  Future<void> deleteBank(String id) async {
    final result = await repository.deleteBank(id);

    result.fold(
      (error) => emit(state.copyWith(
        status: QuestionBanksStatus.error,
        errorMessage: error,
      )),
      (_) => loadBanks(),
    );
  }

  Future<void> bulkUpload(String filePath, String? bankId) async {
    emit(state.copyWith(status: QuestionBanksStatus.loading));

    final result = await repository.bulkUploadQuestions(filePath, bankId);

    result.fold(
      (error) => emit(state.copyWith(
        status: QuestionBanksStatus.error,
        errorMessage: error,
      )),
      (uploadResult) => emit(state.copyWith(
        status: QuestionBanksStatus.success,
        uploadResult: uploadResult,
      )),
    );
  }
}
