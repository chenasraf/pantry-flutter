import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/list_recurrence.dart';
import 'package:pantry_core/models/member.dart';
import 'package:pantry_core/models/share.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/utils/checklist_icons.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';
import 'package:pantry/widgets/share_editor_dialog.dart';

import 'form_components.dart';
import 'list_settings_view.dart';
import 'switcher_widgets.dart';
import 'template_attachments_field.dart';

/// What the give-to picker returned: a member, or none to keep the owner.
class _GiveToChoice {
  final Member? member;
  const _GiveToChoice([this.member]);
}

class ListFormStage extends StatefulWidget {
  final ChecklistsController controller;

  /// The kind created, or [existing]'s kind.
  final ListKind kind;
  final ChecklistList? existing;
  final VoidCallback onBack;
  final VoidCallback onSaved;

  const ListFormStage({
    super.key,
    required this.controller,
    this.kind = ListKind.checklist,
    this.existing,
    required this.onBack,
    required this.onSaved,
  });

  @override
  State<ListFormStage> createState() => _ListFormStageState();
}

class _ListFormStageState extends State<ListFormStage> {
  late final TextEditingController _nameCtrl;
  late String _color;
  late String _icon;
  late ListRecurrenceMode _recurrenceMode;
  late RecurrenceState _recurrence;
  bool _saving = false;
  late bool _isPrivate;

  /// The member the list is given to on save, or null to keep its owner.
  Member? _giveTo;

  /// Whether the attachments section shows: once loaded when editing, right
  /// away when creating. Attaching happens on the server, so offline it stays
  /// hidden.
  bool _attachmentsReady = false;
  List<int> _templateIds = const [];
  List<int> _everyListTemplateIds = const [];
  TemplateLists _templateLists = const TemplateLists();

  /// What was attached when the form opened, to save only a change.
  List<int> _initialTemplateIds = const [];
  TemplateLists _initialTemplateLists = const TemplateLists();

  bool get _isEdit => widget.existing != null;

  // Per-list color only works on servers with the `checklist-color` feature;
  // older servers reject a sent color, so we hide the picker and let the
  // backend assign its default.
  bool get _supportsListColor => ServerFeature.checklistColor;

  // Servers without the per-list recurrence default only ever store the
  // "one-time" flag, which the add-item form owns; there is nothing to pick
  // here, so the whole section is hidden.
  bool get _supportsRecurrenceDefault =>
      ServerFeature.listDefaultRecurrence &&
      !_managesItemDefaults &&
      widget.kind.isChecklist;

  /// The recurrence default is one of the list's item defaults, edited on their
  /// own screen with the rest of them.
  bool get _managesItemDefaults => ServerFeature.listItemDefaults;

  bool get _recurringDefault => _recurrenceMode == ListRecurrenceMode.recurring;

  /// Anyone creating a list may make it private, even offline: the create is
  /// queued. Changing an existing list's privacy or owner happens on the
  /// server, so offline it stays hidden.
  bool get _showsPrivacy {
    final existing = widget.existing;
    if (existing == null) return ServerFeature.privateLists;
    return SyncManager.instance.isOnline &&
        widget.controller.canManagePrivacy(existing);
  }

  /// Sharing is saved on its own, right away, against who may share the list
  /// now. A pending change of privacy or owner would change that, so the row
  /// waits until it is saved.
  bool get _showsSharing {
    final existing = widget.existing;
    return existing != null &&
        SyncManager.instance.isOnline &&
        widget.controller.canManageShares(existing) &&
        _giveTo == null &&
        _isPrivate == existing.isPrivate;
  }

  /// Who owns the list once saved, or null for a house list. Decides which
  /// templates and lists it can be attached to.
  String? get _ownerUid {
    if (_giveTo case final member?) return member.userId;
    if (!_isPrivate) return null;
    final existing = widget.existing;
    return existing != null && existing.isPrivate
        ? existing.ownerUid
        : AuthService.instance.knownUserId;
  }

