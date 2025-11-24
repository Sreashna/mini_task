import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/post.dart';

class ApiService {
  static const base = 'https://jsonplaceholder.typicode.com';

  Future<List<Post>> fetchPosts() async {
    final uri = Uri.parse('$base/posts');
    final res = await http.get(uri).timeout(const Duration(seconds: 10));
    if (res.statusCode == 200) {
      final List data = json.decode(res.body) as List;
      return data.map((e) => Post.fromJson(e as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Failed to fetch posts: ${res.statusCode}');
    }
  }
}
