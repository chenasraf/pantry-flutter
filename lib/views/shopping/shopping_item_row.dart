import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/item_chip.dart';
import 'package:pantry_core/models/item_lifecycle.dart';
import 'package:pantry_core/models/label.dart' as models;
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/label_icons.dart';
import 'package:pantry_core/utils/layout_breakpoints.dart';
import 'package:pantry_core/utils/price.dart';
import 'package:pantry_core/utils/quantity.dart';
import 'package:pantry_core/utils/rrule.dart';
import 'package:pantry_core/utils/store_icons.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry_core/widgets/entity_chip.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/views/checklists/restock_markers.dart';
import 'package:pantry/views/checklists/swipe_reveal_row.dart';
import 'package:pantry/views/onboarding/app_tour.dart';
import 'package:pantry/views/shopping/shopping_session_controller.dart';
import 'package:pantry/widgets/amount_stepper.dart';
import 'package:pantry/widgets/item_description.dart';
import 'package:pantry/widgets/item_thumb.dart';

/// A single to-buy row.
///
/// Built from the same pieces as a checklist row — the item's picture, its
/// description line and its chips — so an item is recognised in the aisle by
/// what it looks like on the list. What differs is what a tap means: here the
/// whole row checks the item off, whatever `defaultItemTapAction` says
/// elsewhere, because that is the one thing a shopper does over and over with a
/// phone in one hand. Reaching the item itself is the trailing button's job,
/// and nothing in the middle of the row takes a tap except the picture, which
/// opens full-screen for a shopper checking they have the right tin. Beside the
/// trailing button, a counted item has a stepper for buying more or less of it
/// than the list asked for.
///
/// Swiping the row toward the start removes the item from this trip only (see
/// [onSkip]); swiping it the other way can check it off, by the shopping swipe
/// setting.
class ShoppingItemRow extends StatelessWidget {
  final ListItem item;
  final ShoppingSessionController controller;
  final VoidCallback onCheck;
  final VoidCallback onSkip;
  final VoidCallback onView;

