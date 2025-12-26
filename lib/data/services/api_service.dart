import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';
import '../../utils/constants.dart';

class ApiService {
  Future<List<Article>> fetchNews({
    String query = 'Bangladesh',
    String category = '',
  }) async {
    final Uri url = Uri.parse('${Constants.baseUrl}/news');

    // Construct Query
    String searchQuery = query;
    if (category.isNotEmpty && category != 'All') {
      searchQuery += ' $category';
    }

    final Map<String, dynamic> body = {"q": searchQuery, "gl": "bd"};

    try {
      final response = await http.post(
        url,
        headers: {
          'X-API-KEY': Constants.apiKey,
          'Content-Type': 'application/json',
        },
        body: json.encode(body),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data.containsKey('news')) {
          final List<dynamic> articlesJson = data['news'];
          return articlesJson.map((json) => Article.fromJson(json)).toList();
        } else {
          return [];
        }
      } else {
        throw Exception(
          'Failed to load news: ${response.statusCode} ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching news: $e');
    }
  }
}
