import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/utils/search_match.dart';

void main() {
  group('SearchQuery.matches', () {
    test('finds words in any order', () {
      expect(SearchQuery('milk oat').matches(['Oat milk']), isTrue);
    });

    test('ignores case and accents', () {
      expect(SearchQuery('cafe').matches(['Café']), isTrue);
      expect(SearchQuery('CRÈME').matches(['creme fraiche']), isTrue);
    });

    test('ignores Hebrew niqqud and Arabic tashkeel', () {
      expect(SearchQuery('חלב').matches(['חָלָב']), isTrue);
      expect(SearchQuery('حليب').matches(['حَلِيب']), isTrue);
    });

    test('lets each word match a different field', () {
      expect(
        SearchQuery('milk oat').matches(['Milk', 'oat, unsweetened']),
        isTrue,
      );
    });

    test('needs every word to match somewhere', () {
      expect(SearchQuery('oat soy').matches(['Oat milk']), isFalse);
    });

    test('has no fuzzy matching', () {
      expect(SearchQuery('mlik').matches(['Milk']), isFalse);
    });

    test('matches everything when blank', () {
      expect(SearchQuery('   ').isEmpty, isTrue);
      expect(SearchQuery('   ').matches(['Milk']), isTrue);
    });

    test('skips missing fields', () {
      expect(SearchQuery('milk').matches([null, '', 'Milk']), isTrue);
    });
  });

  group('SearchQuery.highlights', () {
    test('marks each word where it appears', () {
      expect(SearchQuery('milk oat').highlights('Oat milk'), [(0, 3), (4, 8)]);
    });

    test('points at the original accented characters', () {
      expect(SearchQuery('cafe').highlights('Café latte'), [(0, 4)]);
    });

    test('keeps a separately typed accent with its letter', () {
      expect(SearchQuery('cafe').highlights('Café'), [(0, 5)]);
    });

    test('keeps niqqud inside the highlight', () {
      expect(SearchQuery('חלב').highlights('חָלָב'), [(0, 5)]);
    });

    test('merges overlapping matches', () {
      expect(SearchQuery('mil milk').highlights('Milk'), [(0, 4)]);
    });

    test('finds repeats', () {
      expect(SearchQuery('a').highlights('Banana'), [(1, 2), (3, 4), (5, 6)]);
    });

    test('is empty when nothing matches', () {
      expect(SearchQuery('soy').highlights('Oat milk'), isEmpty);
    });
  });
}
