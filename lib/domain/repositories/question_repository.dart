import 'package:dartz/dartz.dart';
import '../entities/question.dart';
import '../entities/question_bank.dart';
import '../entities/bulk_upload_result.dart';

abstract class QuestionRepository {
  Future<Either<String, List<Question>>> getQuestions({
    String? searchQuery,
    QuestionType? typeFilter,
    Difficulty? difficultyFilter,
  });

  Future<Either<String, Question>> getQuestionById(String id);

  Future<Either<String, Question>> createQuestion(Question question);

  Future<Either<String, Question>> updateQuestion(Question question);

  Future<Either<String, void>> deleteQuestion(String id);

  Future<Either<String, List<QuestionBank>>> getBanks();

  Future<Either<String, QuestionBank>> getBankById(String id);

  Future<Either<String, QuestionBank>> createBank(QuestionBank bank);

  Future<Either<String, QuestionBank>> updateBank(QuestionBank bank);

  Future<Either<String, void>> deleteBank(String id);

  Future<Either<String, BulkUploadResult>> bulkUploadQuestions(
    String filePath,
    String? bankId,
  );
}
