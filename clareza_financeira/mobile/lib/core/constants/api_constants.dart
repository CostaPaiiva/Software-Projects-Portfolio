
// Base URL configuravel para a API.
// Default local:
// - Celular fisico na mesma rede Wi-Fi: use o IP local da maquina
// - Android emulator: sobrescreva com --dart-define=API_BASE_URL=http://10.0.2.2:3333/api
// - iOS simulator / desktop: sobrescreva com --dart-define=API_BASE_URL=http://localhost:3333/api
// - Dispositivo fisico: use o IP local da sua maquina
const String apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://192.168.1.13:3333/api',
);
