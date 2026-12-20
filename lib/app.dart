
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_shell.dart';
import 'features/home/launch_gate.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/settings/app_settings.dart';
import 'features/sync/transfer_host.dart';

class SmartStorageApp extends ConsumerWidget {
  const SmartStorageApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final done = ref.watch(
      settingsProvider.select((s) => s.onboardingCompleted),
    );

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: done
          ? TransferHost(
        child: LaunchGate(
          child: HomeShell(),
        ),
      )
          : const OnboardingScreen(),
    );
  }
}
