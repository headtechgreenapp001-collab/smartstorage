import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/providers.dart';

class AppSettings {
  const AppSettings({
    required this.onboardingCompleted,
    required this.cloudSyncConsent,
    required this.autoSync,
    required this.apiBaseUrl,
  });

  final bool onboardingCompleted;
  final bool cloudSyncConsent;
  final bool autoSync;
  final String apiBaseUrl;

  AppSettings copyWith({
    bool? onboardingCompleted,
    bool? cloudSyncConsent,
    bool? autoSync,
    String? apiBaseUrl,
  }) =>
      AppSettings(
        onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
        cloudSyncConsent: cloudSyncConsent ?? this.cloudSyncConsent,
        autoSync: autoSync ?? this.autoSync,
        apiBaseUrl: apiBaseUrl ?? this.apiBaseUrl,
      );
}

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() {
    final p = ref.read(sharedPrefsProvider);
    return AppSettings(
      onboardingCompleted: p.getBool(AppConstants.prefOnboardingDone) ?? false,
      cloudSyncConsent: p.getBool(AppConstants.prefCloudSyncConsent) ?? false,
      autoSync: p.getBool(AppConstants.prefAutoSync) ?? false,
      apiBaseUrl: p.getString(AppConstants.prefApiBaseUrl) ?? AppConfig.apiBaseUrl,
    );
  }

  Future<void> completeOnboarding({required bool cloudConsent}) async {
    final p = ref.read(sharedPrefsProvider);
    await p.setBool(AppConstants.prefCloudSyncConsent, cloudConsent);
    await p.setBool(AppConstants.prefAutoSync, cloudConsent);
    await p.setBool(AppConstants.prefOnboardingDone, true);
    state = state.copyWith(
      onboardingCompleted: true,
      cloudSyncConsent: cloudConsent,
      autoSync: cloudConsent,
    );
  }

  Future<void> setCloudSyncConsent(bool value) async {
    final p = ref.read(sharedPrefsProvider);
    await p.setBool(AppConstants.prefCloudSyncConsent, value);
    if (!value) await p.setBool(AppConstants.prefAutoSync, false);
    state = state.copyWith(
      cloudSyncConsent: value,
      autoSync: value ? state.autoSync : false,
    );
  }

  Future<void> setAutoSync(bool value) async {
    if (!state.cloudSyncConsent) return;
    await ref.read(sharedPrefsProvider).setBool(AppConstants.prefAutoSync, value);
    state = state.copyWith(autoSync: value);
  }

  Future<void> setApiBaseUrl(String url) async {
    final clean = url.trim();
    await ref.read(sharedPrefsProvider).setString(AppConstants.prefApiBaseUrl, clean);
    state = state.copyWith(apiBaseUrl: clean);
  }
}

final settingsProvider =
    NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);
