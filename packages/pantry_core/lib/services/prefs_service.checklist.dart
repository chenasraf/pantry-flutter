part of 'prefs_service.dart';

extension PrefsServiceChecklistSetters on PrefsService {
  Future<void> setDefaultItemTapAction(String value) async {
    if (!PrefsService._isValidTapAction(value)) return;
    if (_defaultItemTapAction == value) return;
    _defaultItemTapAction = value;
    await _storage.write(
      key: PrefsService._defaultItemTapActionKey,
      value: value,
    );
    notifyListeners();
  }

  Future<void> setDefaultItemLongPressAction(String value) async {
    if (!PrefsService._isValidLongPressAction(value)) return;
    if (_defaultItemLongPressAction == value) return;
    _defaultItemLongPressAction = value;
    await _storage.write(
      key: PrefsService._defaultItemLongPressActionKey,
      value: value,
    );
    notifyListeners();
  }

  Future<void> setReuseExistingItemsCache(String value) async {
    if (!PrefsService._isValidReuseExistingItems(value)) return;
    if (_reuseExistingItems == value) return;
    _reuseExistingItems = value;
    await _storage.write(
      key: PrefsService._reuseExistingItemsKey,
      value: value,
    );
    notifyListeners();
  }

  Future<void> setSuggestArchivedItemsCache(bool value) async {
    if (_suggestArchivedItems == value) return;
    _suggestArchivedItems = value;
    await _storage.write(
      key: PrefsService._suggestArchivedItemsKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setShopAllStoresCache(bool value) async {
    if (_shopAllStores == value) return;
    _shopAllStores = value;
    await _storage.write(
      key: PrefsService._shopAllStoresKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setBarcodeFillNameCache(bool value) async {
    if (_barcodeFillName == value) return;
    _barcodeFillName = value;
    await _storage.write(
      key: PrefsService._barcodeFillNameKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setBarcodeFillCategoryCache(bool value) async {
    if (_barcodeFillCategory == value) return;
    _barcodeFillCategory = value;
    await _storage.write(
      key: PrefsService._barcodeFillCategoryKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setBarcodeFillImageCache(bool value) async {
    if (_barcodeFillImage == value) return;
    _barcodeFillImage = value;
    await _storage.write(
      key: PrefsService._barcodeFillImageKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setChecklistView(String value) async {
    if (value != 'list' && value != 'cards') return;
    _checklistView = value;
    await _storage.write(key: PrefsService._checklistViewKey, value: value);
    notifyListeners();
  }

  Future<void> setChecklistCheckboxPosition(String value) async {
    if (value != 'start' && value != 'end') return;
    if (_checklistCheckboxPosition == value) return;
    _checklistCheckboxPosition = value;
    await _storage.write(
      key: PrefsService._checklistCheckboxPositionKey,
      value: value,
    );
    notifyListeners();
  }

  Future<void> setComposeBarPosition(String value) async {
    if (value != 'top' && value != 'bottom') return;
    if (_composeBarPosition == value) return;
    _composeBarPosition = value;
    await _storage.write(
      key: PrefsService._composeBarPositionKey,
      value: value,
    );
    notifyListeners();
  }

  Future<void> setChecklistDensity(String value) async {
    if (!PrefsService._validDensities.contains(value)) return;
    if (_checklistDensity == value) return;
    _checklistDensity = value;
    await _storage.write(key: PrefsService._checklistDensityKey, value: value);
    notifyListeners();
  }

  Future<void> setSwipeActionsEnabled(bool value) async {
    if (_swipeActionsEnabled == value) return;
    _swipeActionsEnabled = value;
    await _storage.write(
      key: PrefsService._swipeActionsEnabledKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setSwipeAction(String setting, String value) async {
    final choices = PrefsService.swipeChoices[setting];
    if (choices == null || !choices.contains(value)) return;
    if (swipeAction(setting) == value) return;
    _swipeActions[setting] = value;
    await _storage.write(
      key: PrefsService._swipeActionKey(setting),
      value: value,
    );
    notifyListeners();
  }

  Future<void> setGestureAction(String setting, String value) async {
    final choices = PrefsService.gestureChoices[setting];
    if (choices == null || !choices.contains(value)) return;
    if (gestureAction(setting) == value) return;
    _gestureActions[setting] = value;
    await _storage.write(
      key: PrefsService._gestureActionKey(setting),
      value: value,
    );
    notifyListeners();
  }

  /// Puts [value] in [tab]'s main button (or its side button when [main] is
  /// false). Picking what the other button already holds swaps the two, so the
  /// same thing is never offered twice.
  Future<void> setNavButton(
    String tab, {
    required bool main,
    required String value,
  }) async {
    if (!PrefsService.navButtonTabs.contains(tab) ||
        !PrefsService.navButtonChoices.contains(value)) {
      return;
    }
    var mainValue = navMainButton(tab);
    var sideValue = navSideButton(tab);
    if (main) {
      if (value != 'none' && sideValue == value) sideValue = mainValue;
      mainValue = value;
    } else {
      if (value != 'none' && mainValue == value) mainValue = sideValue;
      sideValue = value;
    }
    _navMain[tab] = mainValue;
    _navSide[tab] = sideValue;
    await _storage.write(key: PrefsService._navMainKey(tab), value: mainValue);
    await _storage.write(key: PrefsService._navSideKey(tab), value: sideValue);
    notifyListeners();
  }

  Future<void> setListMenuStyle(String value) async {
    if (!PrefsService._validListMenuStyles.contains(value)) return;
    if (_listMenuStyle == value) return;
    _listMenuStyle = value;
    await _storage.write(key: PrefsService._listMenuStyleKey, value: value);
    notifyListeners();
  }

  Future<void> setListFiltersShared(bool value) async {
    if (_listFiltersShared == value) return;
    _listFiltersShared = value;
    await _storage.write(
      key: PrefsService._listFiltersSharedKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setTruncateItemNames(bool value) async {
    if (_truncateItemNames == value) return;
    _truncateItemNames = value;
    await _storage.write(
      key: PrefsService._truncateItemNamesKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setSmartItemInput(bool value) async {
    if (_smartItemInput == value) return;
    _smartItemInput = value;
    await _storage.write(
      key: PrefsService._smartItemInputKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setKeepScreenOnWhileShopping(bool value) async {
    if (_keepScreenOnWhileShopping == value) return;
    _keepScreenOnWhileShopping = value;
    await _storage.write(
      key: PrefsService._keepScreenOnWhileShoppingKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setNotesCheckedToBottom(bool value) async {
    if (_notesCheckedToBottom == value) return;
    _notesCheckedToBottom = value;
    await _storage.write(
      key: PrefsService._notesCheckedToBottomKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setItemDescriptionDisplay(String value) async {
    if (!PrefsService._validItemDescriptionDisplays.contains(value)) return;
    if (_itemDescriptionDisplay == value) return;
    _itemDescriptionDisplay = value;
    await _storage.write(
      key: PrefsService._itemDescriptionDisplayKey,
      value: value,
    );
    notifyListeners();
  }

  Future<void> setChecklistListFilter(Set<int> ids) async {
    _checklistListFilter = {...ids};
    await _storage.write(
      key: PrefsService._checklistListFilterKey,
      value: _checklistListFilter.isEmpty ? '' : _checklistListFilter.join(','),
    );
    notifyListeners();
  }

  /// Replace the hidden set wholesale. The seed a watch receives at pairing
  /// arrives as one value, and applying it chip by chip would write the file
  /// once per chip before the app has drawn anything.
  Future<void> setHiddenItemChips(Set<String> keys) async {
    _hiddenItemChips = {...keys};
    await _storage.write(
      key: PrefsService._hiddenItemChipsKey,
      value: _hiddenItemChips.isEmpty ? '' : _hiddenItemChips.join(','),
    );
    notifyListeners();
  }

  Future<void> setItemChipVisible(String key, bool visible) async {
    final changed = visible
        ? _hiddenItemChips.remove(key)
        : _hiddenItemChips.add(key);
    if (!changed) return;
    await _storage.write(
      key: PrefsService._hiddenItemChipsKey,
      value: _hiddenItemChips.isEmpty ? '' : _hiddenItemChips.join(','),
    );
    notifyListeners();
  }

  Future<void> setChecklistDoneCollapsed(bool value) async {
    _checklistDoneCollapsed = value;
    await _storage.write(
      key: PrefsService._checklistDoneCollapsedKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setAllListsProgressHeroHidden(bool value) async {
    if (_allListsProgressHeroHidden == value) return;
    _allListsProgressHeroHidden = value;
    await _storage.write(
      key: PrefsService._allListsProgressHeroHiddenKey,
      value: value.toString(),
    );
    notifyListeners();
  }

  Future<void> setListProgressHeroHidden(int id, bool hidden) async {
    final changed = hidden
        ? _progressHeroHiddenListIds.add(id)
        : _progressHeroHiddenListIds.remove(id);
    if (!changed) return;
    await _storage.write(
      key: PrefsService._progressHeroHiddenListIdsKey,
      value: _progressHeroHiddenListIds.isEmpty
          ? ''
          : _progressHeroHiddenListIds.join(','),
    );
    notifyListeners();
  }

  Future<void> hideRestockNotice(int id) async {
    if (!_restockNoticeHiddenListIds.add(id)) return;
    await _storage.write(
      key: PrefsService._restockNoticeHiddenListIdsKey,
      value: _restockNoticeHiddenListIds.join(','),
    );
    notifyListeners();
  }

  Future<void> setPutAwayOpen(int houseId, bool open) async {
    final changed = open
        ? _putAwayOpenHouseIds.add(houseId)
        : _putAwayOpenHouseIds.remove(houseId);
    if (!changed) return;
    await _storage.write(
      key: PrefsService._putAwayOpenHouseIdsKey,
      value: _putAwayOpenHouseIds.join(','),
    );
    notifyListeners();
  }
}
