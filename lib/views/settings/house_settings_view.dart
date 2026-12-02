import 'package:flutter/material.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/views/categories/categories_view.dart';
import 'package:pantry/views/custom_fields/custom_fields_view.dart';
import 'package:pantry/views/labels/labels_view.dart';
import 'package:pantry/views/settings/settings_tiles.dart';
import 'package:pantry/views/shopping/shopping_reminders_view.dart';
import 'package:pantry/views/stores/stores_view.dart';

/// Settings → House: the house-wide setup, reachable without opening a list
/// or starting a trip. The catalog screens open on every list's entries.
class HouseSettingsView extends StatelessWidget {
  final House house;

  /// Drawn beside the settings sidebar rather than as a screen of its own.
  final bool embedded;

  const HouseSettingsView({
    super.key,
    required this.house,
    this.embedded = false,
  });

  /// Whether [house] leaves this page anything to show.
  static bool hasRows(House house) => _entries(house).isNotEmpty;

  static List<({IconData icon, String title, String subtitle, Widget page})>
  _entries(House house) {
    final permissions = house.effectivePermissions;
    final id = house.id;
    return [
      if (permissions.canEditLists)
        (
          icon: Icons.category_outlined,
          title: m.settings.houseCategories,
          subtitle: m.settings.houseCategoriesBody,
          page: CategoriesView(houseId: id),
        ),
      if (permissions.canEditLists && ServerFeature.labels)
        (
          icon: Icons.label_outline,
          title: m.settings.houseLabels,
          subtitle: m.settings.houseLabelsBody,
          page: LabelsView(houseId: id),
        ),
      if (permissions.canEditFields && ServerFeature.customFields)
        (
          icon: Icons.list_alt,
          title: m.settings.houseCustomFields,
          subtitle: m.settings.houseCustomFieldsBody,
          page: CustomFieldsView(houseId: id),
        ),
      if (permissions.canEditLists && ServerFeature.stores)
        (
          icon: Icons.storefront_outlined,
          title: m.settings.houseStores,
          subtitle: m.settings.houseStoresBody,
          page: StoresView(houseId: id),
        ),
      if (ServerFeature.shopping)
        (
          icon: Icons.notifications_active_outlined,
          title: m.settings.houseReminders,
          subtitle: m.settings.houseRemindersBody,
          page: ShoppingRemindersView(houseId: id),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return settingsScaffold(
      context,
      appBar: embedded ? null : AppBar(title: Text(m.settings.houseSection)),
      body: SettingsList(
        children: [
          SettingsGroup(
            body: m.settings.houseBody(house.name),
            children: [
              for (final entry in _entries(house))
                SettingsPageTile(
                  icon: entry.icon,
                  title: entry.title,
                  subtitle: entry.subtitle,
                  onTap: () => Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => entry.page)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
