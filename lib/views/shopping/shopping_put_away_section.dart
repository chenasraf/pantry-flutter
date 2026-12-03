import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/shopping_put_away.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/utils/checklist_icons.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/stock_rules.dart';
import 'package:pantry_core/utils/text_direction.dart';

/// The review's "Put away" section: where each item bought on the trip goes.
/// Every item starts where its tick restocked it; the user splits, moves or
/// drops storages, and the edited [draft] comes back through [onChanged].
///
/// Folded, it sums up how many items go to each storage; opened, it lists the
/// items grouped by storage, with those going nowhere gathered at the end.
class ShoppingPutAwaySection extends StatefulWidget {
  final int houseId;

  /// The items ticked on the trip, once each.
  final List<ListItem> items;
  final List<ChecklistList> inventories;
  final PutAwayDraft draft;
  final ValueChanged<PutAwayDraft> onChanged;

  const ShoppingPutAwaySection({
    super.key,
    required this.houseId,
    required this.items,
    required this.inventories,
    required this.draft,
    required this.onChanged,
  });

  @override
  State<ShoppingPutAwaySection> createState() => _ShoppingPutAwaySectionState();
}

/// One item's share in one storage.
class _Row {
  final ListItem item;
  final PutAwayStorage storage;
  final int index;

  const _Row(this.item, this.storage, this.index);

  String get key => '${item.id}:${storage.listId}';
}

class _Group {
  final int listId;
  final ChecklistList? inventory;
  final List<_Row> rows;

  const _Group(this.listId, this.inventory, this.rows);

  String get name => inventory?.name ?? m.shopping.unknownInventory;
}

enum _Op { move, split, remove }

class _ShoppingPutAwaySectionState extends State<ShoppingPutAwaySection> {
  late bool _open = PrefsService.instance.isPutAwayOpen(widget.houseId);

  /// The row whose amount field is focused, so it keeps its field while
  /// emptied instead of turning back into the Fill chip under the cursor.
  String? _editing;

  void _toggle() {
    setState(() => _open = !_open);
    PrefsService.instance.setPutAwayOpen(widget.houseId, _open);
  }

  List<PutAwayStorage> _storagesOf(ListItem item) =>
      widget.draft[item.id] ?? const [];

  void _setStorages(ListItem item, List<PutAwayStorage> storages) =>
      widget.onChanged({...widget.draft, item.id: storages});

  ChecklistList? _inventory(int listId) =>
      widget.inventories.where((l) => l.id == listId).firstOrNull;

  /// Items grouped by the storage they go to, in the inventories' order.
  List<_Group> get _groups {
    final byList = <int, List<_Row>>{};
    for (final item in widget.items) {
      final storages = _storagesOf(item);
      for (var i = 0; i < storages.length; i++) {
        (byList[storages[i].listId] ??= []).add(_Row(item, storages[i], i));
      }
    }
    final order = [for (final l in widget.inventories) l.id];
    int rank(int listId) {
      final i = order.indexOf(listId);
      return i == -1 ? order.length : i;
    }

    final ids = byList.keys.toList()..sort((a, b) => rank(a) - rank(b));
    return [for (final id in ids) _Group(id, _inventory(id), byList[id]!)];
  }

  List<ListItem> get _unplaced => [
    for (final item in widget.items)
      if (_storagesOf(item).isEmpty) item,
  ];

  List<ChecklistList> _free(ListItem item) {
    final used = {for (final s in _storagesOf(item)) s.listId};
    return [
      for (final l in widget.inventories)
        if (!used.contains(l.id)) l,
    ];
  }

  /// A new storage takes what is left to put away, or the whole purchase
  /// again.
  void _add(ListItem item, int listId) {
    final storages = _storagesOf(item);
    final left = amountLeft(item, storages);
    _setStorages(item, [
      ...storages,
      PutAwayStorage(
        listId: listId,
        amount: left > 0 ? left : amountLeft(item, const []),
      ),
    ]);
  }

  void _move(_Row row, int listId) => _setStorages(row.item, [
    for (final (i, s) in _storagesOf(row.item).indexed)
      i == row.index ? PutAwayStorage(listId: listId, amount: s.amount) : s,
  ]);

  void _remove(_Row row) => _setStorages(row.item, [
    for (final (i, s) in _storagesOf(row.item).indexed)
      if (i != row.index) s,
  ]);

  void _setAmount(_Row row, double? amount) => _setStorages(row.item, [
    for (final (i, s) in _storagesOf(row.item).indexed)
      i == row.index ? s.withAmount(amount) : s,
  ]);

  void _onOp(_Row row, (_Op, int) op) => switch (op) {
    (_Op.move, final listId) => _move(row, listId),
    (_Op.split, final listId) => _add(row.item, listId),
    (_Op.remove, _) => _remove(row),
  };

