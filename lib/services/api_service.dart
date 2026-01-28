import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  Future<String> fetchRandomMessage() async {
    try {
      debugPrint('Fetching from API with postId: 97');
      
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/comments?postId=97'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'User-Agent': 'Flutter-App',
        },
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          debugPrint('API request timeout');
          throw TimeoutException('Request timeout');
        },
      );

      debugPrint('API Response Status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        debugPrint('API Response type: ${data.runtimeType}');
        
        if (data is List && data.isNotEmpty) {
          debugPrint('Received ${data.length} comments');
          final timestamp = DateTime.now().millisecondsSinceEpoch;
          final random = Random(timestamp);
          final randomIndex = random.nextInt(data.length);
          final comment = data[randomIndex] as Map<String, dynamic>;
          final body = comment['body'] as String?;
          
          if (body != null && body.trim().isNotEmpty) {
            return body.trim();
          } else {
            debugPrint('Comment body is null or empty');
          }
        } else {
          debugPrint('API returned empty or invalid data');
        }
      } else {
        debugPrint('API returned status code: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ API failed with error: $e');
    }
    
    // Fallback message if API fails
    debugPrint('Using fallback message');
    return 'Hello! How are you?';
  }
}
