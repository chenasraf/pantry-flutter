import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/list_template.dart';

extension TemplateUpdateFieldStrings on TemplateUpdateField {
  String get label {
    final f = m.templates.updateFields;
    return switch (this) {
      TemplateUpdateField.quantity => f.quantity,
      TemplateUpdateField.category => f.category,
      TemplateUpdateField.description => f.description,
      TemplateUpdateField.stores => f.stores,
      TemplateUpdateField.prices => f.prices,
      TemplateUpdateField.labels => f.labels,
      TemplateUpdateField.barcode => f.barcode,
      TemplateUpdateField.image => f.image,
      TemplateUpdateField.customFields => f.customFields,
      TemplateUpdateField.recurrence => f.recurrence,
      TemplateUpdateField.stock => f.stock,
    };
  }
}
