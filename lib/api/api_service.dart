import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

import '../models/comment_model.dart';
import '../models/post_model.dart';
import '../models/user_model.dart';
import '../exceptions/app_exceptions.dart';

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  final Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<List<PostModel>> getPosts() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts'), headers: headers)
          .timeout(const Duration(seconds: 10));

      _checkStatusCode(response);

      final List data = jsonDecode(response.body);
      return data.map((post) => PostModel.fromJson(post)).toList();
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on HttpException {
      throw FetchDataException('Could not fetch posts');
    }
  }

  Future<List<UserModel>> getUsers() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/users'), headers: headers)
          .timeout(const Duration(seconds: 10));

      _checkStatusCode(response);

      final List data = jsonDecode(response.body);
      return data.map((user) => UserModel.fromJson(user)).toList();
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
  }

  Future<List<CommentModel>> getComments(int postId) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts/$postId/comments'), headers: headers)
          .timeout(const Duration(seconds: 10));

      _checkStatusCode(response);

      final List data = jsonDecode(response.body);
      return data.map((comment) => CommentModel.fromJson(comment)).toList();
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
  }

  Future<PostModel> createPost(PostModel post) async {
    try {
      final response = await http
          .post(
        Uri.parse('$baseUrl/posts'),
        headers: headers,
        body: jsonEncode(post.toJson()),
      )
          .timeout(const Duration(seconds: 10));

      _checkStatusCode(response);

      final data = jsonDecode(response.body);
      return PostModel.fromJson(data);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
  }

  void _checkStatusCode(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return;
    }

    String errorMessage = 'Unknown error';
    try {
      final data = jsonDecode(response.body);
      if (data is Map && data.containsKey('message')) {
        errorMessage = data['message'];
      }
    } catch (_) {}

    switch (response.statusCode) {
      case 400:
        throw BadRequestException('Bad request: $errorMessage');
      case 401:
        throw UnauthorisedException('Unauthorised: $errorMessage');
      case 403:
        throw ForbiddenException('Access forbidden: $errorMessage');
      case 404:
        throw FetchDataException('Resource not found: $errorMessage');
      case 429:
        throw FetchDataException('Too many requests. Please try again later.');
      case 500:
        throw FetchDataException('Internal server error: $errorMessage');
      case 502:
        throw FetchDataException('Bad gateway: $errorMessage');
      case 503:
        throw FetchDataException('Service unavailable: $errorMessage');
      default:
        throw FetchDataException(
          'Error communicating with server. StatusCode: ${response.statusCode}',
        );
    }
  }
}