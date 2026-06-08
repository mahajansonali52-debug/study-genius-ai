import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/google_sheets_service.dart';

class UserProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final GoogleSheetsService _sheetsService = GoogleSheetsService();

  Future<void> loadUserProfile(String userId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _user = await _sheetsService.getUserById(userId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile({
    required String userId,
    String? name,
    String? photoUrl,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      if (_user == null) return false;

      final updatedUser = _user!.copyWith(
        name: name ?? _user!.name,
        photoUrl: photoUrl ?? _user!.photoUrl,
      );

      await _sheetsService.updateUser(userId, updatedUser);
      _user = updatedUser;
      _error = null;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateStudyStreak(String userId, int newStreak) async {
    try {
      if (_user == null) return false;

      final updatedUser = _user!.copyWith(studyStreak: newStreak);
      await _sheetsService.updateUser(userId, updatedUser);
      _user = updatedUser;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> addAchievement(String userId, String achievement) async {
    try {
      if (_user == null) return false;

      final updatedAchievements = [..._user!.achievements, achievement];
      final updatedUser = _user!.copyWith(achievements: updatedAchievements);
      await _sheetsService.updateUser(userId, updatedUser);
      _user = updatedUser;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> addPoints(String userId, int points) async {
    try {
      if (_user == null) return false;

      final newTotal = _user!.totalPoints + points;
      final updatedUser = _user!.copyWith(totalPoints: newTotal);
      await _sheetsService.updateUser(userId, updatedUser);
      _user = updatedUser;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }
}
