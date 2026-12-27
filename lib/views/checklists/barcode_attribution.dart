import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:pantry/services/barcode_service.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/utils/text_direction.dart';

/// Attribution line for the barcode product data, naming each Open Facts
/// database a lookup may use, each a tappable link to it.
///
/// Every link label is wrapped in private-use sentinels we split on, so the
/// links survive translation without depending on the label text.
class BarcodeAttribution extends StatefulWidget {
  /// Base text color. When null, uses the theme's muted body color (links use
  /// primary). Pass an explicit color on dark surfaces like the camera view.
  final Color? color;

  const BarcodeAttribution({super.key, this.color});

  @override
  State<BarcodeAttribution> createState() => _BarcodeAttributionState();
}

class _BarcodeAttributionState extends State<BarcodeAttribution> {
  // Private-use sentinels used as link markers: never occur in real copy and
  // are bidi-neutral, so they don't disturb direction detection.
  static const _startMarker = '\u{E000}';
  static const _endMarker = '\u{E001}';
  static final _link = RegExp('$_startMarker(.*?)$_endMarker');

  late final Map<BarcodeProvider, TapGestureRecognizer> _taps = {
    for (final p in BarcodeProvider.values)
      p: TapGestureRecognizer()..onTap = () => _open(p),
  };

  @override
  void dispose() {
    for (final tap in _taps.values) {
      tap.dispose();
    }
    super.dispose();
  }

  Future<void> _open(BarcodeProvider provider) async {
    await launchUrl(provider.homepage, mode: LaunchMode.externalApplication);
  }

  /// The database a link label names. Translations keep the names as they
  /// are, so a label is matched by name first and by its position second.
  BarcodeProvider? _providerFor(String label, int index) {
    for (final p in BarcodeProvider.values) {
      if (label.contains(p.displayName)) return p;
    }
    return index < BarcodeProvider.values.length
        ? BarcodeProvider.values[index]
        : null;
  }

  /// Drops any stray, unpaired marker a bad translation leaves, rather than
  /// showing it as a control character.
  static String _strip(String text) =>
      text.replaceAll(_startMarker, '').replaceAll(_endMarker, '');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final baseColor = widget.color ?? cs.onSurfaceVariant;
    final linkColor = widget.color ?? cs.primary;
    final linkStyle = TextStyle(
      color: linkColor,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
    );

    final raw = m.checklists.barcode.disclaimer(_startMarker, _endMarker);
    final plain = _strip(raw);

    final spans = <TextSpan>[];
    var cursor = 0;
    var index = 0;
    for (final match in _link.allMatches(raw)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: _strip(raw.substring(cursor, match.start))));
      }
      final label = _strip(match.group(1)!);
      final provider = _providerFor(label, index++);
      spans.add(
        provider == null
            ? TextSpan(text: label)
            : TextSpan(
                text: label,
                recognizer: _taps[provider],
                style: linkStyle,
              ),
      );
      cursor = match.end;
    }
    final tail = _strip(raw.substring(cursor));
    if (tail.isNotEmpty) spans.add(TextSpan(text: tail));

    return Text.rich(
      TextSpan(
        children: spans,
        style: theme.textTheme.bodySmall?.copyWith(
          color: baseColor,
          height: 1.3,
        ),
      ),
      textAlign: TextAlign.center,
      // Direction from the sentence start so RTL locales lay the line out right.
      textDirection: detectTextDirection(plain),
    );
  }
}