  /// Members the list can be given to: everyone but its current owner and the
  /// signed-in user, who keeps it with the switch instead.
  List<Member> get _giveToCandidates {
    final me = AuthService.instance.knownUserId;
    final owner = widget.existing?.ownerUid;
    return widget.controller.members.values
        .where((mm) => mm.userId != me && mm.userId != owner)
        .toList()
      ..sort(
        (a, b) =>
            a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()),
      );
  }

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _nameCtrl = TextEditingController(text: existing?.name ?? '');
    _icon = existing?.icon ?? 'cart';
    _isPrivate = existing?.isPrivate ?? false;
    final fromExisting = existing?.color;
    _color = (fromExisting != null && kListColorSwatches.contains(fromExisting))
        ? fromExisting
        : kListColorSwatches.first;
    _recurrenceMode =
        existing?.defaultRecurrenceMode ?? ListRecurrenceMode.remember;
    _recurrence = RecurrenceState.fromRrule(
      existing?.defaultRrule,
      repeatFromCompletion: existing?.defaultRepeatFromCompletion ?? false,
    );
    if (ServerFeature.templates && SyncManager.instance.isOnline) {
      if (existing == null) {
        _attachmentsReady = true;
      } else if (existing.id > 0) {
        _loadAttachments(existing);
      }
    }
  }

  Future<void> _loadAttachments(ChecklistList list) async {
    try {
      if (list.kind == ListKind.template) {
        final value = await widget.controller.loadTemplateLists(list.id);
        _templateLists = _initialTemplateLists = value;
      } else {
        final attached = await widget.controller.loadAttachedTemplates(list.id);
        _templateIds = _initialTemplateIds = attached.templateIds;
        _everyListTemplateIds = attached.everyListTemplateIds;
      }
      if (mounted) setState(() => _attachmentsReady = true);
    } catch (e) {
      // Left hidden; the rest of the form still saves.
      debugPrint('[ListFormStage] Failed to load attachments: $e');
    }
  }

  /// Saves the attachments onto [list] when they changed, once the list is on
  /// the server. Failing leaves the list itself saved.
  Future<void> _saveAttachments(ChecklistList list) async {
    if (!_attachmentsReady) return;
    final isTemplate = list.kind == ListKind.template;
    final changed = isTemplate
        ? _templateLists.everyList != _initialTemplateLists.everyList ||
              _templateLists.learnItems != _initialTemplateLists.learnItems ||
              _templateLists.updateItems != _initialTemplateLists.updateItems ||
              !_sameEntries(
                _templateLists.listIds,
                _initialTemplateLists.listIds,
              ) ||
              !_sameEntries(
                _templateLists.updateSkipFields,
                _initialTemplateLists.updateSkipFields,
              )
        : !_sameEntries(_templateIds, _initialTemplateIds);
    if (!changed) return;
    final controller = widget.controller;
    final templateLists = _templateLists;
    final templateIds = _templateIds;
    try {
      final id = await controller.serverListId(list.id);
      if (id == null) return;
      if (isTemplate) {
        await controller.setTemplateLists(id, templateLists);
      } else {
        await controller.setAttachedTemplates(id, templateIds);
      }
    } catch (e) {
      debugPrint('[ListFormStage] Failed to save attachments: $e');
      showAppToast(message: m.templates.attachFailed, kind: ToastKind.error);
    }
  }

  /// Gives [list] away or changes its privacy when either was changed. The
  /// rest of the form is already saved, so a failure only reports this part.
  /// Returns false when it failed and the form should stay open.
  Future<bool> _saveOwnership(ChecklistList list) async {
    if (!_showsPrivacy) return true;
    final giveTo = _giveTo;
    try {
      if (giveTo != null) {
        await widget.controller.giveList(list, giveTo.userId);
        showAppToast(message: m.checklists.privacy.given(giveTo.displayName));
      } else if (_isPrivate != list.isPrivate) {
        await widget.controller.setListPrivacy(list, _isPrivate);
      }
      return true;
    } catch (e) {
      debugPrint('[ListFormStage] Failed to change ownership: $e');
      showAppToast(
        message: giveTo != null
            ? m.checklists.privacy.giveFailed
            : m.checklists.privacy.changeFailed,
        kind: ToastKind.error,
      );
      return false;
    }
  }

  Future<void> _pickGiveTo() async {
    final candidates = _giveToCandidates;
    final picked = await showDialog<_GiveToChoice>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(m.checklists.privacy.giveTo),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(const _GiveToChoice()),
            child: Text(m.checklists.privacy.keepOwner),
          ),
          for (final mm in candidates)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(_GiveToChoice(mm)),
              child: Text(mm.displayName),
            ),
        ],
      ),
    );
    if (picked == null || !mounted) return;
    setState(() => _giveTo = picked.member);
  }

  static bool _sameEntries<T>(List<T> a, List<T> b) =>
      a.length == b.length && a.toSet().containsAll(b);

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  String _modeLabel(ListRecurrenceMode mode) => switch (mode) {
    ListRecurrenceMode.remember => m.checklists.listRecurrence.remember,
    ListRecurrenceMode.none => m.checklists.listRecurrence.none,
    ListRecurrenceMode.once => m.checklists.listRecurrence.once,
    ListRecurrenceMode.recurring => m.checklists.listRecurrence.recurring,
  };

  String _modeHint(ListRecurrenceMode mode) => switch (mode) {
    ListRecurrenceMode.remember => m.checklists.listRecurrence.rememberHint,
    ListRecurrenceMode.none => m.checklists.listRecurrence.noneHint,
    ListRecurrenceMode.once => m.checklists.listRecurrence.onceHint,
    ListRecurrenceMode.recurring => m.checklists.listRecurrence.recurringHint,
  };

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty || _saving) return;
    setState(() => _saving = true);
    try {
      final existing = widget.existing;
      final mode = _supportsRecurrenceDefault ? _recurrenceMode : null;
      final rrule = _recurringDefault ? _recurrence.toRrule() : null;
      final repeatFromCompletion =
          _recurringDefault && _recurrence.repeatFromCompletion;
      if (existing != null) {
        await widget.controller.updateList(
          existing,
          name: name,
          icon: _icon,
          color: _supportsListColor ? _color : existing.color,
          defaultRecurrenceMode: mode,
          defaultRrule: rrule,
          defaultRepeatFromCompletion: repeatFromCompletion,
        );
        await _saveAttachments(existing);
        if (!await _saveOwnership(existing)) return;
      } else {
        final fresh = await widget.controller.createList(
          kind: widget.kind,
          name: name,
          icon: _icon,
          color: _supportsListColor ? _color : null,
          defaultRecurrenceMode: mode,
          defaultRrule: rrule,
          defaultRepeatFromCompletion: repeatFromCompletion,
          isPrivate: _showsPrivacy && _isPrivate,
        );
        unawaited(_saveAttachments(fresh));
        if (!mounted) return;
        await widget.controller.selectList(fresh);
      }
      if (!mounted) return;
      widget.onSaved();
    } catch (_) {
      if (mounted) {
        showAppToast(
          message: _isEdit
              ? m.checklists.updateListFailed
              : m.checklists.createListFailed,
          kind: ToastKind.error,
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _privacyCard(ColorScheme cs, AppSurfaces surfaces) {
    final existing = widget.existing;
    // An admin taking a house list private becomes its owner.
    final takesOver = existing != null && !existing.isPrivate && _isPrivate;
    final enabled = _giveTo == null;
    return InkWell(
      borderRadius: BorderRadius.circular(SurfaceRadius.card),
      onTap: enabled ? () => setState(() => _isPrivate = !_isPrivate) : null,
      child: Ink(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 8, 10),
        decoration: surfaces.card(),
        child: Row(
          children: [
            Icon(
              Icons.lock_outline,
              color: enabled ? cs.primary : cs.onSurfaceVariant,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m.checklists.privacy.label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    takesOver
                        ? m.checklists.privacy.takeoverHint
                        : m.checklists.privacy.hint,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: takesOver ? cs.error : cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: _isPrivate,
              onChanged: enabled ? (v) => setState(() => _isPrivate = v) : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _giveToCard(ColorScheme cs, AppSurfaces surfaces) {
    final giveTo = _giveTo;
    final hint = widget.existing!.isPrivate
        ? m.checklists.privacy.giveToPrivateHint
        : m.checklists.privacy.giveToHouseHint;
    return InkWell(
      borderRadius: BorderRadius.circular(SurfaceRadius.card),
      onTap: _pickGiveTo,
      child: Ink(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 10, 12),
        decoration: surfaces.card(),
        child: Row(
          children: [
            Icon(Icons.person_outline, color: cs.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m.checklists.privacy.giveTo,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    giveTo?.displayName ??
                        m.checklists.privacy.giveToPlaceholder,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: giveTo == null ? null : FontWeight.w600,
                      color: giveTo == null ? cs.onSurfaceVariant : cs.primary,
                    ),
                  ),
                  if (giveTo != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      hint,
                      style: TextStyle(fontSize: 11.5, color: cs.error),
                    ),
                  ],
                ],
              ),
            ),
            if (giveTo != null)
              IconButton(
                icon: const Icon(Icons.close),
                tooltip: m.checklists.privacy.keepOwner,
                onPressed: () => setState(() => _giveTo = null),
              )
            else
              Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Widget _sharingCard(ColorScheme cs, AppSurfaces surfaces) {
    final list = widget.existing!;
    return InkWell(
      borderRadius: BorderRadius.circular(SurfaceRadius.card),
      onTap: () => showShareEditor(
        context,
        houseId: list.houseId,
        entity: ShareEntity.checklist,
        entityId: list.id,
        ownerUid: list.isPrivate ? list.ownerUid : null,
      ),
      child: Ink(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 10, 12),
        decoration: surfaces.card(),
        child: Row(
          children: [
            Icon(Icons.group_add_outlined, color: cs.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m.sharing.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    m.sharing.listHint,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final surfaces = AppSurfaces.of(context);
    final selectedColor = parseHexColor(_color) ?? cs.primary;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: widget.onBack,
                ),
                const SizedBox(width: 4),
                Text(
                  _isEdit
                      ? (ServerFeature.listKinds
                            ? widget.kind.strings.editTitle
                            : m.checklists.editListTitle)
                      : widget.kind.strings.newList,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: cs.onSurface,
                  ),
                ),
              ],
            ),
          ),
          // The stage lives in a bottom sheet sized to its content, so the
          // fields scroll among themselves rather than pushing the save button
          // off-screen — and give way further to the keyboard, which takes its
          // height out of the same sheet.
          Flexible(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.5,
              ),
              child: SingleChildScrollView(
                // Room above the name field for its floating label, which the
                // scroll view would otherwise clip.
                padding: const EdgeInsetsDirectional.only(top: 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _nameCtrl,
                      autofocus: true,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: m.checklists.listName,
                      ),
                    ),
                    if (_supportsListColor) ...[
                      const SizedBox(height: 16),
                      Text(
                        m.checklists.listColor.toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          for (final hex in kListColorSwatches)
                            SwitcherColorSwatch(
                              color: parseHexColor(hex)!,
                              selected: hex == _color,
                              onTap: () => setState(() => _color = hex),
                            ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 16),
                    Text(
                      m.checklists.listIcon.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (isWideWindow(context))
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final entry in checklistIconMap.entries)
                            IconChip(
                              icon: entry.value,
                              selected: entry.key == _icon,
                              color: selectedColor,
                              onTap: () => setState(() => _icon = entry.key),
                            ),
                        ],
                      )
                    else
                      SizedBox(
                        height: 48,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            for (final entry in checklistIconMap.entries) ...[
                              IconChip(
                                icon: entry.value,
                                selected: entry.key == _icon,
                                color: selectedColor,
                                onTap: () => setState(() => _icon = entry.key),
                              ),
                              const SizedBox(width: 8),
                            ],
                          ],
                        ),
                      ),
                    if (_supportsRecurrenceDefault) ...[
                      const SizedBox(height: 16),
                      Text(
                        m.checklists.listRecurrence.label.toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      for (final (index, mode)
                          in ListRecurrenceMode.values.indexed) ...[
                        if (index > 0) const SizedBox(height: 8),
                        LifecycleRow(
                          label: _modeLabel(mode),
                          body: _modeHint(mode),
                          selected: mode == _recurrenceMode,
                          onTap: () => setState(() => _recurrenceMode = mode),
                        ),
                      ],
                      if (_recurringDefault) ...[
                        const SizedBox(height: 10),
                        RecurrenceInline(
                          state: _recurrence,
                          onChanged: () => setState(() {}),
                        ),
                      ],
                    ],
                    if (_showsPrivacy) ...[
                      const SizedBox(height: 16),
                      _privacyCard(cs, surfaces),
                      if (_isEdit && _giveToCandidates.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        _giveToCard(cs, surfaces),
                      ],
                    ],
                    if (_showsSharing) ...[
                      const SizedBox(height: 10),
                      _sharingCard(cs, surfaces),
                    ],
                    if (_attachmentsReady) ...[
                      const SizedBox(height: 16),
                      if ((widget.existing?.kind ?? widget.kind) ==
                          ListKind.template)
                        TemplateListsField(
                          controller: widget.controller,
                          ownerUid: _ownerUid,
                          value: _templateLists,
                          onChanged: (v) => setState(() => _templateLists = v),
                        )
                      else
                        ListTemplatesField(
                          controller: widget.controller,
                          ownerUid: _ownerUid,
                          templateIds: _templateIds,
                          everyListTemplateIds: _everyListTemplateIds,
                          onChanged: (ids) =>
                              setState(() => _templateIds = ids),
                        ),
                    ],
                    if (widget.existing case final existing?
                        when ListSettingsView.hasSettings(
                          widget.controller,
                          existing,
                        )) ...[
                      const SizedBox(height: 16),
                      InkWell(
                        borderRadius: BorderRadius.circular(SurfaceRadius.card),
                        onTap: () => showListSettings(
                          context,
                          widget.controller,
                          existing,
                        ),
                        child: Ink(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            14,
                            12,
                            10,
                            12,
                          ),
                          decoration: surfaces.card(),
                          child: Row(
                            children: [
                              Icon(Icons.tune, color: cs.primary),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      m.checklists.listSettingsTitle,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      m.checklists.listSettingsBody,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: cs.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.chevron_right,
                                color: cs.onSurfaceVariant,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          GestureDetector(
            onTap: _saving ? null : _submit,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: surfaces.primaryButton(),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_saving)
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: surfaces.onAccent,
                      ),
                    )
                  else
                    Icon(
                      _isEdit ? Icons.check : Icons.add,
                      color: surfaces.onAccent,
                      size: 20,
                    ),
                  const SizedBox(width: 8),
                  Text(
                    _isEdit
                        ? m.checklists.saveListButton
                        : m.checklists.createListButton,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: surfaces.onAccent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