  const ShoppingItemRow({
    super.key,
    required this.item,
    required this.controller,
    required this.onCheck,
    required this.onSkip,
    required this.onView,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) =>
          _build(context, narrow: isNarrowListPane(constraints.maxWidth)),
    );
  }

  Widget _build(BuildContext context, {required bool narrow}) {
    final theme = Theme.of(context);
    final prefs = context.watch<PrefsService>();
    // The store leg being walked, so a row shows this store's price rather than
    // always the store-less default.
    final storeContext = controller.session.activeStoreId;
    final stepsAmount = controller.canStepAmount(item);
    final description = itemDescription(item, prefs);
    final descriptionLine =
        description?.placement == ItemDescriptionPlacement.line
        ? description!.text
        : null;
    final chips = _chips(
      context,
      prefs,
      storeContext,
      hideNote: descriptionLine != null,
      noteLabel: description?.placement == ItemDescriptionPlacement.chip
          ? description!.text
          : null,
      // The wide stepper shows the amount between its buttons.
      hideQuantity: stepsAmount && !narrow,
    );

    final cs = theme.colorScheme;
    Color tinted(Color tint, double alpha) =>
        Color.alphaBlend(tint.withValues(alpha: alpha), cs.surface);
    final checksBySwipe = prefs.swipeAction('shopping_right') == 'done';
    final row = SwipeRevealRow(
      key: ValueKey('skip-${item.id}'),
      hoverWithPointer: false,
      startActions: [
        if (checksBySwipe)
          SwipeAction(
            icon: Icons.check,
            label: m.checklists.swipeCheck,
            tint: AppSurfaces.of(context).success,
            background: tinted(AppSurfaces.of(context).success, 0.16),
            onPressed: onCheck,
            carriesRow: true,
          ),
      ],
      endActions: [
        SwipeAction(
          icon: Icons.remove_shopping_cart_outlined,
          label: m.common.remove,
          tint: cs.onSurfaceVariant,
          background: cs.surfaceContainerHighest,
          onPressed: onSkip,
          carriesRow: true,
        ),
      ],
      child: InkWell(
        onTap: onCheck,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 4, 12),
          child: Row(
            children: [
              Icon(
                Icons.circle_outlined,
                size: 22,
                color: theme.colorScheme.outline,
              ),
              const SizedBox(width: 14),
              if (item.imageFileId != null) ...[
                ItemThumb(
                  houseId: controller.houseId,
                  fileId: item.imageFileId,
                  owner: item.imageUploadedBy ?? '',
                  previewHeroTag: 'shopping-thumb-${item.id}',
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        if (item.restocks.isNotEmpty)
                          RestocksMarker(sources: item.restocks),
                        Flexible(
                          child: Text(
                            item.name,
                            textDirection: detectTextDirection(item.name),
                            style: theme.textTheme.bodyLarge,
                          ),
                        ),
                      ],
                    ),
                    if (descriptionLine != null) ...[
                      const SizedBox(height: 5),
                      // Inert, like the chips: the row's tap is the shopper's
                      // one repeated gesture, and the trailing button is how
                      // the description is read in full.
                      ItemDescriptionLine(text: descriptionLine),
                    ],
                    if (chips.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Wrap(spacing: 7, runSpacing: 4, children: chips),
                    ],
                  ],
                ),
              ),
              if (stepsAmount) ...[
                const SizedBox(width: 8),
                _amountStepper(narrow: narrow),
              ],
              IconButton(
                icon: const Icon(Icons.visibility_outlined, size: 20),
                tooltip: m.checklists.swipeView,
                color: theme.colorScheme.onSurfaceVariant,
                onPressed: onView,
              ),
            ],
          ),
        ),
      ),
    );
    if (!TourRow.of(context)) return row;
    final drop = TourTarget(step: TourStep.tripDrop, child: row);
    if (!checksBySwipe) return drop;
    return TourTarget(step: TourStep.tripCheck, child: drop);
  }

  /// How much of the item is being bought, for a shopper picking up more or
  /// less than the list asked for before checking it off.
  Widget _amountStepper({required bool narrow}) {
    final quantity = item.quantity ?? '';
    return AmountStepper(
      decrease: (
        label: m.shopping.buyLess,
        onTap: canStepDown(quantity, min: 1)
            ? () => controller.stepAmount(item, -1)
            : null,
        onLongPress: null,
      ),
      increase: (
        label: m.shopping.buyMore,
        onTap: () => controller.stepAmount(item, 1),
        onLongPress: null,
      ),
      amount: narrow ? null : AmountStepperText(quantity),
    );
  }

  /// The row's chips, in the checklist's own order and honouring the same
  /// per-chip visibility prefs.
  ///
  /// Category, store and list are left out: the category is already the header
  /// this row sits under, the store is the shop being stood in — the trip's own
  /// bar names it — and which list an item came from is not what a shopper
  /// picks it up by. The exception is an all-stores trip, where no single shop
  /// is being stood in, so the row names which of the trip's stores carry the
  /// item. Every chip here is inert, so the row keeps its tap.
  List<Widget> _chips(
    BuildContext context,
    PrefsService prefs,
    int? storeContext, {
    required bool hideNote,
    required bool hideQuantity,
    String? noteLabel,
  }) {
    final cs = Theme.of(context).colorScheme;
    final chips = <Widget>[];

    if (controller.session.allStores &&
        prefs.isItemChipVisible(ItemChipKind.store.key)) {
      for (final store in controller.tripStoresOf(item)) {
        final color = parseHexColor(store.color) ?? cs.primary;
        chips.add(
          EntityChip(
            leading: Icon(storeIcon(store.icon), size: 12, color: color),
            label: store.name,
            textColor: color,
            background: color.withValues(alpha: 0.13),
          ),
        );
      }
    }

    if (prefs.isItemChipVisible(ItemChipKind.label.key)) {
      for (final models.Label label in controller.labelsFor(item)) {
        final color = parseHexColor(label.color) ?? cs.primary;
        chips.add(
          EntityChip(
            leading: Icon(labelIcon(label.icon), size: 12, color: color),
            label: label.name,
            textColor: color,
            background: color.withValues(alpha: 0.13),
          ),
        );
      }
    }

    final quantity = item.quantity;
    if (item.showsPinnedQuantity) {
      chips.add(PinnedQuantityChip(quantity: quantity));
    } else if (!hideQuantity &&
        quantity != null &&
        quantity.trim().isNotEmpty &&
        prefs.isItemChipVisible(ItemChipKind.quantity.key)) {
      chips.add(
        EntityChip(
          label: quantity,
          textColor: cs.onSurfaceVariant,
          background: cs.onSurface.withValues(alpha: 0.06),
        ),
      );
    }

    if (item.hasPriceFor(storeContext) &&
        ServerFeature.itemPrice &&
        prefs.isItemChipVisible(ItemChipKind.price.key)) {
      chips.add(
        EntityChip(
          label: item.formattedPriceFor(storeContext)!,
          textColor: cs.onSurfaceVariant,
          background: cs.onSurface.withValues(alpha: 0.06),
        ),
      );
    }

    final description = item.description;
    if (!hideNote &&
        description != null &&
        description.trim().isNotEmpty &&
        prefs.isItemChipVisible(ItemChipKind.note.key)) {
      chips.add(ItemDescriptionChip(text: noteLabel));
    }

    final lifecycle = lifecycleOf(item);
    if (lifecycle == ItemLifecycle.once &&
        prefs.isItemChipVisible(ItemChipKind.oneTime.key)) {
      chips.add(
        EntityChip(
          label: m.checklists.itemTypes.onceTime,
          textColor: cs.onSurfaceVariant,
          background: cs.onSurface.withValues(alpha: 0.06),
        ),
      );
    }
    if (lifecycle == ItemLifecycle.recurring &&
        prefs.isItemChipVisible(ItemChipKind.recurring.key)) {
      chips.add(
        EntityChip(
          label: formatRrule(item.rrule ?? ''),
          textColor: cs.primary,
          background: cs.primary.withValues(alpha: 0.13),
        ),
      );
    }

    return chips;
  }
}
