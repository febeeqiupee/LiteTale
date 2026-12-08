import 'package:flutter/foundation.dart';
import 'package:wild/src/rust/api/database.dart';

/// 首行缩进：段首留几个全角字符（0~10），持久化在本地属性里。
class FirstLineIndentSetting {
  static const String _key = 'first_line_indent';
  static const int defaultValue = 3;
  static const int maxValue = 10;

  static int _chars = defaultValue;
  static final ValueNotifier<int> notifier = ValueNotifier<int>(defaultValue);

  static int get chars => _chars;

  static Future<void> load() async {
    try {
      final saved = await loadProperty(key: _key);
      final parsed = saved.isEmpty ? null : int.tryParse(saved);
      if (parsed != null) {
        _chars = parsed.clamp(0, maxValue);
      } else {
        _chars = defaultValue;
      }
      notifier.value = _chars;
    } catch (_) {}
  }

  static Future<void> save(int value) async {
    final next = value.clamp(0, maxValue);
    _chars = next;
    notifier.value = next;
    try {
      await saveProperty(key: _key, value: next.toString());
    } catch (_) {}
  }
}
