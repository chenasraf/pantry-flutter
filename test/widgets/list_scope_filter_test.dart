import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/widgets/list_scope_filter.dart';

void main() {
  test('everything shows every entry', () {
    expect(ListScope.everything.shows(null), isTrue);
    expect(ListScope.everything.shows(7), isTrue);
  });

  test('global only shows the entries scoped to no list', () {
    expect(ListScope.global.shows(null), isTrue);
    expect(ListScope.global.shows(7), isFalse);
  });

  test("a list shows its own entries and the global ones", () {
    const groceries = ListScope.list(7);
    expect(groceries.shows(7), isTrue);
    expect(groceries.shows(null), isTrue);
    expect(groceries.shows(8), isFalse);
  });

  test('opened from a list it starts there, otherwise on everything', () {
    expect(ListScope.openedFrom(7), const ListScope.list(7));
    expect(ListScope.openedFrom(null), ListScope.everything);
  });
}
