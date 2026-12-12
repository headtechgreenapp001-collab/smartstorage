import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/formatters.dart';
import '../device_identity/device_identity_provider.dart';
import '../permissions/permission_controllers.dart';
import '../scan_history/scan_history_screen.dart';
import '../sync/sync_providers.dart';
import 'dashboard_providers.dart';
import 'sync_ui_status.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final identity = ref.watch(deviceIdentityProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(storageStatsProvider);
          await ref.read(permissionProvider.notifier).refresh();
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            const _SyncCard(),
            const SizedBox(height: 12),
            const _AccessCard(),
            const SizedBox(height: 12),
            identity.when(
              data: (d) => _DeviceCard(uuid: d.uuid),
              loading: () => const _Loading(),
              error: (e, _) => _Message('Device identity unavailable: $e'),
            ),
            const SizedBox(height: 12),
            const _StorageCard(),
            const SizedBox(height: 12),
            const _IndexCard(),
          ],
        ),
      ),
    );
  }
}

class _SyncCard extends ConsumerWidget {
  const _SyncCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(syncStatusProvider);
    final info = ref.watch(deviceInfoProvider).valueOrNull;
    final pending = ref.watch(pendingCountProvider).valueOrNull ?? 0;
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: cs.primaryContainer,
                child: Icon(status.icon, color: cs.onPrimaryContainer),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Sync status', style: Theme.of(context).textTheme.labelMedium),
                  Text(status.label, style: Theme.of(context).textTheme.titleLarge),
                ]),
              ),
            ]),
            const SizedBox(height: 12),
            _Metric(
              label: 'Server registration',
              value: switch (info?.serverRegistrationStatus) {
                'registered' => 'Registered',
                'rejected' => 'Rejected by server',
                'revoked' => 'Revoked',
                _ => 'Not registered',
              },
            ),
            _Metric(label: 'Pending changes', value: '$pending'),
            _Metric(label: 'Last API check', value: formatDateTime(info?.lastApiCheckAt)),
            _Metric(label: 'Last successful sync', value: formatDateTime(info?.lastSuccessfulSyncAt)),
          ],
        ),
      ),
    );
  }
}

class _AccessCard extends ConsumerWidget {
  const _AccessCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perm = ref.watch(permissionProvider);
    final folders = ref.watch(foldersProvider).valueOrNull ?? const [];
    final scanState = ref.watch(scanStateProvider).valueOrNull;
    final progress = ref.watch(scanProgressProvider);

    return perm.when(
      loading: () => const _Loading(),
      error: (e, _) => _Message('Permission check failed: $e'),
      data: (p) {
        final hasAccess = p.hasMediaAccess || folders.isNotEmpty;
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Icon(hasAccess ? Icons.lock_open_rounded : Icons.lock_outline_rounded),
                  const SizedBox(width: 8),
                  Text('Storage access', style: Theme.of(context).textTheme.titleMedium),
                  const Spacer(),
                  Chip(
                    label: Text(hasAccess ? p.accessMode : 'Permission required'),
                    visualDensity: VisualDensity.compact,
                  ),
                ]),
                const SizedBox(height: 8),
                if (scanState?.scanStatus == 'scanning')
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(children: [
                      const SizedBox(
                          width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                      const SizedBox(width: 12),
                      Text('Scanning… $progress files'),
                    ]),
                  ),
                if (!p.hasMediaAccess)
                  FilledButton.icon(
                    onPressed: () async {
                      await ref.read(permissionProvider.notifier).requestMedia();
                      await ref.read(orchestratorProvider).scanIfNeeded();
                    },
                    icon: const Icon(Icons.photo_library_outlined),
                    label: const Text('Allow media access'),
                  ),
                const SizedBox(height: 8),
                Text(
                  'Media access lists photos, videos and audio. Documents, archives and '
                  'APKs need "All files access" or a folder you pick.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                Wrap(spacing: 8, children: [
                  OutlinedButton(
                    onPressed: () => ref.read(foldersProvider.notifier).add().then(
                        (_) => ref.read(orchestratorProvider).scanIfNeeded()),
                    child: const Text('Add folder'),
                  ),
                  if (!p.allFiles)
                    OutlinedButton(
                      onPressed: () => _confirmAllFiles(context, ref),
                      child: const Text('All files access'),
                    ),
                ]),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _confirmAllFiles(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('All files access'),
        content: const Text(
          'Android will open a settings page. Granting this lets the app list the '
          'names, sizes and dates of all files so it can show documents, archives and '
          'APKs. File contents are never read or uploaded. You can revoke it at any time.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Open settings')),
        ],
      ),
    );
    if (ok == true) await ref.read(permissionProvider.notifier).openAllFilesSettings();
  }
}

