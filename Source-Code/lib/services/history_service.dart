import 'package:shared_preferences/shared_preferences.dart';

import '../models/calculation_record.dart';

class HistoryService {
  static const _storageKey = 'rainwater_history_v1';

  Future<List<CalculationRecord>> loadRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      return CalculationRecord.decodeList(raw);
    } catch (_) {
      return [];
    }
  }

  Future<void> saveRecords(List<CalculationRecord> records) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, CalculationRecord.encodeList(records));
  }
}
