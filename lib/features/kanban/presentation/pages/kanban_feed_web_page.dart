import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'package:kanbanboard/core/base/base_page_state.dart';
import 'package:kanbanboard/core/di/app_module.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/presentation/stores/kanban_feed_store.dart';

class KanbanFeedWebPage extends StatefulWidget {
  const KanbanFeedWebPage({super.key});

  @override
  State<KanbanFeedWebPage> createState() => _KanbanFeedWebPageState();
}

class _KanbanFeedWebPageState extends BasePageState<KanbanFeedWebPage, KanbanFeedStore> {
  @override
  KanbanFeedStore createStore() => getIt<KanbanFeedStore>();

  @override
  void initState() {
    super.initState();
    store.load();
  }

  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Задачи'),
        actions: [
          IconButton(
            tooltip: 'Обновить',
            onPressed: store.isLoading ? null : store.load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Observer(
        builder: (_) {
          if (store.isLoading && store.columnTasks == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final err = store.loadError;
          if (err != null && store.columnTasks == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(err, textAlign: TextAlign.center),
              ),
            );
          }
          final map = store.columnTasks;
          if (map == null) {
            return const Center(child: Text('Нет данных'));
          }
          if (map.isEmpty) {
            return const Center(child: Text('Нет колонок'));
          }
          final theme = Theme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (store.apiWarning != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.warning_amber_rounded, color: theme.colorScheme.onErrorContainer),
                          const SizedBox(width: 12),
                          Expanded(child: Text(store.apiWarning!)),
                        ],
                      ),
                    ),
                  ),
                ),
              if (store.apiInfo != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.info_outline, color: theme.colorScheme.primary),
                          const SizedBox(width: 12),
                          Expanded(child: Text(store.apiInfo!)),
                        ],
                      ),
                    ),
                  ),
                ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final entry in map.entries)
                        Expanded(
                          child: _ColumnBlock(
                            title: entry.key.name,
                            tasks: entry.value,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ColumnBlock extends StatelessWidget {
  const _ColumnBlock({
    required this.title,
    required this.tasks,
  });

  final String title;
  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              itemCount: tasks.length,
              itemBuilder: (context, i) {
                final t = tasks[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: theme.colorScheme.outlineVariant),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(t.name, style: theme.textTheme.bodyLarge),
                          const SizedBox(height: 4),
                          Text(
                            'Порядок: ${t.order}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