class _DeviceCard extends StatelessWidget {
  const _DeviceCard({required this.uuid});
  final String uuid;

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.fingerprint_rounded),
              const SizedBox(width: 8),
              Text('Device ID', style: Theme.of(context).textTheme.titleMedium),
              const Spacer(),
              IconButton(
                tooltip: 'Copy Device ID',
                icon: const Icon(Icons.copy_rounded),
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: uuid));
                  if (context.mounted) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(const SnackBar(content: Text('Device ID copied')));
                  }
                },
              ),
            ]),
            SelectableText(uuid, style: const TextStyle(fontFamily: 'monospace', fontSize: 15)),
            const SizedBox(height: 8),
            Text('Identifies this installation only; it is not a password.',
                style: Theme.of(context).textTheme.bodySmall),
          ]),
        ),
      );
}

class _StorageCard extends ConsumerWidget {
  const _StorageCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(storageStatsProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Device storage', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          stats.when(
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const Text('Storage information unavailable'),
            data: (s) => s == null
                ? const Text('Storage information unavailable on this device')
                : Column(children: [
                    LinearProgressIndicator(
                      value: s.usedBytes / s.totalBytes,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 12),
                    _Metric(label: 'Total', value: formatBytes(s.totalBytes)),
                    _Metric(label: 'Used', value: formatBytes(s.usedBytes)),
                    _Metric(label: 'Free', value: formatBytes(s.freeBytes)),
                  ]),
          ),
        ]),
      ),
    );
  }
}

class _IndexCard extends ConsumerWidget {
  const _IndexCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(indexStatsProvider).valueOrNull;
    final scan = ref.watch(scanStateProvider).valueOrNull;
    final last = scan?.lastReconciliationAt ?? scan?.lastFullScanAt;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text('Indexed files', style: Theme.of(context).textTheme.titleMedium),
            const Spacer(),
            TextButton(
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute<void>(builder: (_) => const ScanHistoryScreen())),
              child: const Text('Scan history'),
            ),
          ]),
          _Metric(label: 'File count', value: scan?.initialScanCompleted == true ? '${stats?.count ?? 0}' : 'Not scanned'),
          _Metric(
              label: 'Indexed files total size',
              value: scan?.initialScanCompleted == true ? formatBytes(stats?.totalBytes ?? 0) : 'Not scanned'),
          _Metric(label: 'Last scan', value: formatDateTime(last)),
          const SizedBox(height: 8),
          Text(
            'Indexed size is the sum of the files this app can see. It is not the same '
            'as device-wide used storage.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ]),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Flexible(child: Text(label)),
          const SizedBox(width: 12),
          Flexible(child: Text(value, textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.w600))),
        ]),
      );
}

class _Loading extends StatelessWidget {
  const _Loading();
  @override
  Widget build(BuildContext context) => const Card(
        child: Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator())),
      );
}

class _Message extends StatelessWidget {
  const _Message(this.text);
  final String text;
  @override
  Widget build(BuildContext context) =>
      Card(child: Padding(padding: const EdgeInsets.all(20), child: Text(text)));
}

