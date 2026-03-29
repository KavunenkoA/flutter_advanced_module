import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  ApiException(this.message, [this.statusCode]);
  @override
  String toString() => "ApiException: $message (Status: $statusCode)";
}

class PostApiClient {
  final String baseUrl = "https://jsonplaceholder.typicode.com";

  Future<List<Map<String, dynamic>>> getPosts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/posts'));
      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(jsonDecode(response.body));
      }
      throw ApiException("Failed to load posts", response.statusCode);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<Map<String, dynamic>> getPostById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/posts/$id'));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw ApiException("Post not found", response.statusCode);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<Map<String, dynamic>> createPost(String title, String body, int userId) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/posts'),
        body: jsonEncode({'title': title, 'body': body, 'userId': userId}),
        headers: {'Content-type': 'application/json; charset=UTF-8'},
      );
      return jsonDecode(response.body);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<bool> deletePost(int id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/posts/$id'));
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}