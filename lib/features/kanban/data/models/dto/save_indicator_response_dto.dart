import 'package:kanbanboard/features/kanban/data/models/dto/kpi_messages_dto.dart';

class SaveIndicatorResponseDto {
  const SaveIndicatorResponseDto({required this.messages});

  final KpiMessagesDto messages;

  factory SaveIndicatorResponseDto.fromJson(Map<String, dynamic> json) {
    final raw = json['MESSAGES'];
    if (raw is! Map) {
      throw FormatException(
        'save_indicator_instance_field: ожидался объект MESSAGES',
        raw,
      );
    }
    return SaveIndicatorResponseDto(
      messages: KpiMessagesDto.fromJson(Map<String, dynamic>.from(raw)),
    );
  }
}
