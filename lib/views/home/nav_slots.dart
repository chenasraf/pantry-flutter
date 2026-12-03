import 'package:flutter/widgets.dart';

import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry/utils/form_factor.dart';

import 'home_floating_nav.dart';

/// What a tab's two bottom buttons hold, from its [PrefsService.navMainButton]
/// and [PrefsService.navSideButton] settings.
class NavSlots {
  final NavPrimaryAction? main;
  final NavPrimaryAction? side;

  /// Whether search sits in a bottom button, which takes it out of the top
  /// bar. Never with a pointer, where search stays at the top.
  final bool searchAtBottom;

  const NavSlots({this.main, this.side, this.searchAtBottom = false});
}

/// Whether [tab]'s own action (Start shopping, New note, Add photo) sits in a
/// bottom button. When it doesn't, the tab offers it in its overflow or grid
/// instead, so it is never out of reach.
bool tabActionInNavButton(PrefsService prefs, String tab) =>
    prefs.navMainButton(tab) == 'action' ||
    prefs.navSideButton(tab) == 'action';

/// Fills [tab]'s bottom buttons with its own [action] and [search] as the
/// settings ask. With a pointer a button set to search stays empty: search
/// belongs at the top there, a shortcut away.
NavSlots resolveNavSlots(
  BuildContext context, {
  required String tab,
  required NavPrimaryAction? action,
  required NavPrimaryAction? search,
}) {
  final prefs = PrefsService.instance;
  final touch = !usesPointer(context);
  NavPrimaryAction? fill(String choice) => switch (choice) {
    'action' => action,
    'search' when touch => search,
    _ => null,
  };
  final main = prefs.navMainButton(tab);
  final side = prefs.navSideButton(tab);
  return NavSlots(
    main: fill(main),
    side: fill(side),
    searchAtBottom:
        touch && search != null && (main == 'search' || side == 'search'),
  );
}

/// Whether [tab]'s search sits in a bottom button, which takes the field out
/// of the top of the screen.
bool searchInNavButton(BuildContext context, String tab) {
  if (usesPointer(context)) return false;
  final prefs = PrefsService.instance;
  return prefs.navMainButton(tab) == 'search' ||
      prefs.navSideButton(tab) == 'search';
}
