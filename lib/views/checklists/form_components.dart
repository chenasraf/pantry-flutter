import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/widgets/recurrence_parts.dart';

export 'package:pantry/widgets/recurrence_parts.dart'
    show RecurrenceMonthlyMode, RecurrenceState;

/// The uppercase caption style used on field cards and section labels.
TextStyle fieldCardLabelStyle(ColorScheme cs, {bool focused = false}) =>
    TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
      color: focused ? cs.primary : cs.onSurfaceVariant,
    );

/// A labeled, filled field card: an uppercase caption above [child], wrapped in
/// [AppSurfaces.card]. The app's standard single-field container (name,
/// quantity, custom fields, …).
class LabeledFieldCard extends StatelessWidget {
  final String label;

  /// The control below the caption. Omit for boolean fields whose value sits
  /// inline via [trailing].
  final Widget? child;
  final bool focused;

  /// Optional control pinned to the right of the caption row (e.g. a switch),
  /// for boolean fields where the value sits inline with the label.
  final Widget? trailing;

  const LabeledFieldCard({
    super.key,
    required this.label,
    this.child,
    this.focused = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final caption = Text(
      label.toUpperCase(),
      style: fieldCardLabelStyle(cs, focused: focused),
    );
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: EdgeInsets.fromLTRB(
        15,
        trailing != null ? 6 : 11,
        15,
        trailing != null ? 6 : 12,
      ),
      decoration: AppSurfaces.of(context).card(focused: focused),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (trailing case final control?)
            // Side by side while both fit; a control wider than what the
            // caption leaves (a segmented button in a long language) drops
            // under it rather than squeezing the caption.
            OverflowBar(
              alignment: MainAxisAlignment.spaceBetween,
              overflowSpacing: 6,
              children: [caption, control],
            )
          else
            caption,
          if (child != null) ...[const SizedBox(height: 4), child!],
        ],
      ),
    );
  }
}

/// Small square button used in the quantity stepper and the recurrence
/// "every n" stepper. Accent variant tints background + icon with the primary
/// color; the neutral variant uses the surface container.
class FormStepperButton extends StatelessWidget {
  final IconData icon;
  final bool accent;
  final VoidCallback onTap;

  const FormStepperButton({
    super.key,
    required this.icon,
    this.accent = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final surfaces = AppSurfaces.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.chip),
      child: Container(
        width: 42,
        height: 42,
        decoration: accent ? surfaces.chip(tint: cs.primary) : surfaces.chip(),
        child: Icon(
          icon,
          color: accent ? cs.primary : cs.onSurfaceVariant,
          size: 20,
        ),
      ),
    );
  }
}

/// Selectable row used by the recurrence picker (Staple / One-time / Recurring)
/// in both the compose bar and the edit form. Filled accent background +
/// solid-dot radio when selected; neutral surface card otherwise.
class LifecycleRow extends StatelessWidget {
  final String label;
  final String body;
  final bool selected;
  final VoidCallback onTap;

