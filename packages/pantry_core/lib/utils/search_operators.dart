import '../models/checklist.dart';
import '../models/custom_field.dart';
import 'search_match.dart';

/// What a search operator filters by.
enum OperatorKind { category, label, store, list, archived, field }

/// The words that introduce each operator, and the words a checkbox field
/// accepts. Each set holds the English keyword and the translated one, folded
/// with [foldForSearch], so either can be typed in any locale.
class OperatorKeywords {
  final Map<OperatorKind, Set<String>> kinds;

  /// The value `is:` takes to include the archive.
  final Set<String> archived;
  final Set<String> yes;
  final Set<String> no;

  OperatorKeywords({
    required Map<OperatorKind, Iterable<String>> kinds,
    required Iterable<String> archived,
    required Iterable<String> yes,
    required Iterable<String> no,
  }) : kinds = {for (final e in kinds.entries) e.key: _fold(e.value)},
       archived = _fold(archived),
       yes = _fold(yes),
       no = _fold(no);

  static Set<String> _fold(Iterable<String> words) => {
    for (final w in words)
      if (w.trim().isNotEmpty) foldForSearch(w.trim()),
  };

  OperatorKind? kindOf(String keyword) {
    final folded = foldForSearch(keyword);
    for (final e in kinds.entries) {
      if (e.value.contains(folded)) return e.key;
    }
    return null;
  }
}

/// Something a search operator can name: a category, label, store or list.
class NamedEntry {
  final int id;
  final String name;

  const NamedEntry(this.id, this.name);
}

/// Everything operators resolve against, for the lists in view.
class SearchCatalog {
  final List<NamedEntry> categories;
  final List<NamedEntry> labels;
  final List<NamedEntry> stores;
  final List<NamedEntry> lists;
  final List<FieldDefinition> fields;

  const SearchCatalog({
    this.categories = const [],
    this.labels = const [],
    this.stores = const [],
    this.lists = const [],
    this.fields = const [],
  });

  List<NamedEntry> entriesOf(OperatorKind kind) => switch (kind) {
    OperatorKind.category => categories,
    OperatorKind.label => labels,
    OperatorKind.store => stores,
    OperatorKind.list => lists,
    OperatorKind.archived || OperatorKind.field => const [],
  };

  /// The field an operator keyword names. A name with spaces is typed without
  /// them ("bestbefore" for "Best before"), or with underscores.
  FieldDefinition? fieldNamed(String keyword) {
    final key = _fieldKey(keyword);
    for (final f in fields) {
      if (f.type != FieldType.date && _fieldKey(f.name) == key) return f;
    }
    return null;
  }

  static String _fieldKey(String name) =>
      foldForSearch(name).replaceAll(RegExp(r'[\s_]+'), '');
}

/// A filter an operator resolved to.
sealed class OperatorFilter {
  const OperatorFilter();
}

/// A category, label, store or list, by id: the same state as picking it from
/// its filter menu.
class EntryFilter extends OperatorFilter {
  final OperatorKind kind;
  final int id;

  const EntryFilter(this.kind, this.id);
}

/// `is:archived`: the search also looks through the archive.
class ArchivedFilter extends OperatorFilter {
  const ArchivedFilter();
}

enum NumberComparison { equal, less, lessOrEqual, greater, greaterOrEqual }

/// A custom field's value, which has no filter menu of its own and so becomes
/// a chip that only search creates.
class FieldFilter extends OperatorFilter {
  final FieldDefinition field;

  /// What the chip shows after the field's name.
  final String valueLabel;

  final int? optionId;
  final bool? checked;
  final SearchQuery? text;
  final NumberComparison? comparison;
  final double? number;

  const FieldFilter._(
    this.field,
    this.valueLabel, {
    this.optionId,
    this.checked,
    this.text,
    this.comparison,
    this.number,
  });

  String get label => '${field.name}: $valueLabel';

  bool matches(ListItem item) {
    final value = item.customFields
        .where((v) => v.fieldId == field.id)
        .firstOrNull;
    switch (field.type) {
      case FieldType.select:
        return value?.valueOptionId == optionId;
      case FieldType.checkbox:
        return (value?.valueBool ?? false) == checked;
      case FieldType.text:
        final t = value?.valueText;
        return t != null && text!.matches([t]);
      case FieldType.number:
        final n = value?.valueNumber;
        if (n == null) return false;
        return switch (comparison!) {
          NumberComparison.equal => n == number,
          NumberComparison.less => n < number!,
          NumberComparison.lessOrEqual => n <= number!,
          NumberComparison.greater => n > number!,
          NumberComparison.greaterOrEqual => n >= number!,
        };
      case FieldType.date:
        return true;
    }
  }

  @override
  bool operator ==(Object other) =>
      other is FieldFilter &&
      other.field.id == field.id &&
      other.valueLabel == valueLabel;

  @override
  int get hashCode => Object.hash(field.id, valueLabel);
}

/// An operator as typed: `keyword:value`, the value optionally in quotes.
class OperatorToken {
  final String keyword;
  final String value;

  /// Where the token sits in the search text, `[start, end)`.
  final int start;
  final int end;

  const OperatorToken(this.keyword, this.value, this.start, this.end);
}

/// A way to complete the operator being typed.
class OperatorSuggestion {
  /// The name or value as people see it.
  final String label;
  final OperatorFilter filter;

  const OperatorSuggestion(this.label, this.filter);
}

final _tokenPattern = RegExp(r'^([^\s:"]+):(?:"([^"]*)"?|(\S*))$');
final _numberPattern = RegExp(r'^(<=|>=|<|>|=)?\s*(-?\d+(?:[.,]\d+)?)$');

