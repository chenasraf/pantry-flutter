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

class InterfaceSettingsView extends StatelessWidget {
  /// Drawn beside the settings sidebar rather than as a screen of its own, so
  /// the row naming it is already on show and a bar repeating that name is
  /// chrome for nothing.
  final bool embedded;

  const InterfaceSettingsView({super.key, this.embedded = false});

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

  static Widget _swipeTile(
    BuildContext context,
    PrefsService prefs,
    String setting,
  ) {
    final names = m.settings.swipeActionNames;
    return DropdownSettingTile<String>(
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

  static String _itemLongPressActionLabel(String value) => switch (value) {
    'menu' => m.settings.itemLongPressActionNames.menu,
    'multiselect' => m.settings.itemLongPressActionNames.multiselect,
    'done' => m.settings.itemLongPressActionNames.done,
    'edit' => m.settings.itemLongPressActionNames.edit,
    'none' => m.settings.itemLongPressActionNames.none,
    _ => m.settings.itemLongPressActionNames.view,
  };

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
      DropdownSettingTile<String>(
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
        DropdownSettingTile<String>(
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

  /// A header plus its rows, or nothing at all when the server or platform
  /// leaves the section without a single row.
  static List<Widget> _section(String title, List<Widget> rows) =>
      rows.isEmpty ? const [] : [SettingsSectionHeader(title), ...rows];

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<PrefsService>();

    final navigation = <Widget>[
      SettingsPageTile(
        icon: Icons.reorder,
        title: m.settings.navOrderTitle,
        subtitle: m.settings.navOrderSubtitle,
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const NavOrderView())),
      ),
    ];

    final lists = <Widget>[
      ..._navButtonTiles(
        context,
        prefs,
        tab: 'lists',
        actionLabel: ServerFeature.shopping ? m.shopping.startShopping : null,
      ),
      DropdownSettingTile<String>(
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
      DropdownSettingTile<String>(
        icon: Icons.density_medium,
        title: m.settings.density,
        subtitle: m.settings.densityBody,
        value: prefs.checklistDensity,
        options: _densityOptions,
        labelOf: _densityLabel,
        onChanged: (value) => _setDensity(context, value),
      ),
      DropdownSettingTile<String>(
        icon: Icons.check_box_outlined,
        title: m.settings.checkboxPosition,
        subtitle: m.settings.checkboxPositionBody,
        value: prefs.checklistCheckboxPosition,
        options: _checkboxPositionOptions,
        labelOf: _checkboxPositionLabel,
        onChanged: (value) => _setCheckboxPosition(context, value),
      ),
      SwitchListTile(
        secondary: const Icon(Icons.notes_outlined),
        title: Text(m.settings.truncateItemNames),
        subtitle: Text(m.settings.truncateItemNamesBody),
        value: prefs.truncateItemNames,
        onChanged: (value) =>
            context.read<PrefsService>().setTruncateItemNames(value),
      ),
      DropdownSettingTile<String>(
        icon: Icons.subject,
        title: m.settings.itemDescription,
        subtitle: m.settings.itemDescriptionBody,
        value: prefs.itemDescriptionDisplay,
        options: _itemDescriptionOptions,
        labelOf: _itemDescriptionLabel,
        onChanged: (value) => _setItemDescription(context, value),
      ),
      DropdownSettingTile<String>(
        icon: Icons.grid_view,
        title: m.settings.listMenuStyle,
        subtitle: m.settings.listMenuStyleBody,
        value: prefs.listMenuStyle,
        options: _listMenuStyleOptions,
        labelOf: _listMenuStyleLabel,
        onChanged: (value) {
          if (value != null) {
            context.read<PrefsService>().setListMenuStyle(value);
          }
        },
      ),
      SettingsPageTile(
        icon: Icons.label_outline,
        title: m.settings.visibleChipsTitle,
        subtitle: m.settings.visibleChipsSubtitle,
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const ChipVisibilityView())),
      ),
    ];

    final itemActions = <Widget>[
      DropdownSettingTile<String>(
        icon: Icons.touch_app_outlined,
        title: m.settings.defaultItemTapAction,
        subtitle: m.settings.defaultItemTapActionBody,
        value: prefs.defaultItemTapAction,
        options: _itemTapActionOptions,
        labelOf: _itemTapActionLabel,
        onChanged: (value) => _setItemTapAction(context, value),
      ),
      DropdownSettingTile<String>(
        icon: Icons.touch_app,
        title: m.settings.defaultItemLongPressAction,
        subtitle: m.settings.defaultItemLongPressActionBody,
        value: prefs.defaultItemLongPressAction,
        options: _itemLongPressActionOptions,
        labelOf: _itemLongPressActionLabel,
        onChanged: (value) => _setItemLongPressAction(context, value),
      ),
      SwitchListTile(
        secondary: const Icon(Icons.swipe_outlined),
        // With a pointer the actions are pinned in view rather than revealed by a
        // swipe, so the swipe-specific wording doesn't apply.
        title: Text(
          usesPointer(context)
              ? m.settings.itemActions
              : m.settings.swipeActions,
        ),
        subtitle: Text(
          usesPointer(context)
              ? m.settings.itemActionsBody
              : m.settings.swipeActionsBody,
        ),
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
    ];

    final adding = <Widget>[
      // Mobile keeps the bar pinned to the bottom, where the keyboard rises to
      // meet it.
      if (PlatformInfo.isDesktop)
        DropdownSettingTile<String>(
          icon: Icons.vertical_align_bottom,
          title: m.settings.composeBarPosition,
          subtitle: m.settings.composeBarPositionBody,
          value: prefs.composeBarPosition,
          options: _composeBarPositionOptions,
          labelOf: _composeBarPositionLabel,
          onChanged: (value) => _setComposeBarPosition(context, value),
        ),
      SwitchListTile(
        secondary: const Icon(Icons.auto_awesome_outlined),
        title: Text(m.settings.smartItemInput),
        subtitle: Text(m.settings.smartItemInputBody),
        value: prefs.smartItemInput,
        onChanged: (value) =>
            context.read<PrefsService>().setSmartItemInput(value),
      ),
      if (ServerFeature.reuseExistingItems)
        DropdownSettingTile<String>(
          icon: Icons.autorenew,
          title: m.settings.reuseExistingItems,
          subtitle: m.settings.reuseExistingItemsBody,
          value: prefs.reuseExistingItems,
          options: _reuseExistingItemsOptions,
          labelOf: _reuseExistingItemsLabel,
          onChanged: (value) => _setReuseExistingItems(context, value),
        ),
      if (ServerFeature.prefSuggestArchivedItems)
        SwitchListTile(
          secondary: const Icon(Icons.archive_outlined),
          title: Text(m.settings.suggestArchivedItems),
          subtitle: Text(m.settings.suggestArchivedItemsBody),
          value: prefs.suggestArchivedItems,
          onChanged: (value) =>
              UserPrefsService.instance.setSuggestArchivedItems(value),
        ),
      if (ServerFeature.templates && prefs.lastHouseId != null)
        FillFromItemDefaultsTile(
          key: ValueKey(prefs.lastHouseId),
          houseId: prefs.lastHouseId!,
        ),
    ];

    final shopping = <Widget>[
      if (ServerFeature.shopping)
        SwitchListTile(
          secondary: const Icon(Icons.light_mode_outlined),
          title: Text(m.settings.keepScreenOnWhileShopping),
          subtitle: Text(m.settings.keepScreenOnWhileShoppingBody),
          value: prefs.keepScreenOnWhileShopping,
          onChanged: (value) =>
              context.read<PrefsService>().setKeepScreenOnWhileShopping(value),
        ),
    ];

    final notes = <Widget>[
      ..._navButtonTiles(
        context,
        prefs,
        tab: 'notes',
        actionLabel: m.settings.navButtonNames.addNote,
      ),
      SwitchListTile(
        secondary: const Icon(Icons.checklist),
        title: Text(m.settings.notesCheckedToBottom),
        subtitle: Text(m.settings.notesCheckedToBottomBody),
        value: prefs.notesCheckedToBottom,
        onChanged: (value) =>
            context.read<PrefsService>().setNotesCheckedToBottom(value),
      ),
    ];

    final barcode = <Widget>[
      if (ServerFeature.prefBarcodeFill) ...[
        SwitchListTile(
          secondary: const Icon(Icons.label_outline),
          title: Text(m.settings.barcodeFillName),
          subtitle: Text(m.settings.barcodeFillNameBody),
          value: prefs.barcodeFillName,
          onChanged: (value) =>
              UserPrefsService.instance.setBarcodeFill(name: value),
        ),
        SwitchListTile(
          secondary: const Icon(Icons.category_outlined),
          title: Text(m.settings.barcodeFillCategory),
          subtitle: Text(m.settings.barcodeFillCategoryBody),
          value: prefs.barcodeFillCategory,
          onChanged: (value) =>
              UserPrefsService.instance.setBarcodeFill(category: value),
        ),
        SwitchListTile(
          secondary: const Icon(Icons.image_outlined),
          title: Text(m.settings.barcodeFillImage),
          subtitle: Text(m.settings.barcodeFillImageBody),
          value: prefs.barcodeFillImage,
          onChanged: (value) =>
              UserPrefsService.instance.setBarcodeFill(image: value),
        ),
      ],
    ];

    return Scaffold(
      appBar: embedded
          ? null
          : AppBar(title: Text(m.settings.interfaceSection)),
      body: SettingsList(
        children: [
          ..._section(m.settings.interfaceNavigationSection, navigation),
          ..._section(m.settings.interfaceListsSection, lists),
          ..._section(m.settings.interfaceItemActionsSection, itemActions),
          ..._section(m.settings.interfaceAddingSection, adding),
          ..._section(m.settings.interfaceShoppingSection, shopping),
          ..._section(m.settings.interfaceNotesSection, notes),
          ..._section(
            m.settings.interfacePhotosSection,
            _navButtonTiles(
              context,
              prefs,
              tab: 'photos',
              actionLabel: m.settings.navButtonNames.addPhoto,
            ),
          ),
          ..._section(m.settings.interfaceBarcodeSection, barcode),
        ],
      ),
    );
  }
}
