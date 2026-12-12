class AppConstants {
  AppConstants._();

  static const appName = 'Smart Storage Analyzer';
  static const appVersion = '1.0.0';
  static const platform = 'android';
  static const schemaVersion = 1;
  static const maxBatchSize = 500;
  static const scanPageSize = 1000;
  static const maxRetries = 10;
  static const reconcileInterval = Duration(hours: 6);

  // SharedPreferences keys (non-secret values only).
  static const prefDeviceUuid = 'device_uuid';
  static const prefDeviceCreatedAt = 'device_uuid_created_at';
  static const prefOnboardingDone = 'onboarding_completed';
  static const prefCloudSyncConsent = 'cloud_sync_consent';
  static const prefAutoSync = 'auto_sync_enabled';
  static const prefApiBaseUrl = 'api_base_url';
  static const prefBackoffUntil = 'sync_backoff_until_ms';
  static const prefSyncFailures = 'sync_consecutive_failures';

  // Secure storage keys (credentials).
  static const secureDeviceToken = 'device_api_token';
  static const secureEnrollmentCode = 'enrollment_code';
}
