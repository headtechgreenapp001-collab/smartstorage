import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/formatters.dart';
import '../dashboard/dashboard_providers.dart';

class ScanHistoryScreen extends ConsumerWidget {
  const ScanHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(scanHistoryProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Scan history')),
      body: history.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (list) => list.isEmpty
            ? const Center(child: Text('No scans yet'))
            : ListView.separated(
                itemCount: list.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final h = list[i];
                  return ListTile(
                    title: Text('${h.scanType == 'full' ? 'Full scan' : 'Reconciliation'} · ${formatDateTime(h.scanDate)}'),
                    subtitle: Text(
                      '${h.totalFiles} files · +${h.addedFiles} new · ~${h.updatedFiles} changed · '
                      '-${h.removedFiles} removed · ${(h.scanDurationMs / 1000).toStringAsFixed(1)} s',
                    ),
                  );
                },
              ),
      ),
    );
  }
}
