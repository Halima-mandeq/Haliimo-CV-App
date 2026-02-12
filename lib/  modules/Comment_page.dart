import 'dart:convert';
import 'package:c1220566/%20%20modules/Comment.dar.dart';
import 'package:http/http.dart' as http;


class CommentService {
  static Future<List<Comment>> fetchComments() async {
    final uri = Uri.parse('https:// jsonplaceholder.typicode.com/comments');

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((e) => Comment.fromJson(e as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Failed to load comments: ${response.statusCode}');
    }
  }
}
