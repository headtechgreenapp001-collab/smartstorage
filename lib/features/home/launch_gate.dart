import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../permissions/permission_controllers.dart';
import '../sync/sync_providers.dart';

/// Runs the "app opened" flow once after the first frame, so the dashboard
/// is shown immediately from cached SQLite data (no waiting for network).
class LaunchGate extends ConsumerStatefulWidget {
  const LaunchGate({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<LaunchGate> createState() => _LaunchGateState();
}

class _LaunchGateState extends ConsumerState<LaunchGate> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(orchestratorProvider).onAppLaunch();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Returning from a permission/settings screen: pick up new access.
      ref.read(permissionProvider.notifier).refresh().then((_) {
        ref.read(orchestratorProvider).scanIfNeeded().catchError((_) => false);
      });
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
