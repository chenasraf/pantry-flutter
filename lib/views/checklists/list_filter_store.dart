import 'package:pantry_core/models/list_kind.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/utils/price.dart';
import 'package:pantry_core/utils/search_operators.dart';

/// The item filters picked on a list view: categories, stores, labels, price,
/// stock and custom fields, each with its "none" choice where it has one.
class ListFilters {
  final Set<int> categoryIds = {};
  bool noCategory = false;
  final Set<int> storeIds = {};
  bool noStore = false;
  final Set<int> labelIds = {};
  bool noLabel = false;
  PriceFilter price = PriceFilter.empty;
  bool stockNeedsRestock = false;
  bool stockInStock = false;
  final List<FieldFilter> fields = [];

  ListFilters();

  ListFilters.copyOf(ListFilters other)
    : noCategory = other.noCategory,
      noStore = other.noStore,
      noLabel = other.noLabel,
      price = other.price,
      stockNeedsRestock = other.stockNeedsRestock,
      stockInStock = other.stockInStock {
    categoryIds.addAll(other.categoryIds);
    storeIds.addAll(other.storeIds);
    labelIds.addAll(other.labelIds);
    fields.addAll(other.fields);
  }
}

/// Where every list view keeps its [ListFilters], so the "list filters"
/// setting can give each kind of list its own or share one set across them,
/// whichever tab a list opens in.
class ListFilterStore {
  ListFilterStore._();
  static final ListFilterStore instance = ListFilterStore._();

  static const _sharedKey = 'shared';

  final Map<String, ListFilters> _byKey = {};
  final Map<Object, void Function()> _views = {};

  /// The filters a view showing a list of [kind] applies. Switching to shared
  /// starts from the filters of the kind asked for first, the one on screen,
  /// rather than from nothing.
  ListFilters filtersFor(ListKind kind) {
    if (!PrefsService.instance.listFiltersShared) {
      return _byKey.putIfAbsent(kind.name, ListFilters.new);
    }
    return _byKey.putIfAbsent(
      _sharedKey,
      () => switch (_byKey[kind.name]) {
        final own? => ListFilters.copyOf(own),
        null => ListFilters(),
      },
    );
  }

  /// Has [onChanged] run when another view changes filters this one shares.
  void watch(Object view, void Function() onChanged) =>
      _views[view] = onChanged;

  /// Forgets every filter once no list view is left: filters last as long as
  /// the views showing them, not across a restart.
  void unwatch(Object view) {
    _views.remove(view);
    if (_views.isEmpty) {
      _byKey.clear();
      _houseId = null;
    }
  }

  /// Tells the other views that [source] may have changed the filters, which
  /// only concerns them while the filters are shared.
  void changed(Object source) {
    if (!PrefsService.instance.listFiltersShared) return;
    for (final MapEntry(key: view, value: onChanged) in [..._views.entries]) {
      if (view != source) onChanged();
    }
  }

  int? _houseId;

  /// Starts over for [houseId] when it isn't the house the filters were picked
  /// in, whose categories, stores and labels mean nothing in another.
  void useHouse(int houseId) {
    if (_houseId == houseId) return;
    _houseId = houseId;
    _byKey.clear();
  }
}
