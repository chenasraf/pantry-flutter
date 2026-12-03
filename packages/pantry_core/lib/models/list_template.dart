import 'package:pantry_core/models/checklist.dart';

/// The key two item names share when they name the same item: case and
/// spacing are ignored, matching the server's own comparison.
String itemNameKey(String name) =>
    name.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();

/// A template item offered in an add box, once per name.
class TemplateSuggestion {
  final ListItem item;

  /// Every attached template the name is in.
  final List<({int id, String name})> templates;

  const TemplateSuggestion({required this.item, required this.templates});

  List<String> get templateNames => [for (final t in templates) t.name];

  factory TemplateSuggestion.fromJson(Map<String, dynamic> json) =>
      TemplateSuggestion(
        item: ListItem.fromJson(Map<String, dynamic>.from(json['item'] as Map)),
        templates: [
          for (final t in (json['templates'] as List?) ?? const [])
            (id: (t as Map)['id'] as int, name: t['name'] as String),
        ],
      );
}

/// A drawn template item: the copy, or the same-name item already on the list
/// that it brought back.
class DrawResult {
  final ListItem item;
  final bool reused;

  const DrawResult({required this.item, required this.reused});

  factory DrawResult.fromJson(Map<String, dynamic> json) => DrawResult(
    item: ListItem.fromJson(Map<String, dynamic>.from(json['item'] as Map)),
    reused: json['reused'] as bool? ?? false,
  );
}

/// The templates a checklist or inventory draws suggestions from.
class AttachedTemplates {
  /// Templates attached to this list by name.
  final List<int> templateIds;

  /// Templates attached to every list, this one included.
  final List<int> everyListTemplateIds;

  const AttachedTemplates({
    this.templateIds = const [],
    this.everyListTemplateIds = const [],
  });

  Set<int> get all => {...templateIds, ...everyListTemplateIds};

  factory AttachedTemplates.fromJson(Map<String, dynamic> json) =>
      AttachedTemplates(
        templateIds: _ids(json['templateIds']),
        everyListTemplateIds: _ids(json['everyListTemplateIds']),
      );
}

/// How a template learns from the lists it is attached to.
enum TemplateLearnMode {
  off,

  /// New items on the attached lists are copied into the template.
  add,

  /// As [add], and edits to an item on an attached list also change the
  /// template's item of the same name.
  update,
}

/// The item details a template in [TemplateLearnMode.update] can take from
/// its lists, keyed as the server names them.
enum TemplateUpdateField {
  quantity,
  category,
  description,
  stores,
  prices,
  labels,
  barcode,
  image,
  customFields,
  recurrence,
  stock;

  String get wire => name;

  static TemplateUpdateField? parse(Object? raw) {
    for (final field in values) {
      if (field.wire == raw) return field;
    }
    return null;
  }
}

/// A template whose item of the same name a list item can update, with the
/// details where the two differ.
class TemplateItemUpdate {
  final ({int id, String name}) template;

  /// The template's item, as it is before the update.
  final ListItem item;

  /// The details that differ, in the order the server gives them. Keys this
  /// app doesn't know are left out.
  final List<TemplateUpdateField> fields;

  const TemplateItemUpdate({
    required this.template,
    required this.item,
    required this.fields,
  });

  factory TemplateItemUpdate.fromJson(Map<String, dynamic> json) {
    final template = Map<String, dynamic>.from(json['template'] as Map);
    return TemplateItemUpdate(
      template: (id: template['id'] as int, name: template['name'] as String),
      item: ListItem.fromJson(Map<String, dynamic>.from(json['item'] as Map)),
      fields: [
        for (final key in (json['fields'] as List?) ?? const [])
          ?TemplateUpdateField.parse(key),
      ],
    );
  }
}

/// The lists a template feeds suggestions to.
class TemplateLists {
  /// Attached to every checklist and inventory in the house, including ones
  /// made later.
  final bool everyList;
  final List<int> listIds;

  /// New items created on the attached lists are copied into the template.
  final bool learnItems;

  /// Edits to items on the attached lists also update the template's item of
  /// the same name. Implies [learnItems].
  final bool updateItems;

  /// The details [updateItems] leaves alone. The server stores the fields left
  /// out, so a detail it adds later starts on. Keys it may add are kept as
  /// they came, so saving never drops them.
  final List<String> updateSkipFields;

  const TemplateLists({
    this.everyList = false,
    this.listIds = const [],
    this.learnItems = false,
    this.updateItems = false,
    this.updateSkipFields = const [],
  });

  bool get isEmpty => !everyList && listIds.isEmpty;

  TemplateLearnMode get learnMode => updateItems
      ? TemplateLearnMode.update
      : learnItems
      ? TemplateLearnMode.add
      : TemplateLearnMode.off;

  TemplateLists withLearnMode(TemplateLearnMode mode) => copyWith(
    learnItems: mode != TemplateLearnMode.off,
    updateItems: mode == TemplateLearnMode.update,
  );

  bool updates(TemplateUpdateField field) =>
      !updateSkipFields.contains(field.wire);

  TemplateLists withUpdated(TemplateUpdateField field, bool on) => copyWith(
    updateSkipFields: [
      for (final key in updateSkipFields)
        if (key != field.wire) key,
      if (!on) field.wire,
    ],
  );

  TemplateLists copyWith({
    bool? everyList,
    List<int>? listIds,
    bool? learnItems,
    bool? updateItems,
    List<String>? updateSkipFields,
  }) => TemplateLists(
    everyList: everyList ?? this.everyList,
    listIds: listIds ?? this.listIds,
    learnItems: learnItems ?? this.learnItems,
    updateItems: updateItems ?? this.updateItems,
    updateSkipFields: updateSkipFields ?? this.updateSkipFields,
  );

  factory TemplateLists.fromJson(Map<String, dynamic> json) => TemplateLists(
    everyList: json['everyList'] as bool? ?? false,
    listIds: _ids(json['listIds']),
    learnItems: json['learnItems'] as bool? ?? false,
    updateItems: json['updateItems'] as bool? ?? false,
    updateSkipFields: [
      for (final key in (json['updateSkipFields'] as List?) ?? const [])
        key as String,
    ],
  );

  Map<String, dynamic> toJson() => {
    'everyList': everyList,
    'listIds': listIds,
    'learnItems': learnItems,
    'updateItems': updateItems,
    'updateSkipFields': updateSkipFields,
  };
}

List<int> _ids(Object? raw) => [
  for (final id in (raw as List?) ?? const []) id as int,
];

/// Whether template items drawn by this member fill their empty details from
/// the list's item defaults: as each list says, or always or never.
enum FillFromItemDefaults {
  list,
  always,
  never;

  String get wire => name;

  static FillFromItemDefaults parse(Object? raw) => values.firstWhere(
    (v) => v.wire == raw,
    orElse: () => FillFromItemDefaults.list,
  );
}
