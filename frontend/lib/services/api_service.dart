import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = "http://127.0.0.1:8000";

  // GET
  Future<List> getBooks() async {
    final res = await http.get(Uri.parse("$baseUrl/books"));
    return jsonDecode(res.body);
  }

  // POST
  Future<void> addBook(Map data) async {
    await http.post(
      Uri.parse("$baseUrl/books"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
  }

  // DELETE
  Future<void> deleteBook(int id) async {
    await http.delete(Uri.parse("$baseUrl/books/$id"));
  }

  // PUT
  Future<void> updateBook(int id, Map data) async {
    await http.put(
      Uri.parse("$baseUrl/books/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
  }
  
  //SEARCH
  Future<List> searchBooks(String query) async {
  final res = await http.get(
    Uri.parse("$baseUrl/books/search?title=$query"),
  );

  if (res.statusCode == 200) {
    return jsonDecode(res.body);
  } else {
    throw Exception("Search failed");
  }
}
 //BORROW
 Future<void> borrowBook(int id) async {
  await http.put(
    Uri.parse("$baseUrl/books/$id/borrow"),
  );
}
//RETURN
Future<void> returnBook(int id) async {
  await http.put(
    Uri.parse("$baseUrl/books/$id/return"),
  );
}
//stats
Future<Map<String, dynamic>> getStatistics() async {
  final response =
      await http.get(Uri.parse("$baseUrl/statistics"));

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  }

  throw Exception("Failed to load statistics");
}
}
