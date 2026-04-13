import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:kanbanboard/features/kanban/domain/entities/task.dart';

part 'kanban_feed_load_result.freezed.dart';

@freezed
class KanbanFeedLoadResultEntity with _$KanbanFeedLoadResultEntity {
  const factory KanbanFeedLoadResultEntity({
    required List<TaskEntity> rows,
  }) = _KanbanFeedLoadResultEntity;
}
