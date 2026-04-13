import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';

@freezed
class TaskEntity with _$TaskEntity {
  const factory TaskEntity({
    required String name,
    required int indicatorToMoId,
    required int parentId,
    required int order,
  }) = _TaskEntity;
}
