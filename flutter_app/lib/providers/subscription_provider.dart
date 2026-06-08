import 'package:flutter/material.dart';
import '../models/payment_model.dart';
import '../services/google_sheets_service.dart';
import '../services/payment_service.dart';

class SubscriptionProvider extends ChangeNotifier {
  Subscription? _subscription;
  List<Payment> _payments = [];
  bool _isLoading = false;
  String? _error;

  Subscription? get subscription => _subscription;
  List<Payment> get payments => _payments;
  bool get isLoading => _isLoading;
  String? get error => _error;

  bool get isPremium => _subscription?.isActive ?? false;

  final GoogleSheetsService _sheetsService = GoogleSheetsService();
  final PaymentService _paymentService = PaymentService();

  Future<void> loadSubscription(String userId) async {
    try {
      _isLoading = true;
      notifyListeners();

      _subscription = await _sheetsService.getSubscription(userId);
      _payments = await _sheetsService.getPayments(userId);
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

  Future<bool> upgradeToMonthly(String userId) async {
    try {
      _isLoading = true;
      notifyListeners();

      final success = await _paymentService.initiatePayment(
        userId: userId,
        amount: 99.0,
        plan: 'monthly',
      );

      if (success) {
        await loadSubscription(userId);
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> upgradeToYearly(String userId) async {
    try {
      _isLoading = true;
      notifyListeners();

      final success = await _paymentService.initiatePayment(
        userId: userId,
        amount: 999.0,
        plan: 'yearly',
      );

      if (success) {
        await loadSubscription(userId);
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> cancelSubscription(String userId, String reason) async {
    try {
      _isLoading = true;
      notifyListeners();

      if (_subscription == null) return false;

      final success = await _sheetsService.cancelSubscription(
        _subscription!.subscriptionId,
        reason,
      );

      if (success) {
        await loadSubscription(userId);
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
