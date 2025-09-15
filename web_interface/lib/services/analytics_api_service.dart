import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

class AnalyticsApiService {
  static String get baseUrl {
    if (kDebugMode) {
      // For local development
      if (kIsWeb) {
        // For web platform
        return 'http://localhost:8000/analytics';
      } else if (Platform.isAndroid) {
        // For Android emulator/device
        return 'http://10.0.2.2:8000/analytics';
      } else if (Platform.isIOS) {
        // For iOS simulator/device
        return 'http://localhost:8000/analytics';
      } else if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
        // For desktop platforms
        return 'http://localhost:8000/analytics';
      }
      // Default fallback
      return 'http://localhost:8000/analytics';
    } else {
      // For production
      return 'https://your-production-api.com/analytics';
    }
  }

  // Helper method to handle API errors consistently
  static void handleApiError(dynamic error, StackTrace stackTrace) {
    debugPrint('API Error: $error');
    debugPrint('Stack trace: $stackTrace');
    // You could also add error reporting here (e.g., Sentry, Firebase Crashlytics)
  }

  static Future<Map<String, dynamic>> getSessionsAnalytics() async {
    final response = await http.get(Uri.parse('$baseUrl/sessions/'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load sessions analytics');
    }
  }

  static Future<Map<String, dynamic>> getWorkshopsAnalytics() async {
    final response = await http.get(Uri.parse('$baseUrl/workshops/'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load workshops analytics');
    }
  }

  static Future<Map<String, dynamic>> getTrainersAnalytics() async {
    final response = await http.get(Uri.parse('$baseUrl/trainers/'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load trainers analytics');
    }
  }

  static Future<Map<String, dynamic>> getTrainerDetailAnalytics(
    int trainerId,
  ) async {
    final response = await http.get(
      Uri.parse('$baseUrl/trainers/$trainerId/detail/'),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load trainer detail analytics');
    }
  }

  static Future<Map<String, dynamic>> getParticipantsAnalytics() async {
    final response = await http.get(
      Uri.parse('$baseUrl/participants-overview/'),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load participants analytics');
    }
  }

  static Future<Map<String, dynamic>> getWorkshopsOverview() async {
    final response = await http.get(Uri.parse('$baseUrl/workshops-overview/'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load workshops overview');
    }
  }

  static Future<List<dynamic>> getWorkshopsList() async {
    final response = await http.get(Uri.parse('$baseUrl/workshops/list/'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      // Uncomment below for temporary fallback
      // return [];
      throw Exception('Failed to load workshops list');
    }
  }

  static Future<Map<String, dynamic>> getWorkshopDetail(int workshopId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/workshops/$workshopId/detail/'),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {}
    throw Exception('Failed to load workshop detail');
  }

  static Future<Map<String, dynamic>> getSessionsOverview() async {
    final response = await http.get(Uri.parse('$baseUrl/sessions-overview/'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load sessions overview');
    }
  }

  static Future<List<dynamic>> getSessionsList() async {
    final response = await http.get(Uri.parse('$baseUrl/sessions/list/'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load sessions list');
    }
  }

  static Future<Map<String, dynamic>> getSessionDetail(int sessionId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/sessions/$sessionId/detail/'),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load session detail');
    }
  }
}
