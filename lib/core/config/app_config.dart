/// Environment configuration. The API base URL is a placeholder until Phase 5.
/// Never put database credentials or shared API secrets here.
class AppConfig {
  AppConfig._();

  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://greenchat.pk/287/vps/smartstorage/backend/public/index.php',
// sync: '$baseUrl/api/sync'
  );
}
