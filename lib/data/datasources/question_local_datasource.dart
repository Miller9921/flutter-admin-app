import '../../domain/entities/question.dart';
import '../../domain/entities/question_bank.dart';
import '../../domain/entities/bulk_upload_result.dart';
import 'question_datasource.dart';

class QuestionLocalDataSource implements QuestionDataSource {
  // In-memory storage for demo purposes
  final List<Question> _questions = [];
  final List<QuestionBank> _banks = [];
  int _questionIdCounter = 1;
  int _bankIdCounter = 1;

  @override
  Future<List<Question>> getQuestions({
    String? searchQuery,
    QuestionType? typeFilter,
    Difficulty? difficultyFilter,
  }) async {
    var result = List<Question>.from(_questions);

    if (searchQuery != null && searchQuery.isNotEmpty) {
      result = result.where((q) {
        return q.statement.toLowerCase().contains(searchQuery.toLowerCase()) ||
            q.tags.any((tag) => tag.toLowerCase().contains(searchQuery.toLowerCase()));
      }).toList();
    }

    if (typeFilter != null) {
      result = result.where((q) => q.type == typeFilter).toList();
    }

    if (difficultyFilter != null) {
      result = result.where((q) => q.difficulty == difficultyFilter).toList();
    }

    return result;
  }

  @override
  Future<Question> getQuestionById(String id) async {
    return _questions.firstWhere(
      (q) => q.id == id,
      orElse: () => throw Exception('Question not found'),
    );
  }

  @override
  Future<Question> createQuestion(Question question) async {
    final newQuestion = question.copyWith(
      id: 'q_${_questionIdCounter++}',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _questions.add(newQuestion);
    return newQuestion;
  }

  @override
  Future<Question> updateQuestion(Question question) async {
    final index = _questions.indexWhere((q) => q.id == question.id);
    if (index == -1) {
      throw Exception('Question not found');
    }
    final updatedQuestion = question.copyWith(updatedAt: DateTime.now());
    _questions[index] = updatedQuestion;
    return updatedQuestion;
  }

  @override
  Future<void> deleteQuestion(String id) async {
    _questions.removeWhere((q) => q.id == id);
  }

  @override
  Future<List<QuestionBank>> getBanks() async {
    return List<QuestionBank>.from(_banks);
  }

  @override
  Future<QuestionBank> getBankById(String id) async {
    return _banks.firstWhere(
      (b) => b.id == id,
      orElse: () => throw Exception('Bank not found'),
    );
  }

  @override
  Future<QuestionBank> createBank(QuestionBank bank) async {
    final newBank = bank.copyWith(
      id: 'b_${_bankIdCounter++}',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _banks.add(newBank);
    return newBank;
  }

  @override
  Future<QuestionBank> updateBank(QuestionBank bank) async {
    final index = _banks.indexWhere((b) => b.id == bank.id);
    if (index == -1) {
      throw Exception('Bank not found');
    }
    final updatedBank = bank.copyWith(updatedAt: DateTime.now());
    _banks[index] = updatedBank;
    return updatedBank;
  }

  @override
  Future<void> deleteBank(String id) async {
    _banks.removeWhere((b) => b.id == id);
  }

  @override
  Future<BulkUploadResult> bulkUploadQuestions(
    String filePath,
    String? bankId,
  ) async {
    // Simulate bulk upload processing
    await Future.delayed(const Duration(seconds: 2));
    
    // For demo, create some mock results
    final errors = <String>[];
    final imported = 5;
    final total = 5;

    return BulkUploadResult(
      total: total,
      imported: imported,
      errors: errors,
    );
  }
}
