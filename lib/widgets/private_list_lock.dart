import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';

/// The lock that marks a private list, explained on hover and to screen
/// readers.
class PrivateListLock extends StatelessWidget {
  final double size;
  final Color? color;

  const PrivateListLock({super.key, this.size = 14, this.color});

  @override
  Widget build(BuildContext context) {
    final label = m.checklists.privacy.badge;
    return Tooltip(
      message: label,
      child: Semantics(
        label: label,
        excludeSemantics: true,
        child: Icon(
          Icons.lock,
          size: size,
          color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
