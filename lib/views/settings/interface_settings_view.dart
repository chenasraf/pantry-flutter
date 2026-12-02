import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/services/user_prefs_service.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/services/checklist_widget_service.dart';
import 'package:pantry/views/settings/chip_visibility_view.dart';
import 'package:pantry/views/settings/fill_from_item_defaults_tile.dart';
import 'package:pantry/views/settings/nav_order_view.dart';
import 'package:pantry/views/settings/settings_tiles.dart';

/// The pages Settings → Interface splits into, one per area of the app.
enum InterfacePage { navigation, lists, notes, photos, device }

/// Settings → Interface: a row per [InterfacePage].
class InterfaceSettingsView extends StatelessWidget {
  /// Drawn beside the settings sidebar rather than as a screen of its own, so
  /// the row naming it is already on show and a bar repeating that name is
  /// chrome for nothing.
  final bool embedded;

  const InterfaceSettingsView({super.key, this.embedded = false});

  static ({IconData icon, String title, String subtitle}) entry(
    InterfacePage page,
  ) => switch (page) {
    InterfacePage.navigation => (
      icon: Icons.menu_open,
      title: m.settings.interfaceNavigationPage,
      subtitle: m.settings.interfaceNavigationPageBody,
    ),
    InterfacePage.lists => (
      icon: Icons.checklist,
      title: m.settings.interfaceListsSection,
      subtitle: m.settings.interfaceListsPageBody,
    ),
    InterfacePage.notes => (
      icon: Icons.sticky_note_2_outlined,
      title: m.settings.interfaceNotesSection,
      subtitle: m.settings.interfaceNotesPageBody,
    ),
    InterfacePage.photos => (
      icon: Icons.photo_library_outlined,
      title: m.settings.interfacePhotosSection,
      subtitle: m.settings.interfacePhotosPageBody,
    ),
    InterfacePage.device => (
      icon: Icons.phone_android,
      title: m.settings.interfaceDevicePage,
      subtitle: m.settings.interfaceDevicePageBody,
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: embedded
          ? null
          : AppBar(title: Text(m.settings.interfaceSection)),
      body: SettingsList(
        children: [
          SettingsGroup(
            children: [
              for (final page in InterfacePage.values)
                if (InterfacePageView.hasRows(page))
                  SettingsPageTile(
                    icon: entry(page).icon,
                    title: entry(page).title,
                    subtitle: entry(page).subtitle,
                    onTap: () => InterfacePageView.open(context, page),
                  ),
            ],
          ),
        ],
      ),
    );
  }
}

/// One page of Settings → Interface.
class InterfacePageView extends StatelessWidget {
  final InterfacePage page;

  const InterfacePageView({super.key, required this.page});

