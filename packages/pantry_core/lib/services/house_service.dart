import 'package:flutter/foundation.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/models/member.dart';
import 'package:pantry_core/services/api_client.dart';
import 'package:pantry_core/services/cache_store.dart';

class HouseService {
  HouseService._();
  static final HouseService instance = HouseService._();

  final cache = CacheStore('house_cache.json');

  /// The house as an update left it, for whoever holds a copy.
  final updated = ValueNotifier<House?>(null);

  static const _housesKey = 'houses';
  static const _membersPrefix = 'members';

  List<House>? getCached() => cache.getList(_housesKey, House.fromJson);

  List<Member>? getCachedMembers(int houseId) =>
      cache.getKeyedList(_membersPrefix, '$houseId', Member.fromJson);

  void cacheMembers(int houseId, List<Member> members) {
    cache.setKeyedList(_membersPrefix, '$houseId', members, (m) => m.toJson());
  }

  Future<List<Member>> getMembers(int houseId) async {
    final members = await ApiClient.instance.getAll(
      '/houses/$houseId/members',
      fromJson: Member.fromJson,
      idOf: (m) => m.id,
    );
    cacheMembers(houseId, members);
    return members;
  }

  Future<List<House>> getHouses() async {
    final houses = await ApiClient.instance.getAll(
      '/houses',
      fromJson: House.fromJson,
      idOf: (h) => h.id,
    );
    cache.setList(_housesKey, houses, (h) => h.toJson());
    return houses;
  }

  Future<House> createHouse({required String name, String? description}) async {
    return ApiClient.instance.post<Map<String, dynamic>, House>(
      '/houses',
      body: {
        'name': name,
        if (description != null && description.isNotEmpty)
          'description': description,
      },
      fromJson: (data) => House.fromJson(data),
    );
  }

  /// Changes the given settings of house [id], which takes an admin. Unset
  /// ones are left as they are, so a server that doesn't know one is never
  /// sent it.
  Future<House> updateHouse(
    int id, {
    String? name,
    String? description,
    int? trashRetentionDays,
    int? recurrenceTime,
    int? fieldReminderTime,
    String? timezone,
  }) async {
    final house = await ApiClient.instance.patch<Map<String, dynamic>, House>(
      '/houses/$id',
      body: {
        'name': ?name,
        'description': ?description,
        'trashRetentionDays': ?trashRetentionDays,
        'recurrenceTime': ?recurrenceTime,
        'fieldReminderTime': ?fieldReminderTime,
        'timezone': ?timezone,
      },
      fromJson: (data) => House.fromJson(data),
    );
    final cached = getCached();
    if (cached != null) {
      cache.setList(_housesKey, [
        for (final h in cached) h.id == id ? house : h,
      ], (h) => h.toJson());
    }
    updated.value = house;
    return house;
  }
}
