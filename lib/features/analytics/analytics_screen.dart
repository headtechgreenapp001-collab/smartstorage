import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/formatters.dart';
import '../dashboard/dashboard_providers.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(categoryStatsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: stats.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (list) {
          if (list.isEmpty) return const Center(child: Text('Nothing indexed yet'));
          final maxBytes = list.map((e) => e.totalBytes).fold<int>(1, (a, b) => b > a ? b : a);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Indexed files by category', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              for (final s in list)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(s.category[0].toUpperCase() + s.category.substring(1)),
                      Text('${s.count} files · ${formatBytes(s.totalBytes)}'),
                    ]),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: s.totalBytes / maxBytes,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ]),
                ),
              const SizedBox(height: 8),
              Text('Sizes reflect indexed metadata only, not total device usage.',
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          );
        },
      ),
    );
  }
}
