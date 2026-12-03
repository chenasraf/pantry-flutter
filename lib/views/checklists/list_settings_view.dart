import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/utils/item_modal_route.dart';
import 'package:pantry/views/settings/fill_from_item_defaults_tile.dart';
import 'package:pantry/views/settings/settings_tiles.dart';

import 'checklists_controller.dart';
import 'inventory_settings_view.dart';
import 'item_defaults_view.dart';

/// Opens [list]'s settings: a page on a narrow window, a dialog on a wide one.
Future<void> showListSettings(
  BuildContext context,
  ChecklistsController controller,
  ChecklistList list,
) => Navigator.of(context).push<void>(
  itemModalRoute(context, ListSettingsView(controller: controller, list: list)),
);

/// Every setting of one list in one place: its own settings, and the values
/// new items on it start with, beside the personal choice of whether template
/// items fill from them.
class ListSettingsView extends StatelessWidget {
  final ChecklistsController controller;
  final ChecklistList list;

  const ListSettingsView({
    super.key,
    required this.controller,
    required this.list,
  });

  static bool _hasGeneral(
    ChecklistsController controller,
    ChecklistList list,
  ) =>
      list.kind == ListKind.inventory &&
      ServerFeature.inventoryStock &&
      list.canEditSettingsWith(controller.permissions.canEditLists);

  static bool _hasItemDefaults(ChecklistList list) =>
      list.activeItemDefaults != null;

  /// Whether [list] has any settings to show here.
  static bool hasSettings(
    ChecklistsController controller,
    ChecklistList list,
  ) => _hasGeneral(controller, list) || _hasItemDefaults(list);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Opened as a dialog, the screen closes rather than going back.
        leading: presentedAsDialog(context)
            ? IconButton(
                icon: const Icon(Icons.close),
                tooltip: m.common.cancel,
                onPressed: () => Navigator.of(context).maybePop(),
              )
            : null,
        title: Text(m.checklists.listSettingsTitle),
      ),
      body: SettingsList(
        children: [
          if (_hasGeneral(controller, list))
            SettingsGroup(
              title: m.settings.generalSection,
              children: [
                SettingsPageTile(
                  icon: Icons.settings_outlined,
                  title: m.stock.settings.title,
                  subtitle: m.stock.settings.summary,
                  onTap: () => showInventorySettings(context, controller, list),
                ),
              ],
            ),
          if (_hasItemDefaults(list))
            SettingsGroup(
              title: m.checklists.itemDefaults.title,
              children: [
                SettingsPageTile(
                  icon: Icons.tune,
                  title: m.checklists.itemDefaults.edit,
                  subtitle: m.checklists.itemDefaults.intro,
                  onTap: () => showItemDefaults(context, controller, list),
                ),
                if (ServerFeature.templates)
                  FillFromItemDefaultsTile(houseId: controller.houseId),
              ],
            ),
        ],
      ),
    );
  }
}
