const _maxDerivedTitleLength = 80;

// Block-level markdown markers a first line may start with: headings, quotes,
// list bullets, numbered items and task checkboxes.
final _leadingMarkers = RegExp(
  r'^(?:#{1,6}(?:\s+|$)|>\s*|[-*+](?:\s+|$)|\d+[.)](?:\s+|$)|\[[ xX]\](?:\s+|$))+',
);

/// The server requires a title, so a note saved without one takes its first
/// line of content instead. Returns an empty string when there is no content
/// either — there is nothing worth saving.
String deriveNoteTitle(String title, String content) {
  final trimmed = title.trim();
  if (trimmed.isNotEmpty) return trimmed;
  for (final rawLine in content.split('\n')) {
    final line = rawLine.trim().replaceFirst(_leadingMarkers, '').trim();
    if (line.isEmpty) continue;
    if (line.length <= _maxDerivedTitleLength) return line;
    return '${line.substring(0, _maxDerivedTitleLength).trimRight()}…';
  }
  return '';
}
