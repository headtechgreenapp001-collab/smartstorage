import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/providers.dart';
import '../../core/utils/formatters.dart';
import '../dashboard/dashboard_providers.dart';
import '../permissions/permission_controllers.dart';
import '../scan_history/scan_history_screen.dart';
import '../sync/sync_providers.dart';
import 'app_settings.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final n = ref.read(settingsProvider.notifier);
    final perm = ref.watch(permissionProvider).valueOrNull;
    final folders = ref.watch(foldersProvider).valueOrNull ?? const [];
    final latest = ref.watch(latestSyncProvider).valueOrNull;

    void snack(String m) =>
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const _Header('Cloud synchronization'),
          SwitchListTile(
            title: const Text('Allow cloud sync of file metadata'),
            subtitle: const Text('Only names, sizes, types and dates. Never file contents.'),
            value: s.cloudSyncConsent,
            onChanged: (v) async {
              await n.setCloudSyncConsent(v);
              if (v) ref.read(orchestratorProvider).manualSync();
            },
          ),
          SwitchListTile(
            title: const Text('Automatic sync'),
            subtitle: const Text('When the app opens and in the background.'),
            value: s.autoSync,
            onChanged: s.cloudSyncConsent ? n.setAutoSync : null,
          ),
          ListTile(
            leading: const Icon(Icons.dns_outlined),
            title: const Text('Server URL'),
            subtitle: Text(s.apiBaseUrl),
            onTap: () async {
              final v = await _prompt(context, 'Server URL', s.apiBaseUrl, hint: 'https://example.com');
              if (v != null) await n.setApiBaseUrl(v);
            },
          ),
          ListTile(
            leading: const Icon(Icons.key_outlined),
            title: const Text('Enrollment code'),
            subtitle: const Text('Only needed if the server requires one'),
            onTap: () async {
              final v = await _prompt(context, 'Enrollment code', '', obscure: true);
              if (v != null) {
                await ref.read(secureStoreProvider).write(AppConstants.secureEnrollmentCode, v);
                snack('Saved securely on this device');
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.sync_rounded),
            title: const Text('Manual sync'),
            enabled: s.cloudSyncConsent,
            onTap: () async {
              final r = await ref.read(syncServiceProvider).run(manual: true);
              snack(r.message ?? 'Sync: ${r.outcome.name}');
            },
          ),
          ListTile(
            leading: const Icon(Icons.history_rounded),
            title: const Text('Last sync details'),
            subtitle: Text(latest == null
                ? 'No sync yet'
                : '${latest.syncStatus} · sent ${latest.objectsSent}, acknowledged ${latest.objectsAcknowledged}'
                    '${latest.errorMessage != null ? '\n${latest.errorMessage}' : ''}\n'
                    '${formatDateTime(latest.syncStartedAt)}'),
            isThreeLine: latest?.errorMessage != null,
          ),
          ListTile(
            leading: const Icon(Icons.link_off_rounded),
            title: const Text('Revoke this device on the server'),
            subtitle: const Text('Invalidates the credential; re-enrollment needed'),
            enabled: s.cloudSyncConsent,
            onTap: () async {
              try {
                await ref.read(syncServiceProvider).revokeCredential();
                snack('Credential revoked');
              } catch (e) {
                snack('Revocation failed: $e');
              }
            },
          ),
          const _Header('Storage'),
          ListTile(
            leading: const Icon(Icons.folder_rounded),
            title: const Text('Storage access mode'),
            subtitle: Text(perm == null ? '…' : perm.accessMode),
          ),
          ListTile(
            leading: const Icon(Icons.folder_special_outlined),
            title: const Text('Selected folders'),
            subtitle: Text(folders.isEmpty ? 'None' : '${folders.length} folder(s)'),
            trailing: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => ref.read(foldersProvider.notifier).add(),
            ),
          ),
          for (final f in folders)
            ListTile(
              dense: true,
              title: Text(Uri.decodeFull(f), maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => ref.read(foldersProvider.notifier).remove(f),
              ),
            ),
          ListTile(
            leading: const Icon(Icons.shield_outlined),
            title: const Text('Permissions'),
            subtitle: const Text('Request media access / open all-files settings'),
            onTap: () async {
              if (perm?.hasMediaAccess != true) {
                await ref.read(permissionProvider.notifier).requestMedia();
              } else {
                await ref.read(permissionProvider.notifier).openAllFilesSettings();
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.refresh_rounded),
            title: const Text('Full rescan'),
            subtitle: const Text('Re-lists files and uploads only what changed'),
            onTap: () async {
              snack('Rescan started');
              await ref.read(orchestratorProvider).fullRescan();
            },
          ),
          ListTile(
            leading: const Icon(Icons.manage_search_rounded),
            title: const Text('Scan history'),
            onTap: () => Navigator.push(
                context, MaterialPageRoute<void>(builder: (_) => const ScanHistoryScreen())),
          ),
          const _Header('About'),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Privacy information'),
            onTap: () => showDialog<void>(context: context, builder: (_) => const _PrivacyDialog()),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline_rounded),
            title: Text(AppConstants.appName),
            subtitle: Text('Version ${AppConstants.appVersion}'),
          ),
        ],
      ),
    );
  }

  Future<String?> _prompt(BuildContext context, String title, String initial,
      {String? hint, bool obscure = false}) {
    final c = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: c,
          obscureText: obscure,
          autofocus: true,
          decoration: InputDecoration(hintText: hint),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, c.text.trim()), child: const Text('Save')),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
        child: Text(text,
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: Theme.of(context).colorScheme.primary)),
      );
}

class _PrivacyDialog extends StatelessWidget {
  const _PrivacyDialog();
  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Privacy'),
        content: const SingleChildScrollView(
          child: Text(
            '• The app works fully offline; the server is optional.\n\n'
            '• If you allow cloud sync, only file metadata is uploaded: name, extension, '
            'size, category, dates and a device-local reference (content URI).\n\n'
            '• File contents and file-system paths are never uploaded.\n\n'
            '• Your Device ID is a random identifier for this installation. It uses no IMEI, '
            'MAC address, serial number or advertising ID, and it is not a password.\n\n'
            '• The server issues a separate credential to this device, stored in Android '
            'secure storage. You can revoke it from Settings.\n\n'
            '• You can turn cloud sync off at any time.',
          ),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
      );
}
