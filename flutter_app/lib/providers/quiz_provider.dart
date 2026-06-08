import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import '../services/google_sheets_service.dart';

class QuizProvider extends ChangeNotifier {
  Quiz? _currentQuiz;
  List<Quiz> _quizzes = [];
  List<QuizScore> _scores = [];
  bool _isLoading = false;
  String? _error;

  Quiz? get currentQuiz => _currentQuiz;
  List<Quiz> get quizzes => _quizzes;
  List<QuizScore> get scores => _scores;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final GoogleSheetsService _sheetsService = GoogleSheetsService();

  Future<void> loadQuizzes(String userId) async {
    try {
      _isLoading = true;
      notifyListeners();

      _quizzes = await _sheetsService.getQuizzes(userId);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadScores(String userId) async {
    try {
      _scores = await _sheetsService.getQuizScores(userId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<bool> saveQuizScore(QuizScore score) async {
    try {
      await _sheetsService.saveQuizScore(score);
      _scores.add(score);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  void setCurrentQuiz(Quiz quiz) {
    _currentQuiz = quiz;
    notifyListeners();
  }

  double getAverageScore() {
    if (_scores.isEmpty) return 0.0;
    final sum = _scores.fold<double>(0.0, (sum, score) => sum + score.percentage);
    return sum / _scores.length;
  }

  int getTotalQuestionsAttempted() {
    return _scores.fold<int>(0, (sum, score) => sum + score.totalQuestions);
  }
}
