import 'package:unorm_dart/unorm_dart.dart' as unorm;

final _combiningMarks = RegExp(r'\p{Mn}', unicode: true);
final _whitespace = RegExp(r'\s+');

/// A typed search, matched the same way on every screen: each word is looked
/// for on its own and in any order, ignoring case, accents and diacritics
/// (Hebrew niqqud and Arabic tashkeel included). There is deliberately no
/// fuzzy matching, so a result always contains what was typed.
class SearchQuery {
  /// The words of the query, folded. Empty when nothing but spaces was typed.
  final List<String> words;

  SearchQuery(String text)
    : words = [
        for (final w in foldForSearch(text).split(_whitespace))
          if (w.isNotEmpty) w,
      ];

  bool get isEmpty => words.isEmpty;
  bool get isNotEmpty => words.isNotEmpty;

  /// Whether every word turns up in at least one of [fields]. A word may be in
  /// one field and the next word in another, so "oat milk" finds an item
  /// called "Milk" described as "oat".
  bool matches(Iterable<String?> fields) {
    if (isEmpty) return true;
    final folded = [
      for (final f in fields)
        if (f != null && f.isNotEmpty) foldForSearch(f),
    ];
    return words.every((w) => folded.any((f) => f.contains(w)));
  }

  /// The stretches of [text] that any word matches, as `[start, end)` offsets
  /// into [text] itself, sorted and merged where they touch. Offsets point at
  /// the original characters, so "Café" highlights its "é" for "cafe".
  List<(int, int)> highlights(String text) {
    if (isEmpty || text.isEmpty) return const [];
    final folded = _FoldedText(text);
    final ranges = <(int, int)>[];
    for (final w in words) {
      var from = 0;
      while (true) {
        final at = folded.text.indexOf(w, from);
        if (at == -1) break;
        ranges.add(folded.originalRange(at, at + w.length));
        from = at + w.length;
      }
    }
    if (ranges.isEmpty) return const [];
    ranges.sort((a, b) => a.$1.compareTo(b.$1));
    final merged = <(int, int)>[ranges.first];
    for (final r in ranges.skip(1)) {
      final last = merged.last;
      if (r.$1 <= last.$2) {
        merged[merged.length - 1] = (last.$1, r.$2 > last.$2 ? r.$2 : last.$2);
      } else {
        merged.add(r);
      }
    }
    return merged;
  }
}

/// [text] as search compares it: lowercased, with accents and other combining
/// marks dropped.
String foldForSearch(String text) =>
    unorm.nfd(text).replaceAll(_combiningMarks, '').toLowerCase();

/// [text] folded one character at a time, remembering where each folded
/// character came from so a match can be mapped back for highlighting.
class _FoldedText {
  final String text;

  /// For each code unit of [text], the offset of the original character it
  /// came from.
  final List<int> _origin;

  /// Offset just past each original character, by its start offset.
  final Map<int, int> _originEnd;

  factory _FoldedText(String original) {
    final buffer = StringBuffer();
    final origin = <int>[];
    final originEnd = <int, int>{};
    var offset = 0;
    int? lastKept;
    for (final rune in original.runes) {
      final char = String.fromCharCode(rune);
      final folded = foldForSearch(char);
      if (folded.isEmpty && lastKept != null) {
        // A mark typed on its own belongs to the letter before it, so a
        // highlight ending on that letter takes the mark along.
        originEnd[lastKept] = offset + char.length;
      } else {
        buffer.write(folded);
        for (var i = 0; i < folded.length; i++) {
          origin.add(offset);
        }
        originEnd[offset] = offset + char.length;
        lastKept = offset;
      }
      offset += char.length;
    }
    return _FoldedText._(buffer.toString(), origin, originEnd);
  }

  _FoldedText._(this.text, this._origin, this._originEnd);

  (int, int) originalRange(int start, int end) {
    final last = _origin[end - 1];
    return (_origin[start], _originEnd[last]!);
  }
}
