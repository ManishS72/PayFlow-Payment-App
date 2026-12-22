import 'package:http/http.dart' as http;
import 'dart:convert';

import '../models/transaction_model.dart';

class TransactionService {
  Future<List<TransactionModel>> getData() async {
    try {
      final url = Uri.parse(
        'https://dummyjson.com/c/20a2-e212-4b4d-9b89',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final transactions = data['transactions'] as List;

        final transactionList = transactions.map((item) {
          return TransactionModel.fromJson(item);
        }).toList();

        return transactionList;
      } else {
        throw Exception('API request failed: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}