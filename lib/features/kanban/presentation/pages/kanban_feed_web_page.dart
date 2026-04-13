import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'package:kanbanboard/core/base/base_page_state.dart';
import 'package:kanbanboard/core/di/app_module.dart';
import 'package:kanbanboard/core/theme/app_colors.dart';
import 'package:kanbanboard/features/kanban/domain/entities/task.dart';
import 'package:kanbanboard/features/kanban/presentation/stores/kanban_feed_store.dart';

const double _kanbanColumnWidth = 300;

const double _editTaskNameDialogWidth = 400;

class KanbanFeedWebPage extends StatefulWidget {
  const KanbanFeedWebPage({super.key});

  @override
  State<KanbanFeedWebPage> createState() => _KanbanFeedWebPageState();
}

class _KanbanFeedWebPageState extends BasePageState<KanbanFeedWebPage, KanbanFeedStore> {
  final ScrollController _kanbanHScroll = ScrollController();

  Color _columnBackgroundColor(int columnIndex) =>
      AppColors.kanbanColumnTints[columnIndex % AppColors.kanbanColumnTints.length];

  @override
  KanbanFeedStore createStore() => getIt<KanbanFeedStore>();

  @override
  void initState() {
    super.initState();
    store.load();
  }

  @override
  void dispose() {
    _kanbanHScroll.dispose();
    super.dispose();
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
          final map = store.columnTasks;
          if (map == null) {
            return const Center(child: Text('Нет данных'));
          }
          if (map.isEmpty) {
            return const Center(child: Text('Нет колонок'));
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Scrollbar(
                  controller: _kanbanHScroll,
                  thumbVisibility: true,
                  child: Listener(
                    onPointerSignal: (signal) {
                      if (signal is PointerScrollEvent) {
                        final dy = signal.scrollDelta.dy;
                        if (dy == 0 || !_kanbanHScroll.hasClients) return;
                        final p = _kanbanHScroll.position;
                        final next = (p.pixels + dy).clamp(
                          p.minScrollExtent,
                          p.maxScrollExtent,
                        );
                        _kanbanHScroll.jumpTo(next);
                      }
                    },
                    child: ListView.separated(
                      controller: _kanbanHScroll,
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.all(8),
                      itemCount: map.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final entry = map.entries.elementAt(index);
                        return SizedBox(
                          width: _kanbanColumnWidth,
                          child: _ColumnBlock(
                            columnTint: _columnBackgroundColor(index),
                            title: entry.key.name,
                            tasks: entry.value,
                            onSaveTaskName: (task, name) =>
                                store.updateTaskName(task.indicatorToMoId, name),
                          ),
                        );
                      },
                    ),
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
    required this.columnTint,
    required this.title,
    required this.tasks,
    required this.onSaveTaskName,
  });

  final Color columnTint;
  final String title;
  final List<Task> tasks;
  final Future<void> Function(Task task, String newName) onSaveTaskName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      clipBehavior: Clip.antiAlias,
      color: columnTint,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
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
                  child: _KanbanTaskCard(
                    task: t,
                    theme: theme,
                    columnTint: columnTint,
                    onEdit: () => _showEditTaskNameDialog(
                      context,
                      t,
                      (name) => onSaveTaskName(t, name),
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

class _KanbanTaskCard extends StatefulWidget {
  const _KanbanTaskCard({
    required this.task,
    required this.theme,
    required this.columnTint,
    required this.onEdit,
  });

  final Task task;
  final ThemeData theme;
  final Color columnTint;
  final VoidCallback onEdit;

  @override
  State<_KanbanTaskCard> createState() => _KanbanTaskCardState();
}

class _KanbanTaskCardState extends State<_KanbanTaskCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.task;
    final theme = widget.theme;
    final showEditOnHover = kIsWeb;

    final cardFill = Color.alphaBlend(
      theme.colorScheme.surface.withValues(alpha: 0.9),
      widget.columnTint,
    );

    Widget content = Card(
      color: cardFill,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.65)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(t.name, style: theme.textTheme.bodyLarge),
                ),
                if (showEditOnHover)
                  SizedBox(
                    width: 40,
                    child: Align(
                      alignment: Alignment.topRight,
                      child: AnimatedOpacity(
                        opacity: _hover ? 1 : 0,
                        duration: const Duration(milliseconds: 120),
                        curve: Curves.easeOut,
                        child: IgnorePointer(
                          ignoring: !_hover,
                          child: IconButton(
                            tooltip: 'Редактировать',
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                            icon: Icon(
                              Icons.edit_outlined,
                              size: 20,
                              color: theme.colorScheme.primary,
                            ),
                            onPressed: widget.onEdit,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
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
    );

    if (!showEditOnHover) {
      return content;
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: content,
    );
  }
}

Future<void> _showEditTaskNameDialog(
  BuildContext context,
  Task task,
  Future<void> Function(String newName) onSave,
) async {
  final controller = TextEditingController(text: task.name);
  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Редактировать название'),
      content: SizedBox(
        width: _editTaskNameDialogWidth,
        child: TextField(
          controller: controller,
          autofocus: true,
          maxLines: 3,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Название',
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Отмена'),
        ),
        FilledButton(
          onPressed: () async {
            final name = controller.text.trim();
            if (name.isEmpty) return;
            await onSave(name);
            if (!ctx.mounted) return;
            Navigator.of(ctx).pop();
          },
          child: const Text('Сохранить'),
        ),
      ],
    ),
  );
  controller.dispose();
}