  static Future<void> open(BuildContext context, InterfacePage page) =>
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => InterfacePageView(page: page)));

  /// Whether [page] has anything to show with this server: the device page's
  /// only row is about shopping.
  static bool hasRows(InterfacePage page) =>
      page != InterfacePage.device || ServerFeature.shopping;

  static const _checkboxPositionOptions = ['start', 'end'];
  static const _composeBarPositionOptions = ['bottom', 'top'];
  static const _densityOptions = ['normal', 'dense', 'compact'];
  static const _itemViewOptions = ['list', 'cards'];
  static const _itemDescriptionOptions = ['off', 'line', 'chip'];
  static const _listMenuStyleOptions = ['grid', 'list'];
  static const _itemTapActionOptions = ['done', 'view', 'edit', 'none'];
  static const _itemLongPressActionOptions = [
    'menu',
    'multiselect',
    'done',
    'view',
    'edit',
    'none',
  ];
  static const _reuseExistingItemsOptions = ['ask', 'reuse', 'never'];

  static Future<void> _setItemTapAction(
    BuildContext context,
    String? value,
  ) async {
    if (value == null) return;
    final prefs = context.read<PrefsService>();
    if (value == prefs.defaultItemTapAction) return;
    await prefs.setDefaultItemTapAction(value);
    await ChecklistWidgetService.instance.refreshAll();
  }

  static String _itemTapActionLabel(String value) => switch (value) {
    'done' => m.settings.itemTapActionNames.done,
    'edit' => m.settings.itemTapActionNames.edit,
    'none' => m.settings.itemTapActionNames.none,
    _ => m.settings.itemTapActionNames.view,
  };

  static Future<void> _setItemLongPressAction(
    BuildContext context,
    String? value,
  ) async {
    if (value == null) return;
    final prefs = context.read<PrefsService>();
    if (value == prefs.defaultItemLongPressAction) return;
    await prefs.setDefaultItemLongPressAction(value);
  }

  static String _itemLongPressActionLabel(String value) => switch (value) {
    'menu' => m.settings.itemLongPressActionNames.menu,
    'multiselect' => m.settings.itemLongPressActionNames.multiselect,
    'done' => m.settings.itemLongPressActionNames.done,
    'edit' => m.settings.itemLongPressActionNames.edit,
    'none' => m.settings.itemLongPressActionNames.none,
    _ => m.settings.itemLongPressActionNames.view,
  };

  static Widget _swipeTile(
    BuildContext context,
    PrefsService prefs,
    String setting,
  ) {
    final names = m.settings.swipeActionNames;
    return ChoiceSettingTile<String>(
      icon: setting.endsWith('_right')
          ? Icons.swipe_right_outlined
          : Icons.swipe_left_outlined,
      title: switch (setting) {
        'checklist_right' => m.settings.swipeChecklistRight,
        'checklist_left' => m.settings.swipeChecklistLeft,
        'inventory_right' => m.settings.swipeInventoryRight,
        'inventory_left' => m.settings.swipeInventoryLeft,
        _ => m.settings.swipeShoppingRight,
      },
      subtitle: m.settings.swipeSideBody,
      value: prefs.swipeAction(setting),
      options: PrefsService.swipeChoices[setting]!,
      labelOf: (value) => switch (value) {
        'done' => names.done,
        'renew' => names.renew,
        'view' => names.view,
        'edit' => names.edit,
        'move' => names.move,
        'copy' => names.copy,
        'archive' => names.archive,
        'delete' => names.delete,
        _ => names.none,
      },
      onChanged: (value) {
        if (value != null) {
          context.read<PrefsService>().setSwipeAction(setting, value);
        }
      },
    );
  }

  /// A tap or long-press setting for notes or photos, offering
  /// [PrefsService.gestureChoices] for [setting].
  static Widget _gestureTile(
    BuildContext context,
    PrefsService prefs,
    String setting,
  ) {
    final names = m.settings.gestureActionNames;
    final longPress = setting.endsWith('_long_press');
    return ChoiceSettingTile<String>(
      icon: longPress ? Icons.touch_app : Icons.touch_app_outlined,
      title: switch (setting) {
        'notes_tap' => m.settings.noteTapAction,
        'notes_long_press' => m.settings.noteLongPressAction,
        'photos_tap' => m.settings.photoTapAction,
        _ => m.settings.photoLongPressAction,
      },
      subtitle: switch (setting) {
        'notes_tap' => m.settings.noteTapActionBody,
        'notes_long_press' => m.settings.noteLongPressActionBody,
        'photos_tap' => m.settings.photoTapActionBody,
        _ => m.settings.photoLongPressActionBody,
      },
      value: prefs.gestureAction(setting),
      options: PrefsService.gestureChoices[setting]!,
      labelOf: (value) => switch (value) {
        'open' => names.open,
        'edit' => names.edit,
        'menu' => names.menu,
        'select' => names.select,
        _ => names.none,
      },
      onChanged: (value) {
        if (value != null) {
          context.read<PrefsService>().setGestureAction(setting, value);
        }
      },
    );
  }

  static Future<void> _setCheckboxPosition(
    BuildContext context,
    String? value,
  ) async {
    if (value == null) return;
    final prefs = context.read<PrefsService>();
    if (value == prefs.checklistCheckboxPosition) return;
    await prefs.setChecklistCheckboxPosition(value);
  }

  static String _checkboxPositionLabel(String value) => switch (value) {
    'end' => m.settings.checkboxPositionNames.end,
    _ => m.settings.checkboxPositionNames.start,
  };

  static Future<void> _setComposeBarPosition(
    BuildContext context,
    String? value,
  ) async {
    if (value == null) return;
    final prefs = context.read<PrefsService>();
    if (value == prefs.composeBarPosition) return;
    await prefs.setComposeBarPosition(value);
  }

  static String _composeBarPositionLabel(String value) => switch (value) {
    'top' => m.settings.composeBarPositionNames.top,
    _ => m.settings.composeBarPositionNames.bottom,
  };

  static String _itemViewLabel(String value) => switch (value) {
    'cards' => m.settings.itemViewNames.cards,
    _ => m.settings.itemViewNames.list,
  };

  static Future<void> _setDensity(BuildContext context, String? value) async {
    if (value == null) return;
    final prefs = context.read<PrefsService>();
    if (value == prefs.checklistDensity) return;
    await prefs.setChecklistDensity(value);
  }

  static String _densityLabel(String value) => switch (value) {
    'dense' => m.settings.densityNames.dense,
    'compact' => m.settings.densityNames.compact,
    _ => m.settings.densityNames.normal,
  };

  static Future<void> _setItemDescription(
    BuildContext context,
    String? value,
  ) async {
    if (value == null) return;
    final prefs = context.read<PrefsService>();
    if (value == prefs.itemDescriptionDisplay) return;
    await prefs.setItemDescriptionDisplay(value);
  }

  static String _itemDescriptionLabel(String value) => switch (value) {
    'line' => m.settings.itemDescriptionNames.line,
    'chip' => m.settings.itemDescriptionNames.chip,
    _ => m.settings.itemDescriptionNames.off,
  };

  // -- Account-scoped prefs, synced to the server through the sync queue --

  static Future<void> _setReuseExistingItems(
    BuildContext context,
    String? value,
  ) async {
    if (value == null) return;
    if (value == context.read<PrefsService>().reuseExistingItems) return;
    await UserPrefsService.instance.setReuseExistingItems(value);
  }

  static String _reuseExistingItemsLabel(String value) => switch (value) {
    'reuse' => m.settings.reuseExistingItemsNames.reuse,
    'never' => m.settings.reuseExistingItemsNames.never,
    _ => m.settings.reuseExistingItemsNames.ask,
  };

  static String _listMenuStyleLabel(String value) => switch (value) {
    'list' => m.settings.listMenuStyleNames.list,
    _ => m.settings.listMenuStyleNames.grid,
  };

  /// [tab]'s two bottom buttons, each offering the tab's own action (labelled
  /// [actionLabel]; null where the tab has none), Search or nothing. Picking
  /// what the other holds swaps them. With a pointer, search stays at the top
  /// and the side button only ever held it, so only the main button's own
  /// action is left to choose.
  static List<Widget> _navButtonTiles(
    BuildContext context,
    PrefsService prefs, {
    required String tab,
    required String? actionLabel,
  }) {
    final pointer = usesPointer(context);
    if (pointer && actionLabel == null) return const [];
    final options = [
      if (actionLabel != null) 'action',
      if (!pointer) 'search',
      'none',
    ];
    String labelOf(String value) => switch (value) {
      'action' => actionLabel ?? '',
      'search' => m.settings.navButtonNames.search,
      _ => m.settings.navButtonNames.none,
    };
    String shown(String value) => options.contains(value) ? value : 'none';
    return [
      ChoiceSettingTile<String>(
        icon: Icons.radio_button_checked,
        title: m.settings.mainButton,
        subtitle: m.settings.mainButtonBody,
        value: shown(prefs.navMainButton(tab)),
        options: options,
        labelOf: labelOf,
        onChanged: (value) {
          if (value != null) {
            context.read<PrefsService>().setNavButton(
              tab,
              main: true,
              value: value,
            );
          }
        },
      ),
      if (!pointer)
        ChoiceSettingTile<String>(
          icon: Icons.radio_button_unchecked,
          title: m.settings.sideButton,
          subtitle: m.settings.sideButtonBody,
          value: shown(prefs.navSideButton(tab)),
          options: options,
          labelOf: labelOf,
          onChanged: (value) {
            if (value != null) {
              context.read<PrefsService>().setNavButton(
                tab,
                main: false,
                value: value,
              );
            }
          },
        ),
    ];
  }

  static List<Widget> _section(String title, List<Widget> rows) => [
    SettingsGroup(title: title, children: rows),
  ];

  static List<Widget> _rows(
    BuildContext context,
    PrefsService prefs,
    InterfacePage page,
  ) => switch (page) {
    InterfacePage.navigation => _navigationRows(context, prefs),
    InterfacePage.lists => _listsRows(context, prefs),
    InterfacePage.notes => [
      SettingsGroup(
        children: [
          SwitchSettingTile(
            icon: Icons.checklist,
            title: m.settings.notesCheckedToBottom,
            subtitle: m.settings.notesCheckedToBottomBody,
            value: prefs.notesCheckedToBottom,
            onChanged: (value) =>
                context.read<PrefsService>().setNotesCheckedToBottom(value),
          ),
        ],
      ),
      SettingsGroup(
        children: [
          _gestureTile(context, prefs, 'notes_tap'),
          _gestureTile(context, prefs, 'notes_long_press'),
        ],
      ),
    ],
    InterfacePage.photos => [
      SettingsGroup(
        children: [
          _gestureTile(context, prefs, 'photos_tap'),
          _gestureTile(context, prefs, 'photos_long_press'),
        ],
      ),
    ],
    InterfacePage.device => [
      SettingsGroup(
        children: [
          if (ServerFeature.shopping)
            SwitchSettingTile(
              icon: Icons.light_mode_outlined,
              title: m.settings.keepScreenOnWhileShopping,
              subtitle: m.settings.keepScreenOnWhileShoppingBody,
              value: prefs.keepScreenOnWhileShopping,
              onChanged: (value) => context
                  .read<PrefsService>()
                  .setKeepScreenOnWhileShopping(value),
            ),
        ],
      ),
    ],
  };

  static List<Widget> _navigationRows(
    BuildContext context,
    PrefsService prefs,
  ) => [
    ..._section(m.settings.interfaceNavigationSection, [
      SettingsPageTile(
        icon: Icons.reorder,
        title: m.settings.navOrderTitle,
        subtitle: m.settings.navOrderSubtitle,
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const NavOrderView())),
      ),
      ChoiceSettingTile<String>(
        icon: Icons.grid_view,
        title: m.settings.listMenuStyle,
        subtitle: m.settings.listMenuStyleBody,
        value: prefs.listMenuStyle,
        options: _listMenuStyleOptions,
        labelOf: _listMenuStyleLabel,
        descriptionOf: (value) => switch (value) {
          'list' => m.settings.listMenuStyleHints.list,
          _ => m.settings.listMenuStyleHints.grid,
        },
        onChanged: (value) {
          if (value != null) {
            context.read<PrefsService>().setListMenuStyle(value);
          }
        },
      ),
      // Mobile keeps the bar pinned to the bottom, where the keyboard rises to
      // meet it.
      if (PlatformInfo.isDesktop)
        ChoiceSettingTile<String>(
          icon: Icons.vertical_align_bottom,
          title: m.settings.composeBarPosition,
          subtitle: m.settings.composeBarPositionBody,
          value: prefs.composeBarPosition,
          options: _composeBarPositionOptions,
          labelOf: _composeBarPositionLabel,
          onChanged: (value) => _setComposeBarPosition(context, value),
        ),
    ]),
    ..._section(
      m.settings.interfaceListsSection,
      _navButtonTiles(
        context,
        prefs,
        tab: 'lists',
        actionLabel: ServerFeature.shopping ? m.shopping.startShopping : null,
      ),
    ),
    ..._section(
      m.settings.interfaceNotesSection,
      _navButtonTiles(
        context,
        prefs,
        tab: 'notes',
        actionLabel: m.settings.navButtonNames.addNote,
      ),
    ),
    ..._section(
      m.settings.interfacePhotosSection,
      _navButtonTiles(
        context,
        prefs,
        tab: 'photos',
        actionLabel: m.settings.navButtonNames.addPhoto,
      ),
    ),
  ];

  static List<Widget> _listsRows(BuildContext context, PrefsService prefs) => [
    ..._section(m.settings.interfaceDisplaySection, [
      ChoiceSettingTile<String>(
        icon: Icons.view_agenda_outlined,
        title: m.settings.itemView,
        subtitle: m.settings.itemViewBody,
        value: prefs.checklistView,
        options: _itemViewOptions,
        labelOf: _itemViewLabel,
        onChanged: (value) {
          if (value != null) {
            context.read<PrefsService>().setChecklistView(value);
          }
        },
      ),
      ChoiceSettingTile<String>(
        icon: Icons.density_medium,
        title: m.settings.density,
        subtitle: m.settings.densityBody,
        value: prefs.checklistDensity,
        options: _densityOptions,
        labelOf: _densityLabel,
        descriptionOf: (value) => switch (value) {
          'dense' => m.settings.densityHints.dense,
          'compact' => m.settings.densityHints.compact,
          _ => m.settings.densityHints.normal,
        },
        onChanged: (value) => _setDensity(context, value),
      ),
      ChoiceSettingTile<String>(
        icon: Icons.check_box_outlined,
        title: m.settings.checkboxPosition,
        subtitle: m.settings.checkboxPositionBody,
        value: prefs.checklistCheckboxPosition,
        options: _checkboxPositionOptions,
        labelOf: _checkboxPositionLabel,
        onChanged: (value) => _setCheckboxPosition(context, value),
      ),
      SwitchSettingTile(
        icon: Icons.notes_outlined,
        title: m.settings.truncateItemNames,
        subtitle: m.settings.truncateItemNamesBody,
        value: prefs.truncateItemNames,
        onChanged: (value) =>
            context.read<PrefsService>().setTruncateItemNames(value),
      ),
      ChoiceSettingTile<String>(
        icon: Icons.subject,
        title: m.settings.itemDescription,
        subtitle: m.settings.itemDescriptionBody,
        value: prefs.itemDescriptionDisplay,
        options: _itemDescriptionOptions,
        labelOf: _itemDescriptionLabel,
        descriptionOf: (value) => switch (value) {
          'line' => m.settings.itemDescriptionHints.line,
          'chip' => m.settings.itemDescriptionHints.chip,
          _ => m.settings.itemDescriptionHints.off,
        },
        onChanged: (value) => _setItemDescription(context, value),
      ),
      SettingsPageTile(
        icon: Icons.label_outline,
        title: m.settings.visibleChipsTitle,
        subtitle: m.settings.visibleChipsSubtitle,
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const ChipVisibilityView())),
      ),
    ]),
    ..._section(m.settings.interfaceItemActionsSection, [
      ChoiceSettingTile<String>(
        icon: Icons.touch_app_outlined,
        title: m.settings.defaultItemTapAction,
        subtitle: m.settings.defaultItemTapActionBody,
        value: prefs.defaultItemTapAction,
        options: _itemTapActionOptions,
        labelOf: _itemTapActionLabel,
        onChanged: (value) => _setItemTapAction(context, value),
      ),
      ChoiceSettingTile<String>(
        icon: Icons.touch_app,
        title: m.settings.defaultItemLongPressAction,
        subtitle: m.settings.defaultItemLongPressActionBody,
        value: prefs.defaultItemLongPressAction,
        options: _itemLongPressActionOptions,
        labelOf: _itemLongPressActionLabel,
        descriptionOf: (value) => switch (value) {
          'menu' => m.settings.itemLongPressActionHints.menu,
          'multiselect' => m.settings.itemLongPressActionHints.multiselect,
          _ => null,
        },
        onChanged: (value) => _setItemLongPressAction(context, value),
      ),
      SwitchSettingTile(
        icon: Icons.swipe_outlined,
        // With a pointer the actions appear on hover rather than by a swipe, so
        // the swipe-specific wording doesn't apply.
        title: usesPointer(context)
            ? m.settings.itemActions
            : m.settings.swipeActions,
        subtitle: usesPointer(context)
            ? m.settings.itemActionsBody
            : m.settings.swipeActionsBody,
        value: prefs.swipeActionsEnabled,
        onChanged: (value) =>
            context.read<PrefsService>().setSwipeActionsEnabled(value),
      ),
      if (prefs.swipeActionsEnabled) ...[
        _swipeTile(context, prefs, 'checklist_right'),
        _swipeTile(context, prefs, 'checklist_left'),
        _swipeTile(context, prefs, 'inventory_right'),
        _swipeTile(context, prefs, 'inventory_left'),
      ],
      _swipeTile(context, prefs, 'shopping_right'),
    ]),
    ..._section(m.settings.interfaceFiltersSection, [
      ChoiceSettingTile<bool>(
        icon: Icons.filter_list,
        title: m.settings.listFilters,
        subtitle: m.settings.listFiltersBody,
        value: prefs.listFiltersShared,
        options: const [false, true],
        labelOf: (shared) => shared
            ? m.settings.listFiltersShared
            : m.settings.listFiltersSeparate,
        descriptionOf: (shared) => shared
            ? m.settings.listFiltersSharedHint
            : m.settings.listFiltersSeparateHint,
        onChanged: (shared) {
          if (shared != null) {
            context.read<PrefsService>().setListFiltersShared(shared);
          }
        },
      ),
    ]),
    ..._section(m.settings.interfaceAddingSection, [
      SwitchSettingTile(
        icon: Icons.auto_awesome_outlined,
        title: m.settings.smartItemInput,
        subtitle: m.settings.smartItemInputBody,
        value: prefs.smartItemInput,
        onChanged: (value) =>
            context.read<PrefsService>().setSmartItemInput(value),
      ),
      if (ServerFeature.reuseExistingItems)
        ChoiceSettingTile<String>(
          icon: Icons.autorenew,
          title: m.settings.reuseExistingItems,
          subtitle: m.settings.reuseExistingItemsBody,
          value: prefs.reuseExistingItems,
          options: _reuseExistingItemsOptions,
          labelOf: _reuseExistingItemsLabel,
          descriptionOf: (value) => switch (value) {
            'reuse' => m.settings.reuseExistingItemsHints.reuse,
            'never' => m.settings.reuseExistingItemsHints.never,
            _ => m.settings.reuseExistingItemsHints.ask,
          },
          onChanged: (value) => _setReuseExistingItems(context, value),
        ),
      if (ServerFeature.prefSuggestArchivedItems)
        SwitchSettingTile(
          icon: Icons.archive_outlined,
          title: m.settings.suggestArchivedItems,
          subtitle: m.settings.suggestArchivedItemsBody,
          value: prefs.suggestArchivedItems,
          onChanged: (value) =>
              UserPrefsService.instance.setSuggestArchivedItems(value),
        ),
      if (ServerFeature.templates && prefs.lastHouseId != null)
        FillFromItemDefaultsTile(
          key: ValueKey(prefs.lastHouseId),
          houseId: prefs.lastHouseId!,
        ),
    ]),
    ..._section(m.settings.interfaceBarcodeSection, [
      if (ServerFeature.prefBarcodeFill) ...[
        SwitchSettingTile(
          icon: Icons.label_outline,
          title: m.settings.barcodeFillName,
          subtitle: m.settings.barcodeFillNameBody,
          value: prefs.barcodeFillName,
          onChanged: (value) =>
              UserPrefsService.instance.setBarcodeFill(name: value),
        ),
        SwitchSettingTile(
          icon: Icons.category_outlined,
          title: m.settings.barcodeFillCategory,
          subtitle: m.settings.barcodeFillCategoryBody,
          value: prefs.barcodeFillCategory,
          onChanged: (value) =>
              UserPrefsService.instance.setBarcodeFill(category: value),
        ),
        SwitchSettingTile(
          icon: Icons.image_outlined,
          title: m.settings.barcodeFillImage,
          subtitle: m.settings.barcodeFillImageBody,
          value: prefs.barcodeFillImage,
          onChanged: (value) =>
              UserPrefsService.instance.setBarcodeFill(image: value),
        ),
      ],
    ]),
  ];

  static String title(InterfacePage page) =>
      InterfaceSettingsView.entry(page).title;

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<PrefsService>();
    return settingsScaffold(
      context,
      appBar: AppBar(title: Text(title(page))),
      body: SettingsList(children: _rows(context, prefs, page)),
    );
  }
}
