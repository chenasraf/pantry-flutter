import 'package:material_ui/material_ui.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/label.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/label_icons.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry_core/sync/sync_ids.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/sync/sync_op.dart';

import 'package:pantry/widgets/catalog_form.dart';

const labelColors = [
  '#ef4444',
  '#f97316',
  '#f59e0b',
  '#eab308',
  '#84cc16',
  '#22c55e',
  '#10b981',
  '#14b8a6',
  '#06b6d4',
  '#0ea5e9',
  '#3b82f6',
  '#6366f1',
  '#8b5cf6',
  '#a855f7',
  '#d946ef',
  '#ec4899',
  '#f43f5e',
  '#78716c',
];

class LabelFormView extends StatefulWidget {
  final int houseId;

  /// If non-null, we're editing this label instead of creating a new one.
  final Label? existing;

  /// Scope to preselect when *creating* — the list currently in context.
  /// `null` defaults to global. Ignored when editing, where the scope is seeded
  /// from [existing].
  final int? defaultListId;

  const LabelFormView({
    super.key,
    required this.houseId,
    this.existing,
    this.defaultListId,
  });

  @override
  State<LabelFormView> createState() => _LabelFormViewState();
}

class _LabelFormViewState extends State<LabelFormView> {
  late final TextEditingController _nameController;
  late String _selectedIcon;
  late String _selectedColor;

  /// Selected scope: `null` = global (all lists), otherwise a list id.
  int? _selectedListId;
  bool _saving = false;

  /// Lists offered in the scope selector. Only populated when the
  /// `label-lists` feature is available.
  List<ChecklistList> _lists = [];

  bool get _isEditing => widget.existing != null;
  bool get _scopingEnabled => ServerFeature.labelLists;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameController = TextEditingController(text: e?.name ?? '');
    _selectedIcon = e?.icon ?? 'tag';
    _selectedColor = e?.color ?? labelColors.first;
    _selectedListId = e != null ? e.listId : widget.defaultListId;
    if (_scopingEnabled) _loadLists();
  }

  Future<void> _loadLists() async {
    final service = ChecklistService.instance;
    final cached = service.getCachedListsOfEveryKind(widget.houseId);
    if (cached != null && mounted) {
      setState(() => _lists = ChecklistService.sortLists(cached, 'custom'));
    }
    try {
      final lists = await service.getListsOfEveryKind(widget.houseId);
      if (mounted) {
        setState(() => _lists = ChecklistService.sortLists(lists, 'custom'));
      }
    } catch (_) {
      // Offline or transient — keep whatever cache gave us (possibly none).
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    setState(() => _saving = true);
    final sync = SyncManager.instance;
    final now = DateTime.now().millisecondsSinceEpoch;
    // With the flag off, never send `listId` — every label stays global.
    final listId = _scopingEnabled ? _selectedListId : null;

    final Label result;
    if (_isEditing) {
      final existing = widget.existing!;
      result = existing.copyWith(
        name: name,
        icon: _selectedIcon,
        color: _selectedColor,
        listId: _scopingEnabled ? _selectedListId : existing.listId,
        updatedAt: now,
      );
      sync.enqueue(
        SyncOp(
          uuid: SyncIds.newOpUuid(),
          entity: SyncEntity.label,
          op: SyncOpKind.update,
          houseId: widget.houseId,
          entityId: existing.id < 0 ? null : existing.id,
          tempEntityId: existing.id < 0 ? existing.id : null,
          body: {
            'name': name,
            'icon': _selectedIcon,
            'color': _selectedColor,
            // Present with a value (int or explicit null → global) re-scopes;
            // omitted entirely on servers without the feature so the scope is
            // never touched.
            if (_scopingEnabled) 'listId': _selectedListId,
          },
          createdAt: now,
        ),
      );
    } else {
      final tempId = sync.newTempId();
      result = Label(
        id: tempId,
        houseId: widget.houseId,
        listId: listId,
        name: name,
        icon: _selectedIcon,
        color: _selectedColor,
        sortOrder: 1 << 20,
        createdAt: now,
        updatedAt: now,
      );
      sync.enqueue(
        SyncOp(
          uuid: SyncIds.newOpUuid(),
          entity: SyncEntity.label,
          op: SyncOpKind.create,
          houseId: widget.houseId,
          tempEntityId: tempId,
          body: {
            'name': name,
            'icon': _selectedIcon,
            'color': _selectedColor,
            'listId': ?listId,
          },
          createdAt: now,
        ),
      );
    }
    if (mounted) Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final title = _isEditing ? m.labels.editTitle : m.labels.addTitle;
    final name = _nameController.text.trim();
    return CatalogFormPage(
      title: title,
      saving: _saving,
      onSave: name.isEmpty ? null : _save,
      children: [
        CatalogFormPreview(
          name: name.isEmpty ? title : name,
          icon: labelIcon(_selectedIcon),
          color: catalogColor(_selectedColor),
        ),
        TextField(
          controller: _nameController,
          autofocus: !_isEditing,
          textCapitalization: TextCapitalization.sentences,
          textDirection: detectTextDirection(_nameController.text),
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(labelText: m.labels.name),
        ),
        if (_scopingEnabled)
          CatalogScopeField(
            label: m.labels.list,
            globalLabel: m.labels.globalList,
            lists: _lists,
            value: _selectedListId,
            onChanged: (v) => setState(() => _selectedListId = v),
          ),
        CatalogFormSection(m.labels.icon),
        CatalogIconPicker(
          icons: labelIconMap,
          selected: _selectedIcon,
          onSelected: (icon) => setState(() => _selectedIcon = icon),
        ),
        CatalogFormSection(m.labels.color),
        CatalogColorPicker(
          colors: labelColors,
          selected: _selectedColor,
          onSelected: (color) => setState(() => _selectedColor = color),
        ),
      ],
    );
  }
}
