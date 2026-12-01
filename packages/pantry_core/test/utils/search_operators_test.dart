import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/custom_field.dart';
import 'package:pantry_core/utils/search_operators.dart';

FieldDefinition _field(
  int id,
  String name,
  FieldType type, {
  List<FieldOption> options = const [],
}) => FieldDefinition(
  id: id,
  houseId: 1,
  name: name,
  type: type,
  sortOrder: id,
  options: options,
  createdAt: 0,
  updatedAt: 0,
);

ListItem _item({List<FieldValue> fields = const []}) => ListItem(
  id: 1,
  listId: 1,
  name: 'Milk',
  done: false,
  repeatFromCompletion: false,
  deleteOnDone: false,
  sortOrder: 0,
  createdAt: 0,
  updatedAt: 0,
  customFields: fields,
);

final _keywords = OperatorKeywords(
  kinds: {
    OperatorKind.category: ['cat', 'קטגוריה'],
    OperatorKind.label: ['label', 'תווית'],
    OperatorKind.store: ['store'],
    OperatorKind.list: ['list'],
    OperatorKind.archived: ['is'],
  },
  archived: ['archived'],
  yes: ['yes'],
  no: ['no'],
);

final _size = _field(
  10,
  'Size',
  FieldType.select,
  options: const [
    FieldOption(id: 1, label: 'Large', sortOrder: 0),
    FieldOption(id: 2, label: 'Small', sortOrder: 1),
  ],
);
final _calories = _field(11, 'Calories', FieldType.number);
final _organic = _field(12, 'Organic', FieldType.checkbox);
final _brand = _field(13, 'Brand name', FieldType.text);
final _bestBefore = _field(14, 'Best before', FieldType.date);

final _ops = SearchOperators(
  _keywords,
  SearchCatalog(
    labels: const [NamedEntry(1, 'Urgent'), NamedEntry(2, 'Gluten free')],
    stores: const [
      NamedEntry(1, 'Whole Foods'),
      NamedEntry(2, 'Costco'),
      NamedEntry(3, 'Corner shop'),
    ],
    categories: const [NamedEntry(1, 'Dairy')],
    lists: const [NamedEntry(5, 'Groceries')],
    fields: [_size, _calories, _organic, _brand, _bestBefore],
  ),
);

/// The last finished operator in [text].
OperatorToken? _last(SearchOperators ops, String text) =>
    ops.settled(text).lastOrNull;

OperatorFilter? _resolve(String text) {
  final token = _last(_ops, text);
  return token == null ? null : _ops.resolve(token);
}

void main() {
  group('settled operator', () {
    test('needs the space after the operator', () {
      expect(_last(_ops, 'label:urgent'), isNull);
      expect(_last(_ops, 'label:urgent ')?.value, 'urgent');
    });

    test('ignores words that are not operators', () {
      expect(_last(_ops, 'milk '), isNull);
      expect(_last(_ops, 'http://x '), isNull);
    });

    test('waits for a quote to close', () {
      expect(_last(_ops, 'store:"whole '), isNull);
      final token = _last(_ops, 'milk store:"whole foods" ');
      expect(token?.value, 'whole foods');
      expect(token?.start, 5);
    });
  });

  group('settled', () {
    test('finds every finished operator, not the one being typed', () {
      final tokens = _ops.settled(
        'label:urgent milk store:"whole foods" cat:da',
      );
      expect(tokens.map((t) => t.value), ['urgent', 'whole foods']);
    });
  });

  group('resolve', () {
    test('turns a label into its filter', () {
      final f = _resolve('label:urgent ') as EntryFilter;
      expect((f.kind, f.id), (OperatorKind.label, 1));
    });

    test('accepts the translated keyword', () {
      final f = _resolve('תווית:urgent ') as EntryFilter;
      expect(f.kind, OperatorKind.label);
    });

    test('takes the one name a prefix fits', () {
      expect((_resolve('store:whole ') as EntryFilter).id, 1);
    });

    test('leaves a prefix that fits several names alone', () {
      expect(_resolve('store:co '), isNull);
    });

    test('prefers an exact name over longer ones', () {
      final ops = SearchOperators(
        _keywords,
        const SearchCatalog(
          stores: [NamedEntry(1, 'Shop'), NamedEntry(2, 'Shopright')],
        ),
      );
      final token = _last(ops, 'store:shop ')!;
      expect((ops.resolve(token) as EntryFilter).id, 1);
    });

    test('reads quoted names with spaces', () {
      expect((_resolve('label:"gluten free" ') as EntryFilter).id, 2);
    });

    test('leaves an unknown name unresolved', () {
      expect(_resolve('label:nothing '), isNull);
    });

    test('is:archived includes the archive', () {
      expect(_resolve('is:archived '), isA<ArchivedFilter>());
    });
  });

  group('custom fields', () {
    test('a select field resolves an option', () {
      final f = _resolve('size:large ') as FieldFilter;
      expect(f.label, 'Size: Large');
      expect(
        f.matches(
          _item(fields: [const FieldValue(fieldId: 10, valueOptionId: 1)]),
        ),
        isTrue,
      );
      expect(
        f.matches(
          _item(fields: [const FieldValue(fieldId: 10, valueOptionId: 2)]),
        ),
        isFalse,
      );
    });

    test('a checkbox field takes yes and no', () {
      final yes = _resolve('organic:yes ') as FieldFilter;
      final no = _resolve('organic:no ') as FieldFilter;
      final ticked = _item(
        fields: [const FieldValue(fieldId: 12, valueBool: true)],
      );
      expect(yes.matches(ticked), isTrue);
      expect(no.matches(ticked), isFalse);
      expect(no.matches(_item()), isTrue);
    });

    test('a text field matches by contained words', () {
      final f = _resolve('brandname:oat ') as FieldFilter;
      expect(
        f.matches(
          _item(fields: [const FieldValue(fieldId: 13, valueText: 'Oatly')]),
        ),
        isTrue,
      );
      expect(f.matches(_item()), isFalse);
    });

    test('a number field compares', () {
      final under = _resolve('calories:<200 ') as FieldFilter;
      final exact = _resolve('calories:150 ') as FieldFilter;
      final item = _item(
        fields: [const FieldValue(fieldId: 11, valueNumber: 150)],
      );
      expect(under.matches(item), isTrue);
      expect(exact.matches(item), isTrue);
      expect(
        (_resolve('calories:>=151 ') as FieldFilter).matches(item),
        isFalse,
      );
      expect(under.label, 'Calories: <200');
    });

    test('a number field ignores words', () {
      expect(_resolve('calories:lots '), isNull);
    });

    test('a date field is not an operator', () {
      expect(_last(_ops, 'bestbefore:today '), isNull);
    });
  });

  group('suggest', () {
    test('lists names that start with the value first', () {
      final token = _ops.trailing('store:co')!;
      expect(_ops.suggest(token).map((s) => s.label), [
        'Costco',
        'Corner shop',
      ]);
    });

    test('offers every name for an empty value', () {
      expect(_ops.suggest(_ops.trailing('store:')!), hasLength(3));
    });

    test('finds the operator at the end of a longer search', () {
      final token = _ops.trailing('milk label:urg')!;
      expect((token.start, token.value), (5, 'urg'));
    });
  });
}
