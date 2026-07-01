
// Base URL configuravel para a API.
// Default local:
// - Android emulator: 10.0.2.2
// - iOS simulator / desktop: sobrescreva com --dart-define=API_BASE_URL=http://localhost:3333
// - Dispositivo fisico: use o IP local da sua maquina
const String apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:3333',
);
