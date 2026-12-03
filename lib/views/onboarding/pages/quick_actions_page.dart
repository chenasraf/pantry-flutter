import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/views/checklists/swipe_reveal_row.dart'
    show SwipeActionColors;

import 'onboarding_mocks.dart';

/// The pointer counterpart to `SwipeActionsOnboardingPage`: pointing at a row
/// shows its quick actions as a small toolbar on the row's corner. The mock
/// shows a row with the pointer over it and the toolbar up.
class QuickActionsOnboardingPage extends StatelessWidget {
  const QuickActionsOnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ob = m.onboarding;
    final c = m.checklists;

    return OnboardingPageBody(
      title: ob.quickActionsTitle,
      body: ob.quickActionsBody,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            OnboardingMockCard(
              child: ColoredBox(
                color: cs.onSurface.withValues(alpha: 0.04),
                child: const OnboardingMockItem(),
              ),
            ),
            PositionedDirectional(
              top: -14,
              end: 12,
              child: Material(
                color: cs.surfaceContainerHigh,
                elevation: 2,
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ToolbarIcon(
                        icon: Icons.delete_outline,
                        tooltip: c.swipeDelete,
                        tint: SwipeActionColors.delete,
                      ),
                      _ToolbarIcon(
                        icon: Icons.archive_outlined,
                        tooltip: c.swipeArchive,
                        tint: SwipeActionColors.archive,
                      ),
                      _ToolbarIcon(
                        icon: Icons.more_vert,
                        tooltip: m.common.more,
                        tint: cs.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              bottom: 10,
              end: 96,
              // Mirrored so it points up and to the left, like a cursor.
              child: Transform.flip(
                flipX: true,
                child: Icon(Icons.near_me, size: 22, color: cs.onSurface),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ToolbarIcon extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color tint;

  const _ToolbarIcon({
    required this.icon,
    required this.tooltip,
    required this.tint,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Semantics(
        label: tooltip,
        child: Icon(icon, size: 18, color: tint),
      ),
    );
  }
}
