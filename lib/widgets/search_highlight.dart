import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/utils/search_match.dart';

/// The search the rows below are showing results for, so each one can mark
/// what matched without the query being threaded through every row widget.
class SearchHighlightScope extends InheritedWidget {
  final SearchQuery query;

  const SearchHighlightScope({
    super.key,
    required this.query,
    required super.child,
  });

  static SearchQuery? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SearchHighlightScope>()?.query;

  @override
  bool updateShouldNotify(SearchHighlightScope oldWidget) =>
      oldWidget.query.words.join(' ') != query.words.join(' ');
}

/// A [Text] that marks the parts of [text] the surrounding search matched.
class HighlightedText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDirection? textDirection;
  final TextAlign? textAlign;

  const HighlightedText(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.overflow,
    this.textDirection,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    final ranges = SearchHighlightScope.of(context)?.highlights(text) ?? [];
    if (ranges.isEmpty) {
      return Text(
        text,
        style: style,
        maxLines: maxLines,
        overflow: overflow,
        textDirection: textDirection,
        textAlign: textAlign,
      );
    }
    final cs = Theme.of(context).colorScheme;
    final mark = TextStyle(
      backgroundColor: cs.primary.withValues(alpha: 0.28),
      color: cs.onSurface,
    );
    final spans = <TextSpan>[];
    var at = 0;
    for (final (start, end) in ranges) {
      if (start > at) spans.add(TextSpan(text: text.substring(at, start)));
      spans.add(TextSpan(text: text.substring(start, end), style: mark));
      at = end;
    }
    if (at < text.length) spans.add(TextSpan(text: text.substring(at)));
    return Text.rich(
      TextSpan(children: spans),
      style: style,
      maxLines: maxLines,
      overflow: overflow,
      textDirection: textDirection,
      textAlign: textAlign,
    );
  }
}