  const LifecycleRow({
    super.key,
    required this.label,
    required this.body,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.card),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: AppSurfaces.of(context).row(selected: selected),
        child: Row(
          children: [
            Container(
              width: 17,
              height: 17,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? cs.primary : cs.outlineVariant,
                  width: selected ? 5 : 2,
                ),
                color: selected ? cs.surface : Colors.transparent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: cs.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    body,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Color-coded chip used in the inline category picker. Selected swatches get a
/// tinted background + accent-color border.
class CategorySwatch extends StatelessWidget {
  final IconData? icon;
  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const CategorySwatch({
    super.key,
    this.icon,
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surfaces = AppSurfaces.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.chip),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: selected
            ? surfaces.chip(tint: color, selected: true)
            : surfaces.chip(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            if (icon != null) ...[
              Icon(icon, size: 14, color: color),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "＋ New" action chip in the category picker. Visually distinct from
/// [CategorySwatch] — accent-tinted "+" icon + accent border, no color dot.
class NewCategoryChipButton extends StatelessWidget {
  final Color color;
  final String label;
  final VoidCallback onTap;

  const NewCategoryChipButton({
    super.key,
    required this.color,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.chip),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: AppSurfaces.of(context).chip(tint: color),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add, size: 14, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Inline schedule panel shown when the user picks "Recurring". Mutates the
/// given [state] directly; consumers call [onChanged] in their setState so the
/// surrounding widget rebuilds. Same UX in the compose bar tray and the edit
/// form so the schedule logic lives in one place.
class RecurrenceInline extends StatelessWidget {
  final RecurrenceState state;
  final VoidCallback onChanged;

  const RecurrenceInline({
    super.key,
    required this.state,
    required this.onChanged,
  });

  static const _weekdays = ['SU', 'MO', 'TU', 'WE', 'TH', 'FR', 'SA'];

  @override
  Widget build(BuildContext context) {
    final r = m.recurrence;
    final cs = Theme.of(context).colorScheme;
    final dayAbbr = {
      'MO': r.dayAbbr.mo,
      'TU': r.dayAbbr.tu,
      'WE': r.dayAbbr.we,
      'TH': r.dayAbbr.th,
      'FR': r.dayAbbr.fr,
      'SA': r.dayAbbr.sa,
      'SU': r.dayAbbr.su,
    };
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: AppSurfaces.of(context).card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                r.everyLabel,
                style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
              ),
              const SizedBox(width: 10),
              FormStepperButton(
                icon: Icons.remove,
                onTap: () {
                  if (state.interval > 1) {
                    state.interval--;
                    onChanged();
                  }
                },
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: cs.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${state.interval}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              FormStepperButton(
                icon: Icons.add,
                accent: true,
                onTap: () {
                  state.interval++;
                  onChanged();
                },
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButton<String>(
                  value: state.freq,
                  isExpanded: true,
                  underline: const SizedBox.shrink(),
                  items: [
                    DropdownMenuItem(value: 'DAILY', child: Text(r.unitDays)),
                    DropdownMenuItem(value: 'WEEKLY', child: Text(r.unitWeeks)),
                    DropdownMenuItem(
                      value: 'MONTHLY',
                      child: Text(r.unitMonths),
                    ),
                    DropdownMenuItem(value: 'YEARLY', child: Text(r.unitYears)),
                  ],
                  onChanged: (v) {
                    if (v == null) return;
                    state.setFreq(v);
                    onChanged();
                  },
                ),
              ),
            ],
          ),
          if (state.freq == 'WEEKLY') ...[
            const SizedBox(height: 10),
            Text(
              r.repeatOn,
              style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final d in _weekdays)
                  FilterChip(
                    label: Text(dayAbbr[d] ?? d),
                    selected: state.byDay.contains(d),
                    onSelected: (sel) {
                      if (sel) {
                        state.byDay.add(d);
                      } else {
                        state.byDay.remove(d);
                      }
                      onChanged();
                    },
                  ),
              ],
            ),
          ],
          if (state.freq == 'MONTHLY') ...[
            const SizedBox(height: 10),
            Text(
              r.repeatOn,
              style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
            ),
            RadioGroup<RecurrenceMonthlyMode>(
              groupValue: state.monthlyMode,
              onChanged: (mode) {
                if (mode == null) return;
                state.setMonthlyMode(mode);
                onChanged();
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Radio<RecurrenceMonthlyMode>(
                        value: RecurrenceMonthlyMode.days,
                      ),
                      Expanded(
                        child: Text(
                          r.monthlyModeDays,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  if (state.monthlyMode == RecurrenceMonthlyMode.days) ...[
                    MonthDayPicker(
                      selected: state.monthDays,
                      onChanged: (days) {
                        state.monthDays
                          ..clear()
                          ..addAll(days);
                        onChanged();
                      },
                    ),
                    const SizedBox(height: 4),
                    Text(
                      r.monthDaysHint,
                      style: TextStyle(
                        fontSize: 11,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                  Row(
                    children: [
                      const Radio<RecurrenceMonthlyMode>(
                        value: RecurrenceMonthlyMode.weekday,
                      ),
                      Expanded(
                        child: Text(
                          r.monthlyModeWeekday,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  if (state.monthlyMode == RecurrenceMonthlyMode.weekday)
                    OrdinalWeekdayPicker(
                      bordered: false,
                      ordinal: state.ordinal,
                      weekday: state.ordinalWeekday,
                      onOrdinalChanged: (value) {
                        state.ordinal = value;
                        onChanged();
                      },
                      onWeekdayChanged: (value) {
                        state.ordinalWeekday = value;
                        onChanged();
                      },
                    ),
                ],
              ),
            ),
          ],
          if (state.freq == 'YEARLY') ...[
            const SizedBox(height: 10),
            Text(
              r.yearlyDate,
              style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 6),
            YearlyDateField(
              value: state.yearlyDate,
              onChanged: (date) {
                state.yearlyDate = date;
                onChanged();
              },
            ),
            const SizedBox(height: 4),
            Text(
              r.yearlyDateHint,
              style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
            ),
          ],
          const SizedBox(height: 8),
          // A plain Row + Switch rather than a SwitchListTile: this sits inside
          // a colored Container, where a ListTile's ink/background can't paint.
          Row(
            children: [
              Expanded(
                child: Text(
                  r.countFromCompletion,
                  style: TextStyle(fontSize: 13, color: cs.onSurface),
                ),
              ),
              Switch(
                value: state.repeatFromCompletion,
                onChanged: (v) {
                  state.repeatFromCompletion = v;
                  onChanged();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
