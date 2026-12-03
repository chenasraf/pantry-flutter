import 'package:material_ui/material_ui.dart';

/// Parse a `#RRGGBB` / `RRGGBB` (or `#AARRGGBB`) hex string into a [Color],
/// or null when the string is empty or malformed. Mirrors the inline parser
/// used by the checklist item tile.
Color? parseHexColor(String? hex) {
  if (hex == null || hex.isEmpty) return null;
  var h = hex.replaceFirst('#', '');
  if (h.length == 6) h = 'FF$h';
  final value = int.tryParse(h, radix: 16);
  return value != null ? Color(value) : null;
}

/// Black or white over [background], whichever it can carry. A note is drawn
/// on the colour its author picked on every surface, so the choice of ink over
/// it belongs here rather than to any one of them.
Color noteInk(Color background) =>
    background.computeLuminance() > 0.5 ? Colors.black87 : Colors.white;
