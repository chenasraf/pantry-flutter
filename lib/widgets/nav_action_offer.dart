import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/views/home/home_floating_nav.dart';
import 'package:pantry/views/home/nav_slots.dart';

/// Offers a section's ways of adding something, and its search, to the home
/// nav's two buttons, placed by the [tab]'s settings (see [resolveNavSlots]).
/// The add button is drawn as [icon]: a single action is the button's own tap,
/// labelled as the action; several fan out above it under [label]; none takes
/// the button off the bar.
///
/// Draws nothing of its own beyond [child] — it sits in the section's tree so
/// the offer is re-made as the actions change with permissions and server
/// features.
class NavActionOffer extends StatefulWidget {
  final ValueNotifier<NavPrimaryAction?>? holder;
  final ValueNotifier<NavPrimaryAction?>? sideHolder;
  final String tab;
  final List<NavMenuAction> actions;

  /// Opens the tab's bottom search bar. Null leaves search out of the buttons.
  final VoidCallback? onSearch;

  /// Whether a search is narrowing the tab, which marks its button.
  final bool searchActive;
  final IconData icon;
  final String? label;
  final Widget? child;

  const NavActionOffer({
    super.key,
    required this.holder,
    this.sideHolder,
    required this.tab,
    required this.actions,
    this.onSearch,
    this.searchActive = false,
    this.icon = Icons.add,
    this.label,
    this.child,
  });

  @override
  State<NavActionOffer> createState() => _NavActionOfferState();
}

class _NavActionOfferState extends State<NavActionOffer> {
  @override
  void initState() {
    super.initState();
    // Drop whatever the previous section left in the nav slot. An offer from
    // this one looks identical and would be discarded as unchanged, leaving the
    // button wired to a section that is gone.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.holder?.value = null;
      widget.sideHolder?.value = null;
    });
  }

  NavPrimaryAction? get _offer {
    final actions = widget.actions;
    if (actions.isEmpty) return null;
    if (actions.length == 1) {
      final only = actions.single;
      return NavPrimaryAction(
        icon: widget.icon,
        label: only.label,
        onTap: only.onTap,
      );
    }
    return NavPrimaryAction(
      icon: widget.icon,
      label: widget.label ?? m.common.add,
      menu: actions,
    );
  }

  @override
  Widget build(BuildContext context) {
    final onSearch = widget.onSearch;
    final slots = resolveNavSlots(
      context,
      tab: widget.tab,
      action: _offer,
      search: onSearch == null
          ? null
          : NavPrimaryAction(
              icon: Icons.search,
              label: m.common.search,
              badge: widget.searchActive,
              onTap: onSearch,
            ),
    );
    // A listenable is not mutated mid-build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.holder?.value = slots.main;
      widget.sideHolder?.value = slots.side;
    });
    return widget.child ?? const SizedBox.shrink();
  }
}
