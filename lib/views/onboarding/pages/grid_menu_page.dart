import 'package:flutter/material.dart';

import 'package:pantry_core/i18n.dart';

import 'onboarding_mocks.dart';

/// Teaches that the list's ⋮ holds everything about the list itself: how it's
/// sorted and shown, selecting items, its settings, and its categories, stores
/// and labels. The mock shows the title bar with that menu open.
class GridMenuOnboardingPage extends StatelessWidget {
  const GridMenuOnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final ob = m.onboarding;
    final c = m.checklists;

    return OnboardingPageBody(
      title: ob.gridMenuTitle,
      body: ob.gridMenuBody,
      children: [
        OnboardingMockCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 6, 8),
                child: Row(
                  children: [
                    Icon(Icons.shopping_cart_outlined, color: cs.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        ob.mockListGroceries,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: cs.primary.withValues(alpha: 0.16),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.more_vert, color: cs.primary),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: cs.outlineVariant),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Group(
                      title: c.menu.sortAndView,
                      tiles: [
                        (Icons.sort, m.common.sort),
                        (Icons.check_box_outlined, m.common.select),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _Group(
                      title: c.menu.manage,
                      tiles: [
                        (Icons.tune, c.listSettingsTitle),
                        (Icons.label_outline, m.settings.houseCategories),
                        (Icons.sell_outlined, m.settings.houseLabels),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Group extends StatelessWidget {
  final String title;
  final List<(IconData, String)> tiles;

  const _Group({required this.title, required this.tiles});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.labelMedium?.copyWith(
            color: cs.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            for (final (icon, label) in tiles) ...[
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: cs.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Icon(icon, size: 20, color: cs.onSurface),
                      const SizedBox(height: 4),
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (label != tiles.last.$2) const SizedBox(width: 8),
            ],
          ],
        ),
      ],
    );
  }
}
