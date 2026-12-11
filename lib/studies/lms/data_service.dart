import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../env.dart';

class Video {
  final String id;
  final String title;
  final String description;
  final String videoUrl;

  Video({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      videoUrl: json['videoUrl'],
    );
  }
}

class LmsDataService {
  /// API origin, from `--dart-define=LMS_BASE_URL=...` (see [Env]).
  /// Static so screens can build media URLs without a service instance.
  static const String baseUrl = Env.lmsBaseUrl;
  final http.Client _client;
  static String? _authToken;

  LmsDataService({http.Client? client}) : _client = client ?? http.Client();

  /// Authenticates the user and retrieves a JWT token.
  Future<void> login(String email, String password) async {
    final response = await _client.post(
      Uri.parse('$baseUrl/api/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      _authToken = responseData['token'];
    } else {
      throw Exception('Login failed. Status code: ${response.statusCode}');
    }
  }

  /// Fetches the list of videos. Requires [login] to be called first to generate the auth token.
  Future<List<Video>> fetchVideos() async {
    if (_authToken == null || _authToken!.isEmpty) {
      throw Exception('Not authenticated. Please login first.');
    }

    final response = await _client.get(
      Uri.parse('$baseUrl/api/videos'),
      headers: {
        'Content-Type': 'application/json',
        'x-auth-token': _authToken!,
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> videoJson = json.decode(response.body);
      // ⚡ Bolt: Use collection for loop to directly construct list avoiding intermediate Iterable allocation from .map().toList()
      return [
        for (final json in videoJson) Video.fromJson(json),
      ];
    } else {
      throw Exception(
        'Failed to load videos. Status code: ${response.statusCode}',
      );
    }
  }
}
