import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';

@freezed
class Task with _$Task {
  const factory Task({
    required String name,
    required int indicatorToMoId,
    required int parentId,
    required int order,
  }) = _Task;
}