  @override
  Widget build(BuildContext context) {
    final groups = _groups;
    final unplaced = _unplaced;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(
          open: _open,
          groups: groups,
          unplacedCount: unplaced.length,
          onTap: _toggle,
        ),
        if (_open) ...[
          for (final group in groups) ...[
            const SizedBox(height: 12),
            _GroupHeading(group.name),
            for (final row in group.rows)
              _ItemRow(
                key: ValueKey(row.key),
                row: row,
                storageName: group.name,
                free: _free(row.item),
                editing: _editing == row.key,
                onEditing: (editing) => setState(() {
                  if (editing) {
                    _editing = row.key;
                  } else if (_editing == row.key) {
                    _editing = null;
                  }
                }),
                onAmount: (amount) => _setAmount(row, amount),
                onOp: (op) => _onOp(row, op),
              ),
          ],
          if (unplaced.isNotEmpty) ...[
            const SizedBox(height: 12),
            _GroupHeading(m.shopping.notPutAway),
            const SizedBox(height: 4),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final item in unplaced)
                  _PlaceChip(
                    item: item,
                    inventories: _free(item),
                    onPlace: (listId) => _add(item, listId),
                  ),
              ],
            ),
          ],
        ],
      ],
    );
  }
}

class _Header extends StatelessWidget {
  final bool open;
  final List<_Group> groups;
  final int unplacedCount;
  final VoidCallback onTap;

