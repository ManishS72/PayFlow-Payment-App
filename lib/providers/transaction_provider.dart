import 'package:flutter/material.dart';

class TransactionProvider with ChangeNotifier {
  int balance = 0;

  void balanceUpdate(int amount)
   {
      balance = balance + amount;
      notifyListeners();
   }
}
