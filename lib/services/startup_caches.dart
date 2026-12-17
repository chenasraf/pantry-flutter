import 'package:pantry_core/services/cache_store.dart';
import 'package:pantry_core/services/category_service.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/custom_field_service.dart';
import 'package:pantry_core/services/house_service.dart';
import 'package:pantry_core/services/item_memory_service.dart';
import 'package:pantry_core/services/label_service.dart';
import 'package:pantry_core/services/note_service.dart';
import 'package:pantry_core/services/photo_service.dart';
import 'package:pantry_core/services/shopping_service.dart';
import 'package:pantry_core/services/store_service.dart';

/// The service caches the app reads from disk before its first frame. A
/// [CacheStore] holds nothing until it is loaded, so a cache missing here reads
/// empty after every cold start: whatever it saved only shows up again once a
/// sync refetches it, and never while offline.
List<CacheStore> get startupCaches => [
  HouseService.instance.cache,
  CategoryService.instance.cache,
  ItemMemoryService.instance.cache,
  StoreService.instance.cache,
  LabelService.instance.cache,
  CustomFieldService.instance.cache,
  ChecklistService.instance.cache,
  ShoppingService.instance.cache,
  PhotoService.instance.cache,
  NoteService.instance.cache,
];

Future<void> loadStartupCaches() =>
    Future.wait([for (final cache in startupCaches) cache.load()]);

/// Sign-out wipes the same set, so the next account on this device never
/// starts from the previous one's data.
Future<void> clearStartupCaches() =>
    Future.wait([for (final cache in startupCaches) cache.clear()]);
