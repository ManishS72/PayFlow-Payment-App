
import 'package:flutter/material.dart';
import 'package:payflow/models/transaction_model.dart';
import 'package:payflow/services/transaction_service.dart';

class TransactionProvider with ChangeNotifier {
  int balance = 0;

  List<TransactionModel> transactions = [];

  bool isLoading = false;
  String? errorMessage;

  final TransactionService _service = TransactionService();

  // Update wallet balance
  void balanceUpdate(int amount) {
    balance += amount;
    notifyListeners();
  }

  // Fetch transactions from REST API
  Future<void> fetchTransactions() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      transactions = await _service.getData();
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  // Add new transaction to the list
  void addTransaction(TransactionModel newTransaction) {
    transactions.insert(0, newTransaction);
    notifyListeners();
  }
}
