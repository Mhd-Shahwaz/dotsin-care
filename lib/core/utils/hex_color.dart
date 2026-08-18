import 'package:flutter/painting.dart';

/// Parses `#RRGGBB` / `#AARRGGBB` (with or without `#`) into a [Color].
Color hexToColor(String? hex, {Color fallback = const Color(0xFFFFFFFF)}) {
  if (hex == null) return fallback;
  var value = hex.replaceAll('#', '').trim();
  if (value.length == 6) value = 'FF$value';
  final int? parsed = int.tryParse(value, radix: 16);
  return parsed == null ? fallback : Color(parsed);
}
