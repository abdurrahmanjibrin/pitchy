import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../../data/models/practice_session.dart';

/// Non-destructive REST API client for syncing PITCHY sessions to FastAPI backend.
/// Configure via: --dart-define=API_BASE_URL=https://your-fastapi-url.onrender.com
class BackendApiService {
  static const String _defaultBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );

  final String baseUrl;

  const BackendApiService({String? baseUrl})
      : baseUrl = baseUrl ?? _defaultBaseUrl;

  bool get isConfigured => baseUrl.trim().isNotEmpty;

  String get _cleanBaseUrl =>
      baseUrl.endsWith('/') ? baseUrl.substring(0, baseUrl.length - 1) : baseUrl;

  Future<bool> checkHealth() async {
    if (!isConfigured) return false;
    try {
      final resp = await http
          .get(Uri.parse('$_cleanBaseUrl/health'))
          .timeout(const Duration(seconds: 8));
      return resp.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Future<void> syncUser({required String id, required String name}) async {
    if (!isConfigured) return;
    try {
      await http
          .post(
            Uri.parse('$_cleanBaseUrl/api/v1/users/sync'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'id': id, 'name': name}),
          )
          .timeout(const Duration(seconds: 10));
    } catch (e) {
      debugPrint('BackendApiService.syncUser skipped: $e');
    }
  }

  Future<void> syncSession(PracticeSession session) async {
    if (!isConfigured) return;
    try {
      final payload = {
        'id': session.id,
        'user_id': session.userId,
        'title': session.title,
        'topic': session.topic,
        'mode': session.mode,
        'challenge_type': session.challengeType,
        'challenge_id': session.challengeId,
        'challenge_prompt': session.challengePrompt,
        'required_words_json': jsonEncode(session.requiredWords),
        'audience_profile_json': session.audienceProfile != null
            ? jsonEncode(session.audienceProfile)
            : null,
        'preparation_seconds': session.preparationSeconds,
        'target_duration': session.targetDuration,
        'actual_duration': session.actualDuration,
        'recording_type': session.recordingType,
        'transcript': session.transcript,
        'total_words': session.totalWords,
        'speaking_pace': session.speakingPace,
        'filler_count': session.fillerCount,
        'delivery_score': session.deliveryScore,
        'content_score': session.contentScore,
        'body_language_score': session.bodyLanguageScore,
        'overall_score': session.overallScore,
        'evaluation_json': session.evaluation != null
            ? jsonEncode(session.evaluation!.toMap())
            : null,
        'body_language_eval_json': session.bodyLanguageEvaluation != null
            ? jsonEncode(session.bodyLanguageEvaluation!.toMap())
            : null,
        'created_at': session.createdAt.toIso8601String(),
      };

      await http
          .post(
            Uri.parse('$_cleanBaseUrl/api/v1/sessions'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(payload),
          )
          .timeout(const Duration(seconds: 12));
    } catch (e) {
      debugPrint('BackendApiService.syncSession skipped: $e');
    }
  }

  Future<void> deleteSession(String sessionId) async {
    if (!isConfigured) return;
    try {
      await http
          .delete(Uri.parse('$_cleanBaseUrl/api/v1/sessions/$sessionId'))
          .timeout(const Duration(seconds: 10));
    } catch (e) {
      debugPrint('BackendApiService.deleteSession skipped: $e');
    }
  }
}
