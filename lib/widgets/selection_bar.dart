import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/views/onboarding/app_tour.dart';

/// One thing a selection can be acted on with. A null [onTap] shows it
/// disabled, for an action the selection doesn't allow right now.
class SelectionAction {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const SelectionAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });
}

/// The actions a screen offers while something is selected: [primary] sit on
/// the bar where room is short, [more] go behind its ⋮.
class SelectionActions {
  final List<SelectionAction> primary;
  final List<SelectionAction> more;

  const SelectionActions({required this.primary, this.more = const []});

  List<SelectionAction> get all => [...primary, ...more];
}

/// Where a selection's actions go: a bar along the bottom for touch, within
/// thumb reach, or the AppBar for a pointer, where actions belong at the top.
bool selectionActionsAtBottom(BuildContext context) => !usesPointer(context);

/// The AppBar while selecting: a close button, the count, Select all and
/// Clear, and with a pointer the selection's actions.
class SelectionAppBarParts {
  final Widget leading;
  final Widget title;
  final List<Widget> actions;

  SelectionAppBarParts._(this.leading, this.title, this.actions);

  factory SelectionAppBarParts({
    required BuildContext context,
    required String countLabel,
    required VoidCallback onClose,
    required VoidCallback? onSelectAll,
    required VoidCallback? onClear,
    required SelectionActions actions,
  }) {
    final cs = Theme.of(context).colorScheme;
    return SelectionAppBarParts._(
      IconButton(
        icon: const Icon(Icons.close),
        tooltip: m.common.cancel,
        onPressed: onClose,
      ),
      TourTarget(
        step: TourStep.selection,
        child: Text(
          countLabel,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
            color: cs.onSurface,
          ),
        ),
      ),
      [
        IconButton(
          icon: const Icon(Icons.select_all),
          tooltip: m.common.selectAll,
          onPressed: onSelectAll,
        ),
        IconButton(
          icon: const Icon(Icons.deselect),
          tooltip: m.common.clearSelection,
          onPressed: onClear,
        ),
        if (!selectionActionsAtBottom(context))
          for (final a in actions.all)
            IconButton(
              icon: Icon(a.icon),
              tooltip: a.label,
              onPressed: a.onTap,
            ),
      ],
    );
  }
}

/// The bottom bar while selecting, with touch. A wide window has room for
/// every action; a narrow one shows the primary ones and a ⋮ for the rest.
class SelectionBar extends StatelessWidget {
  final SelectionActions actions;

  const SelectionBar({super.key, required this.actions});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final wide = isWideWindow(context);
    final shown = wide ? actions.all : actions.primary;
    final more = wide ? const <SelectionAction>[] : actions.more;
    return Material(
      elevation: 8,
      color: cs.surfaceContainerHigh,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 4,
            vertical: 4,
          ),
          child: Row(
            children: [
              for (final a in shown) Expanded(child: _ActionButton(action: a)),
              if (more.isNotEmpty) Expanded(child: _MoreButton(actions: more)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final SelectionAction action;

  const _ActionButton({required this.action});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final enabled = action.onTap != null;
    final color = enabled ? cs.onSurface : cs.onSurface.withValues(alpha: 0.38);
    return InkWell(
      onTap: action.onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.card),
      child: _Label(icon: action.icon, label: action.label, color: color),
    );
  }
}

class _MoreButton extends StatelessWidget {
  final List<SelectionAction> actions;

  const _MoreButton({required this.actions});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return PopupMenuButton<int>(
      tooltip: m.common.more,
      onSelected: (i) => actions[i].onTap?.call(),
      itemBuilder: (_) => [
        for (var i = 0; i < actions.length; i++)
          PopupMenuItem(
            value: i,
            enabled: actions[i].onTap != null,
            child: Row(
              children: [
                Icon(actions[i].icon, size: 20),
                const SizedBox(width: 12),
                Text(actions[i].label),
              ],
            ),
          ),
      ],
      child: _Label(
        icon: Icons.more_vert,
        label: m.common.more,
        color: cs.onSurface,
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _Label({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: color),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
