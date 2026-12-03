import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/models/checklist.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';

import 'switcher_archive_stage.dart';
import 'switcher_dropdown_route.dart';
import 'switcher_duplicate_stage.dart';
import 'switcher_form_stage.dart';
import 'switcher_list_stage.dart';
import 'switcher_trash_stage.dart';

/// Show the checklist switcher. On a narrow window it slides up as a bottom
/// sheet; on a wide one, when [anchorContext] is provided, it opens as a
/// positioned dropdown panel directly under the anchor (typically the AppBar's
/// title row) so the interaction reads as a popup menu.
///
/// With [duplicating], the switcher opens straight into the duplicate form for
/// that list, and backing out of it closes the switcher.
Future<void> showChecklistSwitcher(
  BuildContext context, {
  required ChecklistsController controller,
  required Future<int> Function(int listId) itemCountForList,
  BuildContext? anchorContext,
  ChecklistList? duplicating,
}) {
  // A long list with its own search, so a narrow touch screen keeps the
  // bottom sheet, where the keyboard rises to meet the field.
  if ((isWideWindow(context) || usesPointer(context)) &&
      anchorContext != null) {
    final anchor = anchorContext.findRenderObject() as RenderBox?;
    if (anchor != null && anchor.attached) {
      return Navigator.of(context).push(
        SwitcherDropdownRoute(
          anchor: anchor,
          controller: controller,
          itemCountForList: itemCountForList,
          duplicating: duplicating,
        ),
      );
    }
  }
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => SheetHost(
      controller: controller,
      itemCountForList: itemCountForList,
      duplicating: duplicating,
    ),
  );
}

class SheetHost extends StatefulWidget {
  final ChecklistsController controller;
  final Future<int> Function(int listId) itemCountForList;

  /// When true, render as a dropdown panel: no grabber bar, all
  /// corners rounded, drop shadow instead of a top border. Bottom
  /// sheets keep the grabber + top-only rounding.
  final bool asDropdown;

  final ChecklistList? duplicating;

  const SheetHost({
    super.key,
    required this.controller,
    required this.itemCountForList,
    this.asDropdown = false,
    this.duplicating,
  });

  @override
  State<SheetHost> createState() => _SheetHostState();
}

enum _Stage { list, create, edit, duplicate, trash, archive }

class _SheetHostState extends State<SheetHost> {
  late _Stage _stage = widget.duplicating == null
      ? _Stage.list
      : _Stage.duplicate;
  ChecklistList? _editing;
  late ChecklistList? _duplicating = widget.duplicating;

  /// The kind whose lists the switcher shows. Browsing another kind leaves the
  /// open list alone until one of its lists is picked.
  late ListKind _kind = widget.controller.kind;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final surfaces = AppSurfaces.of(context);
    final dropdown = widget.asDropdown;
    final radius = dropdown
        ? BorderRadius.circular(SurfaceRadius.menu)
        : const BorderRadius.vertical(
            top: Radius.circular(SurfaceRadius.sheet),
          );
    final panel = Material(
      color: surfaces.base,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      elevation: dropdown ? 8 : 0,
      shadowColor: Colors.black.withValues(alpha: 0.25),
      child: Container(
        decoration: BoxDecoration(
          border: dropdown
              ? Border.all(color: cs.outlineVariant)
              : Border(top: BorderSide(color: cs.outlineVariant)),
          borderRadius: radius,
        ),
        padding: EdgeInsets.fromLTRB(
          16,
          dropdown ? 16 : 10,
          16,
          dropdown ? 16 : 22,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!dropdown)
              Container(
                width: 38,
                height: 5,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: surfaces.dragHandle(),
              ),
            Flexible(child: _stageView()),
          ],
        ),
      ),
    );
    return dropdown
        ? AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            child: panel,
          )
        : SafeArea(
            top: false,
            child: AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: panel,
            ),
          );
  }

  Widget _stageView() => switch (_stage) {
    _Stage.list => AnimatedBuilder(
      animation: widget.controller,
      builder: (_, _) => ListStage(
        controller: widget.controller,
        kind: _kind,
        // A view opening one kind (the Inventories tab) offers no other.
        onKindChanged: widget.controller.shownKinds.length > 1
            ? (kind) => setState(() => _kind = kind)
            : null,
        itemCountForList: widget.itemCountForList,
        onCreateNew: () => setState(() => _stage = _Stage.create),
        onEdit: (list) => setState(() {
          _editing = list;
          _stage = _Stage.edit;
        }),
        onDuplicate: (list) => setState(() {
          _duplicating = list;
          _stage = _Stage.duplicate;
        }),
        onOpenTrash: () => setState(() => _stage = _Stage.trash),
        onOpenArchive: () => setState(() => _stage = _Stage.archive),
      ),
    ),
    _Stage.create => ListFormStage(
      controller: widget.controller,
      kind: _kind,
      onBack: () => setState(() => _stage = _Stage.list),
      onSaved: () => Navigator.pop(context),
    ),
    _Stage.edit => ListFormStage(
      controller: widget.controller,
      kind: _editing!.kind,
      existing: _editing,
      onBack: () => setState(() => _stage = _Stage.list),
      onSaved: () => setState(() => _stage = _Stage.list),
    ),
    _Stage.duplicate => DuplicateListStage(
      controller: widget.controller,
      source: _duplicating!,
      onBack: widget.duplicating != null
          ? () => Navigator.pop(context)
          : () => setState(() => _stage = _Stage.list),
      onDuplicated: () => Navigator.pop(context),
    ),
    _Stage.trash => TrashStage(
      controller: widget.controller,
      kind: _kind,
      onBack: () => setState(() => _stage = _Stage.list),
    ),
    _Stage.archive => ArchiveStage(
      controller: widget.controller,
      kind: _kind,
      onBack: () => setState(() => _stage = _Stage.list),
    ),
  };
}
