import 'package:flutter/foundation.dart';
import 'package:wild/src/rust/api/database.dart';

/// First-line indent: full-width spaces at each paragraph start (0-10).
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
      if (saved.isNotEmpty) {
        final parsed = int.tryParse(saved);
        if (parsed != null) {
          _chars = parsed.clamp(0, maxValue);
          notifier.value = _chars;
        }
      }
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