  const _Header({
    required this.open,
    required this.groups,
    required this.unplacedCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Semantics(
      expanded: open,
      child: InkWell(
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: BorderDirectional(
              bottom: BorderSide(color: theme.dividerColor),
            ),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
            child: Row(
              children: [
                // Folded, the chevron points along the reading direction.
                AnimatedRotation(
                  turns: open ? 0 : (rtl ? 0.25 : -0.25),
                  duration: const Duration(milliseconds: 150),
                  child: Icon(Icons.expand_more, size: 22, color: cs.onSurface),
                ),
                const SizedBox(width: 4),
                Icon(Icons.kitchen_outlined, color: cs.primary, size: 22),
                const SizedBox(width: 8),
                Text(
                  m.shopping.putAwayTitle,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      for (final group in groups)
                        _Pill(label: group.name, count: group.rows.length),
                      if (unplacedCount > 0)
                        _Pill(
                          label: m.shopping.putAwayNotPutAwayCount(
                            unplacedCount,
                          ),
                          warning: true,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final int? count;
  final bool warning;

  const _Pill({required this.label, this.count, this.warning = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final style = theme.textTheme.labelMedium?.copyWith(
      color: warning ? cs.onTertiaryContainer : cs.onSurfaceVariant,
    );
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 8,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: warning ? cs.tertiaryContainer : cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text.rich(
        TextSpan(
          text: label,
          children: [
            if (count != null)
              TextSpan(
                text: ' $count',
                style: TextStyle(
                  color: cs.onSurface,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
          ],
        ),
        style: style,
        textDirection: detectTextDirection(label),
      ),
    );
  }
}

class _GroupHeading extends StatelessWidget {
  final String text;

  const _GroupHeading(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text.toUpperCase(),
      textDirection: detectTextDirection(text),
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.labelSmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.6,
      ),
    );
  }
}

/// A menu entry that only labels the entries below it.
PopupMenuItem<T> _caption<T>(BuildContext context, String text) {
  final theme = Theme.of(context);
  return PopupMenuItem<T>(
    enabled: false,
    height: 32,
    child: Text(
      text,
      style: theme.textTheme.labelMedium?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    ),
  );
}

PopupMenuItem<T> _inventoryEntry<T>(
  BuildContext context,
  T value,
  ChecklistList inventory, {
  IconData? icon,
}) {
  final cs = Theme.of(context).colorScheme;
  return PopupMenuItem<T>(
    value: value,
    child: Row(
      children: [
        Icon(
          icon ?? checklistIcon(inventory.icon),
          size: 20,
          color: icon == null
              ? parseHexColor(inventory.color) ?? cs.primary
              : cs.onSurfaceVariant,
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            inventory.name,
            textDirection: detectTextDirection(inventory.name),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}

class _ItemRow extends StatelessWidget {
  final _Row row;
  final String storageName;

  /// The storages this item doesn't go to yet.
  final List<ChecklistList> free;
  final bool editing;
  final ValueChanged<bool> onEditing;
  final ValueChanged<double?> onAmount;
  final ValueChanged<(_Op, int)> onOp;

  const _ItemRow({
    super.key,
    required this.row,
    required this.storageName,
    required this.free,
    required this.editing,
    required this.onEditing,
    required this.onAmount,
    required this.onOp,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final item = row.item;
    final amountLabel = m.shopping.putAwayAmount(item.name, storageName);
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    item.name,
                    textDirection: detectTextDirection(item.name),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                if (item.quantity?.isNotEmpty ?? false) ...[
                  const SizedBox(width: 8),
                  Text(
                    item.quantity!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: cs.onSurfaceVariant,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 84,
            child: row.storage.amount != null || editing
                ? _AmountField(
                    amount: row.storage.amount,
                    label: amountLabel,
                    autofocus: editing,
                    onFocus: onEditing,
                    onAmount: onAmount,
                    onZero: () => onOp((_Op.remove, row.storage.listId)),
                  )
                : _FillChip(label: amountLabel, onTap: () => onEditing(true)),
          ),
          PopupMenuButton<(_Op, int)>(
            icon: const Icon(Icons.more_horiz),
            tooltip: m.shopping.putAwayItemActions(item.name),
            onSelected: onOp,
            itemBuilder: (context) => [
              if (free.isNotEmpty) ...[
                _caption(context, m.shopping.putAwayMoveTo),
                for (final l in free)
                  _inventoryEntry(
                    context,
                    (_Op.move, l.id),
                    l,
                    icon: Icons.arrow_forward,
                  ),
                _caption(context, m.shopping.putAwaySplitWith),
                for (final l in free)
                  _inventoryEntry(
                    context,
                    (_Op.split, l.id),
                    l,
                    icon: Icons.call_split,
                  ),
                const PopupMenuDivider(),
              ],
              PopupMenuItem(
                value: (_Op.remove, row.storage.listId),
                child: Row(
                  children: [
                    Icon(Icons.close, size: 20, color: cs.onSurfaceVariant),
                    const SizedBox(width: 10),
                    Flexible(child: Text(m.shopping.putAwayRemove)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Stands in for an empty amount, which fills the inventory item up to its
/// target.
class _FillChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _FillChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Tooltip(
      message: m.shopping.putAwayFillHint,
      child: Semantics(
        label: label,
        child: OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: cs.onSurfaceVariant,
            side: BorderSide(color: cs.outlineVariant),
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
            minimumSize: const Size.fromHeight(40),
            visualDensity: VisualDensity.standard,
            alignment: AlignmentDirectional.centerEnd,
          ),
          child: Text(m.shopping.putAwayFill, overflow: TextOverflow.ellipsis),
        ),
      ),
    );
  }
}

/// The amount put in one storage. An emptied field fills the inventory item
/// to its target; a 0 drops the storage once the field is left.
class _AmountField extends StatefulWidget {
  final double? amount;
  final String label;
  final bool autofocus;
  final ValueChanged<bool> onFocus;
  final ValueChanged<double?> onAmount;
  final VoidCallback onZero;

  const _AmountField({
    required this.amount,
    required this.label,
    required this.autofocus,
    required this.onFocus,
    required this.onAmount,
    required this.onZero,
  });

  @override
  State<_AmountField> createState() => _AmountFieldState();
}

class _AmountFieldState extends State<_AmountField> {
  late final TextEditingController _ctrl = TextEditingController(
    text: _format(widget.amount),
  );
  final _focus = FocusNode();

  static String _format(double? amount) =>
      amount == null ? '' : formatNumber(amount);

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(_AmountField old) {
    super.didUpdateWidget(old);
    // Follow an amount set from outside the field, never one it just typed.
    if (widget.amount != old.amount && widget.amount != _typed) {
      _ctrl.text = _format(widget.amount);
    }
  }

  @override
  void dispose() {
    _focus.removeListener(_onFocusChange);
    _focus.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  /// The typed amount, or null when the field is empty or holds no amount of
  /// 0 or more.
  double? get _typed {
    final value = double.tryParse(_ctrl.text.trim().replaceAll(',', '.'));
    return value == null || value < 0 ? null : value;
  }

  void _onFocusChange() {
    if (!_focus.hasFocus && _typed == 0) widget.onZero();
    widget.onFocus(_focus.hasFocus);
  }

  void _onChanged(String raw) {
    if (raw.trim().isEmpty) {
      widget.onAmount(null);
    } else if (_typed case final amount?) {
      widget.onAmount(amount);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.label,
      child: TextField(
        controller: _ctrl,
        focusNode: _focus,
        autofocus: widget.autofocus,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textAlign: TextAlign.end,
        decoration: InputDecoration(
          isDense: true,
          hintText: m.shopping.putAwayFill,
        ),
        onChanged: _onChanged,
        onTapOutside: (_) => _focus.unfocus(),
        onEditingComplete: _focus.unfocus,
      ),
    );
  }
}

/// An item that goes nowhere; tapping it offers the storages to put it in.
class _PlaceChip extends StatelessWidget {
  final ListItem item;
  final List<ChecklistList> inventories;
  final ValueChanged<int> onPlace;

  const _PlaceChip({
    required this.item,
    required this.inventories,
    required this.onPlace,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return PopupMenuButton<int>(
      tooltip: m.shopping.putAwayPlace(item.name),
      onSelected: onPlace,
      itemBuilder: (context) => [
        _caption(context, m.shopping.putAwayPutIn),
        for (final l in inventories) _inventoryEntry(context, l.id, l),
      ],
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 240),
        child: Chip(
          avatar: Icon(Icons.add, size: 18, color: cs.primary),
          label: Text(
            item.name,
            textDirection: detectTextDirection(item.name),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
