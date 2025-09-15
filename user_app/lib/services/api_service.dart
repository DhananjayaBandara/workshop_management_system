import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:user_app/models/participant.dart';
import 'package:user_app/models/question.dart';
import 'package:user_app/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io';

class ApiService {
  // Use different base URLs for debug and release modes
  static String get baseUrl {
    if (kDebugMode) {
      // For local development
      if (kIsWeb) {
        // For web platform
        return 'http://localhost:8000';
      } else if (Platform.isAndroid) {
        // For Android emulator/device
        return 'http://10.0.2.2:8000';
      } else if (Platform.isIOS) {
        // For iOS simulator/device
        return 'http://localhost:8000';
      } else if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
        // For desktop platforms
        return 'http://localhost:8000';
      }
      // Default fallback
      return 'http://localhost:8000';
    } else {
      // For production
      return 'https://your-production-api.com';
    }
  }

  static Future<Map<String, dynamic>> participantSignup(
    Participant participant,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/accounts/signup/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(participant.toJson(password: password)),
      );

      if (response.statusCode == 201) {
        return {'success': true, 'data': jsonDecode(response.body)};
      } else {
        // Return error details if available
        try {
          final errorData = jsonDecode(response.body);
          return {
            'success': false,
            'error': errorData is Map ? errorData : {'detail': response.body},
          };
        } catch (e) {
          return {
            'success': false,
            'error': {
              'detail':
                  'Registration failed with status ${response.statusCode}',
            },
          };
        }
      }
    } catch (e) {
      return {
        'success': false,
        'error': {'detail': 'Network error: $e'},
      };
    }
  }

  static Future<Map<String, dynamic>?> participantSignin(
    String nic,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/accounts/signin/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'nic': nic, 'password': password}),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return null;
    }
  }

  static Future<Map<String, dynamic>> changePassword({
    required String nic,
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/accounts/change-password/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nic': nic,
        'current_password': currentPassword,
        'new_password': newPassword,
      }),
    );
    if (response.statusCode == 200) {
      return {'success': true};
    } else {
      try {
        final body = jsonDecode(response.body);
        return {'success': false, 'error': body['error'] ?? 'Unknown error'};
      } catch (_) {
        return {'success': false, 'error': 'Unknown error'};
      }
    }
  }

  static Future<int?> registerParticipant(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/registrations/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body)['id'];
    } else {
      throw jsonDecode(response.body);
    }
  }

  static Future<bool> registerForSessionWithParticipant(
    int sessionId,
    int participantId,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/registrations/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'participant_id': participantId,
        'session_id': sessionId,
      }),
    );
    return response.statusCode == 201;
  }

  /// Cancels a user's registration for a session
  static Future<Map<String, dynamic>> cancelSessionRegistration({
    required int userId,
    required int sessionId,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/registrations/cancel/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'participant': userId, 'session': sessionId}),
    );

    if (response.statusCode == 200) {
      return {
        'success': true,
        'message': 'Successfully cancelled your registration',
      };
    } else if (response.statusCode == 404) {
      return {'success': false, 'message': 'No registration found to cancel'};
    } else {
      return {
        'success': false,
        'message': 'Failed to cancel registration. Please try again.',
      };
    }
  }

  static Future<List<dynamic>> getParticipants() async {
    final response = await http.get(Uri.parse('$baseUrl/users/'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load participants');
    }
  }

  static Future<Map<String, dynamic>> getParticipantSessionsInfo(
    int participantId,
  ) async {
    final response = await http.get(
      Uri.parse('$baseUrl/users/$participantId/sessions/'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load participant sessions info');
    }
  }

  static Future<Map<String, dynamic>?> getParticipantByNIC(String nic) async {
    final response = await http.get(Uri.parse('$baseUrl/users/nic/$nic/'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 404) {
      return null;
    } else {
      throw Exception('Failed to fetch participant details');
    }
  }

  static Future<bool> markAttendance(String token, String nic) async {
    final response = await http.post(
      Uri.parse('$baseUrl/registrations/sessions/$token/attendance/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'nic': nic}),
    );
    return response.statusCode == 200;
  }

  // Q&A Related Methods

  /// Submits a new question
  static Future<Question> submitQuestion({
    required int sessionId,
    required int participantId,
    required String questionText,
    bool isAnonymous = false,
  }) async {
    try {
      final token = await StorageService.getToken();
      final response = await http.post(
        Uri.parse('${baseUrl}/qa/questions/submit/'),
        headers: {
          'Authorization': 'Token $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'session': sessionId,
          'participant': participantId,
          'question_text': questionText,
          'is_anonymous': isAnonymous,
        }),
      );

      if (response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        return Question.fromJson(responseData);
      } else {
        throw Exception('Failed to submit question: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error submitting question: $e');
    }
  }

  /// Gets all questions for a specific session
  static Future<List<Question>> getSessionQuestions(int sessionId) async {
    try {
      final token = await StorageService.getToken();
      final response = await http.get(
        Uri.parse('${baseUrl}/qa/sessions/$sessionId/questions/'),
        headers: {
          'Authorization': 'Token $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        // Handle both formats: direct array or nested under 'questions' key
        final List<dynamic> questionsData = responseData is List
            ? responseData
            : (responseData['questions'] ?? []);

        return questionsData.map<Question>((json) {
          return Question.fromJson(json is Map<String, dynamic> ? json : {});
        }).toList();
      } else {
        throw Exception('Failed to load session questions: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error fetching session questions: $e');
    }
  }

  static Future<List<dynamic>> getSessions() async {
    final response = await http.get(Uri.parse('$baseUrl/workshops/sessions/'));
    if (response.statusCode == 200) {
      final sessions = jsonDecode(response.body);
      // Ensure token field is present in each session
      for (var session in sessions) {
        if (!session.containsKey('token') || session['token'] == null) {
          throw Exception('Session token is missing in the response.');
        }
      }
      return sessions;
    } else {
      throw Exception('Failed to load sessions');
    }
  }

  static Future<Map<String, dynamic>> getSessionById(int sessionId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/workshops/sessions/$sessionId/'),
    );
    if (response.statusCode == 200) {
      final sessions = jsonDecode(response.body);
      return sessions;
    } else {
      throw Exception('Failed to load session');
    }
  }

  static Future<List<dynamic>> getParticipantTypes() async {
    final response = await http.get(Uri.parse('$baseUrl/user_types/'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load participant types');
    }
  }

  static Future<bool> deleteParticipantType(int typeId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/user_types/$typeId/delete/'),
    );
    return response.statusCode == 200;
  }

  static Future<Map<String, dynamic>> getRequiredFieldsForType(
    int typeId,
  ) async {
    final response = await http.get(
      Uri.parse('$baseUrl/user_types/$typeId/required-fields/'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load required fields');
    }
  }

  static Future<Map<String, dynamic>> getUserProfile(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/accounts/profile/$userId/'),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('Failed to load user profile');
    }
  }

  static Future<void> updateUserProfile(
    int userId,
    Map<String, dynamic> data,
  ) async {
    final response = await http.put(
      Uri.parse('$baseUrl/accounts/profile/$userId/edit/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to update profile');
    }
  }

  /// Get sessions the participant has registered for (without materials field)
  static Future<List<dynamic>> getRegisteredSessions(int participantId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/registrations/$participantId/registered-sessions/'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load registered sessions');
    }
  }

  /// Get sessions the participant has attended
  static Future<List<dynamic>> getAttendedSessions(int participantId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/registrations/$participantId/attended-sessions/'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load attended sessions');
    }
  }

  /// Get sessions where the participant has submitted feedback (with responses)
  static Future<List<dynamic>> getFeedbackSubmittedSessions(
    int participantId,
  ) async {
    final response = await http.get(
      Uri.parse('$baseUrl/registrations/$participantId/feedback-sessions/'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load feedback submitted sessions');
    }
  }

  static Future<List<dynamic>> getNotifications(int participantId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/notifications/participants/$participantId/'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load notifications');
    }
  }

  static Future<bool> markNotificationRead(int notificationId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/notifications/$notificationId/mark-read/'),
    );
    return response.statusCode == 200;
  }

  static Future<List<dynamic>> getUpcomingSessions() async {
    final response = await http.get(Uri.parse('$baseUrl/workshops/sessions/'));
    if (response.statusCode == 200) {
      final sessions = jsonDecode(response.body) as List;
      final now = DateTime.now();
      // Filter sessions with date_time in the future
      final upcoming = sessions.where((s) {
        final dt = DateTime.tryParse(s['date'] ?? '');
        return dt != null && dt.isAfter(now);
      }).toList();
      // Sort by soonest first
      upcoming.sort(
        (a, b) =>
            DateTime.parse(a['date']).compareTo(DateTime.parse(b['date'])),
      );
      return upcoming;
    } else {
      throw Exception('Failed to load upcoming sessions');
    }
  }

  static Future<List<dynamic>> getFeedbackQuestions(int sessionId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/feedback/questions/$sessionId/'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load feedback questions');
    }
  }

  static Future<bool> submitFeedbackResponse(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/feedback/responses/submit/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    return response.statusCode == 201;
  }

  static Future<Map<String, dynamic>> registerUserForSession({
    required int userId,
    required int sessionId,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/registrations/$userId/register-session/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'session_id': sessionId}),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return {
        'success': false,
        'message': 'You have already registered for this session',
      };
    }
  }

  static Future<List<dynamic>> getSessionMaterials(int sessionId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/materials/sessions/$sessionId/'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load session materials');
    }
  }

  /// Mark attendance for a session using QR code (session token and participant ID)
  static Future<Map<String, dynamic>> markAttendanceViaQR({
    required String sessionToken,
    required int participantId,
  }) async {
    final url = '$baseUrl/registrations/attendance/qr/';
    final requestBody = {
      'session_token': sessionToken,
      'participant_id': participantId,
    };

    print('Making API call to: $url');
    print('Request body: $requestBody');

    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(requestBody),
    );

    print('API Response Status: ${response.statusCode}');
    print('Response Body: ${response.body}');

    final data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return data;
    } else {
      print('Error response: $data');
      return data;
    }
  }
}
