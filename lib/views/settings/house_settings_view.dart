import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/services/house_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/house_time_zones.dart';
import 'package:pantry_core/utils/search_match.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/utils/item_modal_route.dart';
import 'package:pantry/views/categories/categories_view.dart';
import 'package:pantry/views/custom_fields/custom_fields_view.dart';
import 'package:pantry/views/labels/labels_view.dart';
import 'package:pantry/views/settings/settings_tiles.dart';
import 'package:pantry/views/shopping/shopping_reminders_view.dart';
import 'package:pantry/views/stores/stores_view.dart';
import 'package:pantry/widgets/search_field.dart';

/// Settings → House: the house's own details and times, then the house-wide
/// setup, reachable without opening a list or starting a trip. The catalog
/// screens open on every list's entries.
class HouseSettingsView extends StatefulWidget {
  final House house;

  /// Drawn beside the settings sidebar rather than as a screen of its own.
  final bool embedded;

  const HouseSettingsView({
    super.key,
    required this.house,
    this.embedded = false,
  });

  /// Whether [house] leaves this page anything to show. Its name always does.
  static bool hasRows(House house) => true;

  @override
  State<HouseSettingsView> createState() => _HouseSettingsViewState();
}

class _HouseSettingsViewState extends State<HouseSettingsView> {
  late House _house = widget.house;

  @override
  void initState() {
    super.initState();
    HouseService.instance.updated.addListener(_onHouseUpdated);
  }

