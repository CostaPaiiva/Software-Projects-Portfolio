
// Base URL configuravel para a API.
//
// Exemplos:
// - Android emulator: --dart-define=API_BASE_URL=http://10.0.2.2:3333
// - iOS simulator / desktop: --dart-define=API_BASE_URL=http://localhost:3333
// - Dispositivo fisico: --dart-define=API_BASE_URL=http://SEU_IP_LOCAL:3333
// - Deploy publico: --dart-define=API_BASE_URL=https://seu-backend.com
//
// O sufixo /api e adicionado automaticamente quando ausente.
final String apiBaseUrl = _resolveApiBaseUrl();

String _resolveApiBaseUrl() {
  const rawValue = String.fromEnvironment('API_BASE_URL');
  final normalized = rawValue.trim();

  if (normalized.isEmpty) {
    return 'http://10.0.2.2:3333/api';
  }

  final uri = Uri.tryParse(normalized);
  if (uri == null || !uri.hasScheme || (uri.scheme != 'http' && uri.scheme != 'https')) {
    throw StateError(
      'API_BASE_URL invalida. Use uma URL http/https, por exemplo '
      'http://10.0.2.2:3333 ou https://seu-backend.com.',
    );
  }

  final base = normalized.replaceAll(RegExp(r'/$'), '');
  return base.endsWith('/api') ? base : '$base/api';
}
