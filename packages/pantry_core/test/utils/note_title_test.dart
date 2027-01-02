import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/utils/note_title.dart';

void main() {
  group('deriveNoteTitle', () {
    test('keeps a given title, trimmed', () {
      expect(deriveNoteTitle('  Groceries  ', 'milk'), 'Groceries');
    });

    test('uses the first line of content when the title is empty', () {
      expect(
        deriveNoteTitle('', 'Call the plumber\nTuesday'),
        'Call the plumber',
      );
    });

    test('skips blank lines', () {
      expect(
        deriveNoteTitle('   ', '\n\n  Remember keys  \nmore'),
        'Remember keys',
      );
    });

    test('strips leading markdown markers', () {
      expect(deriveNoteTitle('', '## Weekend plans'), 'Weekend plans');
      expect(deriveNoteTitle('', '- [ ] Buy bread'), 'Buy bread');
      expect(deriveNoteTitle('', '> quoted'), 'quoted');
      expect(deriveNoteTitle('', '1. First step'), 'First step');
    });

    test('skips lines that are only markers', () {
      expect(deriveNoteTitle('', '- \n# \nActual text'), 'Actual text');
    });

    test('shortens long first lines', () {
      expect(deriveNoteTitle('', 'a' * 200), '${'a' * 80}…');
    });

    test('returns an empty string when there is no title and no content', () {
      expect(deriveNoteTitle('', ''), '');
      expect(deriveNoteTitle(' ', ' \n - \n'), '');
    });
  });
}