/// Reads the search text against the operator [keywords] and the [catalog]
/// of names in view.
class SearchOperators {
  final OperatorKeywords keywords;
  final SearchCatalog catalog;

  const SearchOperators(this.keywords, this.catalog);

  /// The operator at the end of [text], still being typed. Null when the last
  /// word isn't an operator this catalog knows.
  OperatorToken? trailing(String text) {
    final start = _lastWordStart(text);
    if (start == null) return null;
    return _token(text, start, text.length);
  }

  /// Every finished operator in [text], first to last: each one followed by a
  /// space, so not the one still being typed. Pasting a whole search settles
  /// all of its operators at once, not only the last.
  List<OperatorToken> settled(String text) {
    final tokens = <OperatorToken>[];
    var inQuote = false;
    var start = 0;
    for (var i = 0; i < text.length; i++) {
      final c = text[i];
      if (c == '"') inQuote = !inQuote;
      if (c == ' ' && !inQuote) {
        if (i > start) {
          final token = _token(text, start, i);
          if (token != null) tokens.add(token);
        }
        start = i + 1;
      }
    }
    return tokens;
  }

  /// What [token] resolves to on its own: an exact name, or the one name its
  /// value starts. Null when it fits none, or several.
  OperatorFilter? resolve(OperatorToken token) {
    final options = suggest(token);
    if (options.isEmpty) return null;
    final value = foldForSearch(token.value.trim());
    final exact = options
        .where((o) => foldForSearch(o.label) == value)
        .toList();
    if (exact.length == 1) return exact.single.filter;
    if (options.length == 1) return options.single.filter;
    return null;
  }

  /// The ways [token] can be completed, best first. Free-form values (a text
  /// or number field) offer the typed value itself once it reads as one.
  List<OperatorSuggestion> suggest(OperatorToken token) {
    final kind = keywords.kindOf(token.keyword);
    final value = foldForSearch(token.value.trim());
    if (kind == OperatorKind.archived) {
      return [
        for (final w in keywords.archived)
          if (w.startsWith(value))
            OperatorSuggestion(w, const ArchivedFilter()),
      ].take(1).toList();
    }
    if (kind != null) {
      final entries = catalog.entriesOf(kind);
      final starts = <OperatorSuggestion>[];
      final contains = <OperatorSuggestion>[];
      for (final e in entries) {
        final name = foldForSearch(e.name);
        final suggestion = OperatorSuggestion(e.name, EntryFilter(kind, e.id));
        if (name.startsWith(value)) {
          starts.add(suggestion);
        } else if (value.isNotEmpty && name.contains(value)) {
          contains.add(suggestion);
        }
      }
      return [...starts, ...contains];
    }
    final field = catalog.fieldNamed(token.keyword);
    if (field == null) return const [];
    return _fieldSuggestions(field, token.value.trim());
  }

  List<OperatorSuggestion> _fieldSuggestions(
    FieldDefinition field,
    String raw,
  ) {
    final value = foldForSearch(raw);
    switch (field.type) {
      case FieldType.select:
        return [
          for (final o in field.options)
            if (foldForSearch(o.label).startsWith(value))
              OperatorSuggestion(
                o.label,
                FieldFilter._(field, o.label, optionId: o.id),
              ),
        ];
      case FieldType.checkbox:
        return [
          for (final (words, checked) in [
            (keywords.yes, true),
            (keywords.no, false),
          ])
            if (words.any((w) => w.startsWith(value)))
              OperatorSuggestion(
                words.first,
                FieldFilter._(field, words.first, checked: checked),
              ),
        ];
      case FieldType.text:
        final query = SearchQuery(raw);
        if (query.isEmpty) return const [];
        return [
          OperatorSuggestion(raw, FieldFilter._(field, raw, text: query)),
        ];
      case FieldType.number:
        final m = _numberPattern.firstMatch(raw);
        if (m == null) return const [];
        final number = double.parse(m.group(2)!.replaceAll(',', '.'));
        final comparison = switch (m.group(1)) {
          '<' => NumberComparison.less,
          '<=' => NumberComparison.lessOrEqual,
          '>' => NumberComparison.greater,
          '>=' => NumberComparison.greaterOrEqual,
          _ => NumberComparison.equal,
        };
        final shown = raw.replaceAll(' ', '');
        return [
          OperatorSuggestion(
            shown,
            FieldFilter._(field, shown, comparison: comparison, number: number),
          ),
        ];
      case FieldType.date:
        return const [];
    }
  }

  /// Whether [keyword] introduces an operator: a known keyword or the name of
  /// a searchable custom field.
  bool isOperator(String keyword) =>
      keywords.kindOf(keyword) != null || catalog.fieldNamed(keyword) != null;

  OperatorToken? _token(String text, int start, int end) {
    final m = _tokenPattern.firstMatch(text.substring(start, end));
    if (m == null || !isOperator(m.group(1)!)) return null;
    return OperatorToken(
      m.group(1)!,
      m.group(2) ?? m.group(3) ?? '',
      start,
      end,
    );
  }

  /// Start of the last word of [text], where a quoted value with spaces
  /// counts as part of its word. Null when [text] ends in a space.
  static int? _lastWordStart(String text) {
    if (text.isEmpty || text.endsWith(' ')) return null;
    var inQuote = false;
    var start = 0;
    for (var i = 0; i < text.length; i++) {
      final c = text[i];
      if (c == '"') inQuote = !inQuote;
      if (c == ' ' && !inQuote) start = i + 1;
    }
    return start;
  }
}
