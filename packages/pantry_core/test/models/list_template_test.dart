import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/models/list_template.dart';

void main() {
  group('TemplateLists', () {
    test('reads learnItems from the server', () {
      final value = TemplateLists.fromJson({
        'everyList': false,
        'listIds': [3, 7],
        'learnItems': true,
      });
      expect(value.learnItems, isTrue);
      expect(value.listIds, [3, 7]);
    });

    test('treats a missing learnItems as off', () {
      final value = TemplateLists.fromJson({'everyList': true, 'listIds': []});
      expect(value.learnItems, isFalse);
      expect(value.everyList, isTrue);
    });

    test('sends the learning settings with the attachments', () {
      const value = TemplateLists(
        listIds: [4],
        learnItems: true,
        updateItems: true,
        updateSkipFields: ['image'],
      );
      expect(value.toJson(), {
        'everyList': false,
        'listIds': [4],
        'learnItems': true,
        'updateItems': true,
        'updateSkipFields': ['image'],
      });
    });

    test('reads the update settings from the server', () {
      final value = TemplateLists.fromJson({
        'everyList': false,
        'listIds': [],
        'learnItems': true,
        'updateItems': true,
        'updateSkipFields': ['prices', 'stock'],
      });
      expect(value.learnMode, TemplateLearnMode.update);
      expect(value.updates(TemplateUpdateField.prices), isFalse);
      expect(value.updates(TemplateUpdateField.quantity), isTrue);
    });

    test('treats missing update settings as off with every field on', () {
      final value = TemplateLists.fromJson({'learnItems': true});
      expect(value.learnMode, TemplateLearnMode.add);
      expect(value.updateSkipFields, isEmpty);
    });

    test('maps each learn mode onto both switches', () {
      const value = TemplateLists();
      final update = value.withLearnMode(TemplateLearnMode.update);
      expect((update.learnItems, update.updateItems), (true, true));
      final add = update.withLearnMode(TemplateLearnMode.add);
      expect((add.learnItems, add.updateItems), (true, false));
      final off = update.withLearnMode(TemplateLearnMode.off);
      expect((off.learnItems, off.updateItems), (false, false));
    });

    test('keeps skipped fields the app does not know', () {
      const value = TemplateLists(updateSkipFields: ['links', 'image']);
      final changed = value
          .withUpdated(TemplateUpdateField.image, true)
          .withUpdated(TemplateUpdateField.barcode, false);
      expect(changed.updateSkipFields, ['links', 'barcode']);
    });

    test('reads a template update preview, skipping unknown fields', () {
      final value = TemplateItemUpdate.fromJson({
        'template': {'id': 9, 'name': 'Staples'},
        'item': {
          'id': 41,
          'listId': 9,
          'name': 'Milk',
          'quantity': '2',
          'sortOrder': 0,
          'createdAt': 0,
          'updatedAt': 0,
        },
        'fields': ['quantity', 'sparkle', 'stores'],
      });
      expect(value.template, (id: 9, name: 'Staples'));
      expect(value.item.quantity, '2');
      expect(value.fields, [
        TemplateUpdateField.quantity,
        TemplateUpdateField.stores,
      ]);
    });

    test('copyWith keeps the fields it is not given', () {
      const value = TemplateLists(everyList: true, listIds: [1]);
      final changed = value.copyWith(learnItems: true);
      expect(changed.everyList, isTrue);
      expect(changed.listIds, [1]);
      expect(changed.learnItems, isTrue);
    });
  });
}
