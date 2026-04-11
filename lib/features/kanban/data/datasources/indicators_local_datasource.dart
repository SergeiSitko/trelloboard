import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:kanbanboard/features/kanban/data/models/dto/mo_indicators_response_dto.dart';

/// Локальный кэш JSON → тот же [MoIndicatorsResponseDto], что с API.
class IndicatorsLocalDataSource {
  IndicatorsLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  static const _prefix = 'kanban_indicators_json_';

  String _storageKey(String cacheKey) => '$_prefix$cacheKey';

  Future<MoIndicatorsResponseDto?> readDto(String cacheKey) async {
    final raw = _prefs.getString(_storageKey(cacheKey));
    if (raw == null || raw.isEmpty) {
      return null;
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) {
        return null;
      }
      return MoIndicatorsResponseDto.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } on Object {
      return null;
    }
  }

  Future<void> saveDto(String cacheKey, MoIndicatorsResponseDto dto) async {
    await _prefs.setString(
      _storageKey(cacheKey),
      jsonEncode(dto.toJson()),
    );
  }

  Future<void> clear(String cacheKey) async {
    await _prefs.remove(_storageKey(cacheKey));
  }
}
