import 'package:dartz/dartz.dart';
import '../../domain/entities/question.dart';
import '../../domain/entities/question_bank.dart';
import '../../domain/entities/bulk_upload_result.dart';
import '../../domain/repositories/question_repository.dart';
import '../datasources/question_datasource.dart';

class QuestionRepositoryImpl implements QuestionRepository {
  final QuestionDataSource dataSource;

  QuestionRepositoryImpl(this.dataSource);

  @override
  Future<Either<String, List<Question>>> getQuestions({
    String? searchQuery,
    QuestionType? typeFilter,
    Difficulty? difficultyFilter,
  }) async {
    try {
      final questions = await dataSource.getQuestions(
        searchQuery: searchQuery,
        typeFilter: typeFilter,
        difficultyFilter: difficultyFilter,
      );
      return Right(questions);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Question>> getQuestionById(String id) async {
    try {
      final question = await dataSource.getQuestionById(id);
      return Right(question);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Question>> createQuestion(Question question) async {
    try {
      final created = await dataSource.createQuestion(question);
      return Right(created);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Question>> updateQuestion(Question question) async {
    try {
      final updated = await dataSource.updateQuestion(question);
      return Right(updated);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteQuestion(String id) async {
    try {
      await dataSource.deleteQuestion(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<QuestionBank>>> getBanks() async {
    try {
      final banks = await dataSource.getBanks();
      return Right(banks);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, QuestionBank>> getBankById(String id) async {
    try {
      final bank = await dataSource.getBankById(id);
      return Right(bank);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, QuestionBank>> createBank(QuestionBank bank) async {
    try {
      final created = await dataSource.createBank(bank);
      return Right(created);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, QuestionBank>> updateBank(QuestionBank bank) async {
    try {
      final updated = await dataSource.updateBank(bank);
      return Right(updated);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteBank(String id) async {
    try {
      await dataSource.deleteBank(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, BulkUploadResult>> bulkUploadQuestions(
    String filePath,
    String? bankId,
  ) async {
    try {
      final result = await dataSource.bulkUploadQuestions(filePath, bankId);
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
