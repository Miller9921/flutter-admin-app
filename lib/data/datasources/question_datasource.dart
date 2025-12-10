import '../../domain/entities/question.dart';
import '../../domain/entities/question_bank.dart';
import '../../domain/entities/bulk_upload_result.dart';

abstract class QuestionDataSource {
  Future<List<Question>> getQuestions({
    String? searchQuery,
    QuestionType? typeFilter,
    Difficulty? difficultyFilter,
  });

  Future<Question> getQuestionById(String id);

  Future<Question> createQuestion(Question question);

  Future<Question> updateQuestion(Question question);

  Future<void> deleteQuestion(String id);

  Future<List<QuestionBank>> getBanks();

  Future<QuestionBank> getBankById(String id);

  Future<QuestionBank> createBank(QuestionBank bank);

  Future<QuestionBank> updateBank(QuestionBank bank);

  Future<void> deleteBank(String id);

  Future<BulkUploadResult> bulkUploadQuestions(
    String filePath,
    String? bankId,
  );
}
