import 'dart:async';

import 'package:drag_and_drop_lists/drag_and_drop_lists.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'package:kanbanboard/core/base/base_page_state.dart';
import 'package:kanbanboard/core/di/app_module.dart';
import 'package:kanbanboard/core/theme/app_colors.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_card_ui.dart';
import 'package:kanbanboard/features/kanban/presentation/models/kanban_board_column_ui.dart';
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
    final theme = Theme.of(context);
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
          if (store.isLoading && store.columns == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final columns = store.columns;
          if (columns == null) {
            return const Center(child: Text('Нет данных'));
          }
          if (columns.isEmpty) {
            return const Center(child: Text('Нет колонок'));
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Scrollbar(
                  controller: _kanbanHScroll,
                  thumbVisibility: true,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: DragAndDropLists(
                      scrollController: _kanbanHScroll,
                      axis: Axis.horizontal,
                      /// Обязательно для горизонтального режима: в пакете `listPadding!` (см. drag_and_drop_list.dart ~105).
                      listPadding: EdgeInsets.zero,
                      listWidth: _kanbanColumnWidth,
                      listDivider: const SizedBox(width: 8),
                      listDividerOnLastChild: false,
                      lastListTargetSize: 48,
                      /// Невидимая цель Draggable; видимая иконка — в [_KanbanTaskCard] (отступ 16 от краёв).
                      itemDragHandle: _buildInvisibleDragHandle(theme),
                      /// При наличии [itemDragHandle] перетаскивание идёт с ручки; значение почти не используется.
                      itemDragOnLongPress: true,
                      listDragOnLongPress: true,
                      removeTopPadding: true,
                      onItemReorder: (oldItemIndex, oldListIndex, newItemIndex, newListIndex) {
                        unawaited(
                          store.reorderTaskAfterDrag(
                            oldItemIndex: oldItemIndex,
                            oldListIndex: oldListIndex,
                            newItemIndex: newItemIndex,
                            newListIndex: newListIndex,
                          ),
                        );
                      },
                      onListReorder: store.reorderBoardColumns,
                      children: [
                        for (var listIndex = 0; listIndex < columns.length; listIndex++)
                          _buildKanbanDragColumn(
                            theme: theme,
                            column: columns[listIndex],
                            listIndex: listIndex,
                          ),
                      ],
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

  Color _columnBackgroundColor(int columnIndex) =>
      AppColors.kanbanColumnTints[columnIndex % AppColors.kanbanColumnTints.length];

  /// [context] — из [State], не из замыкания [Observer]; перед диалогом проверяем [mounted].
  void _openEditTaskDialog(KanbanBoardCardUi card) {
    if (!mounted) return;
    _showEditTaskNameDialog(
      context,
      initialName: card.name,
      onSave: (name) => store.updateTaskName(card.indicatorToMoId, name),
    );
  }

  DragAndDropList _buildKanbanDragColumn({
    required ThemeData theme,
    required KanbanBoardColumnUi column,
    required int listIndex,
  }) {
    final tint = _columnBackgroundColor(listIndex);
    return DragAndDropList(
      key: ValueKey(column.parentId),
      header: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: Text(
          column.title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      contentsWhenEmpty: const Padding(
        padding: EdgeInsets.all(12),
        child: Text(
          'Пусто',
          style: TextStyle(fontStyle: FontStyle.italic),
        ),
      ),
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      children: [
        for (final task in column.cards)
          DragAndDropItem(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _KanbanTaskCard(
                card: task,
                columnTint: tint,
                onEdit: () => _openEditTaskDialog(task),
              ),
            ),
          ),
      ],
    );
  }

  /// Одна конфигурация на билд; цвет иконки под невидимой целью не важен.
  DragHandle _buildInvisibleDragHandle(ThemeData theme) {
    return DragHandle(
      onLeft: false,
      verticalAlignment: DragHandleVerticalAlignment.bottom,
      child: Padding(
        padding: const EdgeInsets.only(right: 16, bottom: 16),
        child: Tooltip(
          message: 'Перетащите в другую колонку или выше/ниже в этой колонке',
          child: Opacity(
            opacity: 0,
            child: Icon(
              Icons.drag_handle,
              size: 22,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _KanbanTaskCard extends StatefulWidget {
  const _KanbanTaskCard({
    required this.card,
    required this.columnTint,
    required this.onEdit,
  });

  final KanbanBoardCardUi card;
  final Color columnTint;
  final VoidCallback onEdit;

  @override
  State<_KanbanTaskCard> createState() => _KanbanTaskCardState();
}

class _KanbanTaskCardState extends State<_KanbanTaskCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final card = widget.card;
    final theme = Theme.of(context);
    final showEditOnHover = kIsWeb;

    final cardFill = Color.alphaBlend(
      theme.colorScheme.surface.withValues(alpha: 0.9),
      widget.columnTint,
    );

    final cardBody = Card(
      color: cardFill,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.65)),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: Text(card.name, style: theme.textTheme.bodyLarge)),
                    if (showEditOnHover)
                      AnimatedOpacity(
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
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Порядок: ${card.order}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (showEditOnHover)
            Positioned(
              right: 16,
              bottom: 16,
              child: AnimatedOpacity(
                opacity: _hover ? 1 : 0,
                duration: const Duration(milliseconds: 120),
                curve: Curves.easeOut,
                child: IgnorePointer(
                  ignoring: true,
                  child: Tooltip(
                    message:
                        'Перетащите в другую колонку или выше/ниже в этой колонке',
                    child: Icon(
                      Icons.drag_handle,
                      size: 22,
                      color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.85),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    if (!showEditOnHover) {
      return cardBody;
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: cardBody,
    );
  }
}

Future<void> _showEditTaskNameDialog(
  BuildContext context, {
  required String initialName,
  required Future<void> Function(String newName) onSave,
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => _EditTaskNameDialogContent(
      initialName: initialName,
      onSave: onSave,
    ),
  );
}

/// Контроллер живёт в [State] и освобождается в [dispose] — не в функции показа диалога.
class _EditTaskNameDialogContent extends StatefulWidget {
  const _EditTaskNameDialogContent({
    required this.initialName,
    required this.onSave,
  });

  final String initialName;
  final Future<void> Function(String newName) onSave;

  @override
  State<_EditTaskNameDialogContent> createState() => _EditTaskNameDialogContentState();
}

class _EditTaskNameDialogContentState extends State<_EditTaskNameDialogContent> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Редактировать название'),
      content: SizedBox(
        width: _editTaskNameDialogWidth,
        child: TextField(
          controller: _controller,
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
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Отмена'),
        ),
        FilledButton(
          onPressed: () async {
            final name = _controller.text.trim();
            if (name.isEmpty) return;
            widget.onSave(name);
            Navigator.of(context).pop();
          },
          child: const Text('Сохранить'),
        ),
      ],
    );
  }
}
