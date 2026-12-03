import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry/views/checklists/swipe_reveal_row.dart'
    show SwipeActionColors;

import 'onboarding_mocks.dart';

/// Teaches that long-press, or right-click with a mouse, opens one menu with
/// everything a row can do. The mock shows a row with that menu open under it.
class ContextMenuOnboardingPage extends StatelessWidget {
  const ContextMenuOnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final ob = m.onboarding;
    final c = m.checklists;

    return OnboardingPageBody(
      title: ob.contextMenuTitle,
      body: ob.contextMenuBody,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            const OnboardingMockCard(child: OnboardingMockItem()),
            PositionedDirectional(
              top: -12,
              end: 12,
              child: OnboardingHintPill(
                icon: PlatformInfo.isDesktop ? Icons.mouse : Icons.touch_app,
                text: PlatformInfo.isDesktop
                    ? ob.contextMenuHintPointer
                    : ob.contextMenuHintTouch,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: SizedBox(
            width: 220,
            child: Material(
              color: cs.surfaceContainerHigh,
              elevation: 3,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _MenuRow(icon: Icons.edit_outlined, label: c.swipeEdit),
                    _MenuRow(
                      icon: Icons.drive_file_move_outlined,
                      label: c.swipeMove,
                    ),
                    _MenuRow(
                      icon: Icons.check_box_outlined,
                      label: m.common.select,
                    ),
                    _MenuRow(
                      icon: Icons.archive_outlined,
                      label: c.swipeArchive,
                      tint: SwipeActionColors.archive,
                    ),
                    _MenuRow(
                      icon: Icons.delete_outline,
                      label: c.swipeDelete,
                      tint: SwipeActionColors.delete,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? tint;

  const _MenuRow({required this.icon, required this.label, this.tint});

  @override
  Widget build(BuildContext context) {
    final color = tint ?? Theme.of(context).colorScheme.onSurface;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: color, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
