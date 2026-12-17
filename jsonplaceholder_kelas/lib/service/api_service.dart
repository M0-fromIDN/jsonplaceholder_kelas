import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/albums.dart';
import '../model/comments.dart';
import '../model/photos.dart';
import '../model/posts.dart';
import '../model/todos.dart';
import '../model/users.dart';

class ApiService {
  static const String baseURL = 'https://jsonplaceholder.typicode.com';

  /// Generic GET for a list endpoint.
  static Future<List<T>> _fetchList<T>(
    String endpoint,
    T Function(Map<String, dynamic>) fromJson,
    String label,
  ) async {
    final response = await http.get(Uri.parse('$baseURL/$endpoint'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((e) => fromJson(e as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Gagal memuat $label (HTTP ${response.statusCode})');
    }
  }

  static Future<List<Posts>> fetchPosts() =>
      _fetchList('posts', Posts.fromJson, 'posts');

  static Future<List<Comments>> fetchComments() =>
      _fetchList('comments', Comments.fromJson, 'comments');

  static Future<List<Albums>> fetchAlbums() =>
      _fetchList('albums', Albums.fromJson, 'albums');

  static Future<List<Photos>> fetchPhotos() =>
      _fetchList('photos', Photos.fromJson, 'photos');

  static Future<List<Todos>> fetchTodos() =>
      _fetchList('todos', Todos.fromJson, 'todos');

  static Future<List<Users>> fetchUsers() =>
      _fetchList('users', Users.fromJson, 'users');
}
