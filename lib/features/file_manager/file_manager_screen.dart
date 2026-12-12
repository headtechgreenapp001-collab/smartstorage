import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/formatters.dart';
import '../../data/database/app_database.dart';
import '../dashboard/dashboard_providers.dart';

class FileManagerScreen extends StatelessWidget {
  const FileManagerScreen({super.key});

  static const _tabs = <(String, String?, bool)>[
    ('All files', null, false),
    ('Images', 'image', false),
    ('Videos', 'video', false),
    ('Audio', 'audio', false),
    ('Documents', 'document', false),
    ('Archives', 'archive', false),
    ('Large files', null, true),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Files'),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [for (final t in _tabs) Tab(text: t.$1)],
          ),
        ),
        body: TabBarView(
          children: [
            for (final t in _tabs) _FileList(category: t.$2, large: t.$3),
          ],
        ),
      ),
    );
  }
}

class _FileList extends ConsumerStatefulWidget {
  const _FileList({required this.category, required this.large});
  final String? category;
  final bool large;

  @override
  ConsumerState<_FileList> createState() => _FileListState();
}

class _FileListState extends ConsumerState<_FileList> with AutomaticKeepAliveClientMixin {
  static const _filters = <(String, int)>[
    ('> 100 MB', 100 * 1024 * 1024),
    ('> 500 MB', 500 * 1024 * 1024),
    ('> 1 GB', 1024 * 1024 * 1024),
    ('> 5 GB', 5 * 1024 * 1024 * 1024),
  ];
  int _limit = 200;
  int _filter = 0;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final minSize = widget.large ? _filters[_filter].$2 : null;
    final files = ref.watch(filesProvider((widget.category, minSize, _limit)));

    return Column(
      children: [
        if (widget.large)
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(12),
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => ChoiceChip(
                label: Text(_filters[i].$1),
                selected: _filter == i,
                onSelected: (_) => setState(() => _filter = i),
              ),
            ),
          ),
        Expanded(
          child: files.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (list) {
              if (list.isEmpty) return const _Empty();
              return NotificationListener<ScrollNotification>(
                onNotification: (n) {
                  if (n.metrics.pixels > n.metrics.maxScrollExtent - 400 &&
                      list.length >= _limit) {
                    setState(() => _limit += 200);
                  }
                  return false;
                },
                child: ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (_, i) => _FileTile(file: list[i]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

IconData _iconFor(String c) => switch (c) {
      'image' => Icons.image_outlined,
      'video' => Icons.movie_outlined,
      'audio' => Icons.audiotrack_outlined,
      'document' => Icons.description_outlined,
      'archive' => Icons.folder_zip_outlined,
      'apk' => Icons.android_rounded,
      _ => Icons.insert_drive_file_outlined,
    };

class _FileTile extends StatelessWidget {
  const _FileTile({required this.file});
  final FileEntity file;

  @override
  Widget build(BuildContext context) => ListTile(
        leading: Icon(_iconFor(file.category)),
        title: Text(file.fileName, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text('${formatBytes(file.sizeBytes)} · ${formatDateTime(file.modifiedAt)}'),
        trailing: Icon(
          file.syncStatus == 'synced' ? Icons.cloud_done_outlined : Icons.schedule_rounded,
          size: 18,
        ),
      );
}

class _Empty extends StatelessWidget {
  const _Empty();
  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.folder_open_rounded, size: 56, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: 12),
            Text('No files here', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            const Text('Grant storage access on the Dashboard to build the index.',
                textAlign: TextAlign.center),
          ]),
        ),
      );
}
