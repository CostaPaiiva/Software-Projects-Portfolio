import 'dart:convert';

String extractApiError(Object body, {String fallback = 'Erro ao comunicar com a API.'}) {
  try {
    final decoded = body is String ? jsonDecode(body) : body;
    if (decoded is Map<String, dynamic>) {
      final message = decoded['message'] ?? decoded['error'];
      if (message != null) return message.toString();

      final issues = decoded['issues'] ?? decoded['errors'];
      if (issues is List && issues.isNotEmpty) return issues.first.toString();
    }
  } catch (_) {
    // Keep the user-facing fallback when the API returns plain text or invalid JSON.
  }

  return fallback;
}
