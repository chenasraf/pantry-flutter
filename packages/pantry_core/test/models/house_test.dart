import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/models/house.dart';

void main() {
  const base = {
    'id': 1,
    'name': 'Home',
    'ownerUid': 'alice',
    'role': 'owner',
    'createdAt': 0,
    'updatedAt': 0,
  };

  test('a house from an older server has no settings', () {
    final house = House.fromJson(base);

    expect(house.timezone, isNull);
    expect(house.recurrenceTime, isNull);
    expect(house.toJson().containsKey('timezone'), isFalse);
  });

  test('a house keeps its settings through a round trip', () {
    final house = House.fromJson({
      ...base,
      'trashRetentionDays': 14,
      'recurrenceTime': 480,
      'fieldReminderTime': 570,
      'timezone': 'Asia/Jerusalem',
    });

    final again = House.fromJson(house.toJson());
    expect(again.trashRetentionDays, 14);
    expect(again.recurrenceTime, 480);
    expect(again.fieldReminderTime, 570);
    expect(again.timezone, 'Asia/Jerusalem');
  });
}
