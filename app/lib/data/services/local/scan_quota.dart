// Copyright 2026 Christian Delicaat. All rights reserved.

import 'package:shared_preferences/shared_preferences.dart';

/// How many scans are left today, kept on the phone only. The count starts over at midnight,
/// local time.
class ScanQuota {
  static const perDay = 10;

  static const _dayKey = 'scanQuotaDay';
  static const _countKey = 'scanQuotaCount';

  final _prefs = SharedPreferencesAsync();

  /// Today's date on the phone, e.g. `2026-12-18`: a scan counted on another day doesn't count.
  static String _today() => DateTime.now().toIso8601String().substring(0, 10);

  Future<int> _usedToday() async {
    if (await _prefs.getString(_dayKey) != _today()) return 0;
    return await _prefs.getInt(_countKey) ?? 0;
  }

  /// Whether another scan may be sent today.
  Future<bool> canScan() async => await _usedToday() < perDay;

  /// Counts a scan the server answered.
  Future<void> use() async {
    final used = await _usedToday();
    await _prefs.setString(_dayKey, _today());
    await _prefs.setInt(_countKey, used + 1);
  }
}
