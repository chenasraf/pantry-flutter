import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/custom_field.dart';
import 'package:pantry/views/custom_fields/custom_field_drafts.dart';
import 'package:pantry/views/custom_fields/custom_field_editor.dart';
import 'package:pantry/widgets/catalog_form.dart';

/// What the custom field form closes with: the edited field to save, or a
/// request to delete it.
sealed class CustomFieldFormResult {
  const CustomFieldFormResult();
}

class CustomFieldSaved extends CustomFieldFormResult {
  final FieldDraft draft;

  const CustomFieldSaved(this.draft);
}

class CustomFieldDeleted extends CustomFieldFormResult {
  const CustomFieldDeleted();
}

/// Creates or edits a custom field, in the form every catalog entry uses.
class CustomFieldFormView extends StatefulWidget {
  final int houseId;
  final List<ChecklistList> lists;

  /// The field being edited, or `null` when creating one.
  final FieldDefinition? initial;

  const CustomFieldFormView({
    super.key,
    required this.houseId,
    required this.lists,
    this.initial,
  });

  @override
  State<CustomFieldFormView> createState() => _CustomFieldFormViewState();
}

class _CustomFieldFormViewState extends State<CustomFieldFormView> {
  final _editor = GlobalKey<CustomFieldEditorState>();
  var _canSave = false;

  @override
  Widget build(BuildContext context) {
    final editing = widget.initial != null;
    return CatalogFormPage(
      title: editing ? m.customFields.editTitle : m.customFields.addTitle,
      onSave: _canSave ? () => _editor.currentState?.submit() : null,
      onDelete: editing
          ? () => Navigator.of(context).pop(const CustomFieldDeleted())
          : null,
      children: [
        CustomFieldEditor(
          key: _editor,
          houseId: widget.houseId,
          lists: widget.lists,
          initial: widget.initial,
          onCanSaveChanged: (canSave) {
            if (canSave != _canSave) setState(() => _canSave = canSave);
          },
          onSubmit: (draft) =>
              Navigator.of(context).pop(CustomFieldSaved(draft)),
        ),
      ],
    );
  }
}
