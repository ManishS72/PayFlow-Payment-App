import 'package:http/http.dart' as http;
import 'dart:convert';
class TransactionService {
  Future<void> fetchTransactions() async {
    final url = Uri.parse('https://dummyjson.com/c/20a2-e212-4b4d-9b89');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      print("API request successful");

      return TransactionService.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      print("API failed");
    }
  }
}