  @override
  void didUpdateWidget(HouseSettingsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.house != oldWidget.house) _house = widget.house;
  }

  @override
  void dispose() {
    HouseService.instance.updated.removeListener(_onHouseUpdated);
    super.dispose();
  }

  void _onHouseUpdated() {
    final house = HouseService.instance.updated.value;
    if (house != null && house.id == _house.id && mounted) {
      setState(() => _house = house);
    }
  }

  /// The server lets a member change the house only when they hold an owner
  /// or admin membership and, where roles exist, an admin role as well.
  bool get _canEdit =>
      (_house.role == 'owner' || _house.role == 'admin') &&
      (!ServerFeature.roles || _house.isAdmin);

  Future<void> _save({
    String? name,
    String? description,
    int? trashRetentionDays,
    int? recurrenceTime,
    int? fieldReminderTime,
    String? timezone,
  }) async {
    try {
      await HouseService.instance.updateHouse(
        _house.id,
        name: name,
        description: description,
        trashRetentionDays: trashRetentionDays,
        recurrenceTime: recurrenceTime,
        fieldReminderTime: fieldReminderTime,
        timezone: timezone,
      );
    } catch (e) {
      debugPrint('[HouseSettingsView] Failed to save the house: $e');
      showAppToast(message: m.settings.houseSaveFailed, kind: ToastKind.error);
    }
  }

  List<({IconData icon, String title, String subtitle, Widget page})>
  _catalog() {
    final permissions = _house.effectivePermissions;
    final id = _house.id;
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
      if (ServerFeature.shopping && permissions.canViewLists)
        (
          icon: Icons.notifications_active_outlined,
          title: m.settings.houseReminders,
          subtitle: m.settings.houseRemindersBody,
          page: ShoppingRemindersView(houseId: id),
        ),
    ];
  }

  String _formatMinutes(BuildContext context, int minutes) =>
      MaterialLocalizations.of(context).formatTimeOfDay(
        TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
        alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
      );

  Future<void> _pickTime(int current, void Function(int) onPicked) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (picked == null) return;
    final minutes = picked.hour * 60 + picked.minute;
    if (minutes != current) onPicked(minutes);
  }

  Future<void> _editText({
    required String label,
    required String initial,
    required bool required,
    int maxLines = 1,
    required void Function(String) onSaved,
  }) async {
    final value = await showDialog<String>(
      context: context,
      builder: (_) => _TextDialog(
        label: label,
        initial: initial,
        required: required,
        maxLines: maxLines,
      ),
    );
    if (value != null && value != initial) onSaved(value);
  }

  Future<void> _editRetention(int current) async {
    final value = await showDialog<int>(
      context: context,
      builder: (_) => _RetentionDialog(initial: current),
    );
    if (value != null && value != current) _save(trashRetentionDays: value);
  }

  Future<void> _pickTimeZone(String current) async {
    final picked = await Navigator.of(context).push<String>(
      itemModalRoute(context, _TimeZonePickerView(current: current)),
    );
    if (picked != null && picked != current) _save(timezone: picked);
  }

  List<Widget> _details(BuildContext context) {
    final edit = _canEdit;
    final house = _house;
    final hasTimezone = ServerFeature.houseTimezone && house.timezone != null;
    final description = house.description ?? '';
    final times = <Widget>[
      if (hasTimezone)
        ValueSettingTile(
          icon: Icons.public,
          title: m.settings.houseTimezone,
          subtitle: m.settings.houseTimezoneBody,
          value: _timeZoneLabel(house.timezone!),
          onTap: edit ? () => _pickTimeZone(house.timezone!) : null,
        ),
      if (ServerFeature.houseRecurrenceTime)
        if (house.recurrenceTime case final time?)
          ValueSettingTile(
            icon: Icons.event_repeat,
            title: m.settings.houseRecurrenceTime,
            subtitle: hasTimezone
                ? m.settings.houseRecurrenceTimeBody
                : m.settings.houseRecurrenceTimeBodyServer,
            value: _formatMinutes(context, time),
            onTap: edit
                ? () => _pickTime(time, (v) => _save(recurrenceTime: v))
                : null,
          ),
      if (ServerFeature.houseFieldReminderTime)
        if (house.fieldReminderTime case final time?)
          ValueSettingTile(
            icon: Icons.alarm,
            title: m.settings.houseFieldReminderTime,
            subtitle: hasTimezone
                ? m.settings.houseFieldReminderTimeBody
                : m.settings.houseFieldReminderTimeBodyServer,
            value: _formatMinutes(context, time),
            onTap: edit
                ? () => _pickTime(time, (v) => _save(fieldReminderTime: v))
                : null,
          ),
    ];
    final retention = house.trashRetentionDays;
    return [
      SettingsGroup(
        title: m.settings.houseGeneral,
        body: edit ? null : m.settings.houseAdminOnly,
        children: [
          ValueSettingTile(
            icon: Icons.home_outlined,
            title: m.home.houseName,
            value: house.name,
            onTap: edit
                ? () => _editText(
                    label: m.home.houseName,
                    initial: house.name,
                    required: true,
                    onSaved: (v) => _save(name: v),
                  )
                : null,
          ),
          ValueSettingTile(
            icon: Icons.notes,
            title: m.settings.houseDescriptionTitle,
            value: description.isEmpty
                ? m.settings.houseNoDescription
                : description,
            onTap: edit
                ? () => _editText(
                    label: m.home.houseDescription,
                    initial: description,
                    required: false,
                    maxLines: 3,
                    onSaved: (v) => _save(description: v),
                  )
                : null,
          ),
        ],
      ),
      SettingsGroup(title: m.settings.houseTimes, children: times),
      if (ServerFeature.houseTrashRetention && retention != null)
        SettingsGroup(
          title: m.settings.houseTrash,
          children: [
            ValueSettingTile(
              icon: Icons.delete_outline,
              title: m.settings.houseTrashRetention,
              subtitle: m.settings.houseTrashRetentionBody,
              value: retention == 0
                  ? m.settings.houseTrashRetentionForever
                  : m.settings.houseTrashRetentionDays(retention),
              onTap: edit ? () => _editRetention(retention) : null,
            ),
          ],
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final catalog = _catalog();
    return settingsScaffold(
      context,
      appBar: widget.embedded
          ? null
          : AppBar(title: Text(m.settings.houseSection)),
      body: SettingsList(
        children: [
          ..._details(context),
          if (catalog.isNotEmpty)
            SettingsGroup(
              body: m.settings.houseBody(_house.name),
              children: [
                for (final entry in catalog)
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

/// "America/New_York" as "America/New York".
String _timeZoneLabel(String name) => name.replaceAll('_', ' ');

class _TextDialog extends StatefulWidget {
  final String label;
  final String initial;
  final bool required;
  final int maxLines;

  const _TextDialog({
    required this.label,
    required this.initial,
    required this.required,
    required this.maxLines,
  });

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (widget.required && text.isEmpty) return;
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.label),
      content: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _controller,
        builder: (context, value, _) => TextField(
          controller: _controller,
          autofocus: true,
          textDirection: detectTextDirection(value.text),
          textCapitalization: TextCapitalization.sentences,
          maxLines: widget.maxLines,
          minLines: 1,
          textInputAction: widget.maxLines == 1
              ? TextInputAction.done
              : TextInputAction.newline,
          onSubmitted: widget.maxLines == 1 ? (_) => _submit() : null,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(m.common.cancel),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _controller,
          builder: (context, value, _) => FilledButton(
            onPressed: widget.required && value.text.trim().isEmpty
                ? null
                : _submit,
            child: Text(m.common.save),
          ),
        ),
      ],
    );
  }
}

class _RetentionDialog extends StatefulWidget {
  final int initial;

  const _RetentionDialog({required this.initial});

  @override
  State<_RetentionDialog> createState() => _RetentionDialogState();
}

class _RetentionDialogState extends State<_RetentionDialog> {
  late final _controller = TextEditingController(text: '${widget.initial}');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int? get _days {
    final days = int.tryParse(_controller.text.trim());
    return days != null && days >= 0 && days <= 3650 ? days : null;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _controller,
      builder: (context, value, _) {
        final days = _days;
        return AlertDialog(
          title: Text(m.settings.houseTrashRetention),
          content: TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: m.settings.houseTrashRetentionLabel,
              helperText: m.settings.houseTrashRetentionHint,
              errorText: value.text.isEmpty || days != null
                  ? null
                  : m.settings.houseTrashRetentionInvalid,
            ),
            onSubmitted: (_) {
              if (days != null) Navigator.of(context).pop(days);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(m.common.cancel),
            ),
            FilledButton(
              onPressed: days == null
                  ? null
                  : () => Navigator.of(context).pop(days),
              child: Text(m.common.save),
            ),
          ],
        );
      },
    );
  }
}

/// Every timezone the server accepts, filtered as you type, resolving to the
/// one picked.
class _TimeZonePickerView extends StatefulWidget {
  final String current;

  const _TimeZonePickerView({required this.current});

  @override
  State<_TimeZonePickerView> createState() => _TimeZonePickerViewState();
}

class _TimeZonePickerViewState extends State<_TimeZonePickerView> {
  SearchQuery _query = SearchQuery('');
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _revealCurrent());
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Opens on the house's zone rather than at the top of the list. Every row
  /// is the prototype's height, so the full extent gives each row's offset.
  void _revealCurrent() {
    final index = kHouseTimeZones.indexOf(widget.current);
    if (index < 0 || !_scroll.hasClients) return;
    final position = _scroll.position;
    final extent =
        (position.maxScrollExtent + position.viewportDimension) /
        kHouseTimeZones.length;
    _scroll.jumpTo(
      (index * extent - (position.viewportDimension - extent) / 2).clamp(
        0,
        position.maxScrollExtent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final zones = [
      for (final zone in kHouseTimeZones)
        if (_query.matches([_timeZoneLabel(zone)])) zone,
    ];
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        leading: presentedAsDialog(context)
            ? IconButton(
                icon: const Icon(Icons.close),
                tooltip: m.common.cancel,
                onPressed: () => Navigator.of(context).maybePop(),
              )
            : null,
        title: Text(m.settings.houseTimezone),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SearchField(
              autofocus: true,
              hintText: m.settings.houseTimezoneSearch,
              onChanged: (q) => setState(() => _query = q),
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              prototypeItem: const ListTile(title: Text('UTC')),
              itemCount: zones.length,
              itemBuilder: (context, i) {
                final zone = zones[i];
                final selected = zone == widget.current;
                return ListTile(
                  title: Text(_timeZoneLabel(zone)),
                  trailing: selected
                      ? Icon(Icons.check, color: cs.primary)
                      : null,
                  selected: selected,
                  onTap: () => Navigator.of(context).pop(zone),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
