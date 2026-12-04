import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/views/checklists/swipe_reveal_row.dart';

/// Teaches both swipes on a real [SwipeRevealRow], played on a loop: right
/// opens Check and a full swipe checks the item off; left opens Remove,
/// Archive and More, and a full swipe removes it with Undo to bring it back.
class SwipeActionsOnboardingPage extends StatefulWidget {
  const SwipeActionsOnboardingPage({super.key});

  @override
  State<SwipeActionsOnboardingPage> createState() =>
      _SwipeActionsOnboardingPageState();
}

/// What the demo shows at one moment of the loop.
class _Frame {
  /// How far the row is dragged, between stops: 0 closed, 1 open, 2 a full
  /// swipe, 3 off the edge. Positive swipes right.
  final double swipe;

  /// The row settling back in from off the edge, as a share of its width,
  /// in place of [swipe]: nothing is being dragged, so nothing arms.
  final double? settling;
  final bool checked;
  final double rowOpacity;
  final double toastOpacity;
  final String? hint;
  final _SwipeDirection hintDirection;
  final double hintOpacity;

  const _Frame({
    this.swipe = 0,
    this.settling,
    this.checked = false,
    this.rowOpacity = 1,
    this.toastOpacity = 0,
    this.hint,
    this.hintDirection = _SwipeDirection.right,
    this.hintOpacity = 0,
  });

  static const full = 2.0;
}

class _SwipeActionsOnboardingPageState extends State<SwipeActionsOnboardingPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final _row = GlobalKey<SwipeRevealRowState>();
  double _width = 0;

  // Matches the default list density, as the real row uses.
  static const double _actionWidth = 62;
  static const _rightActions = 1;
  static const _leftActions = 3;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 14000),
    )..addListener(_drive);
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Moves the row to this moment's swipe. Outside build: arming a full swipe
  /// rebuilds the row.
  void _drive() {
    final row = _row.currentState;
    if (row == null || _width == 0) return;
    final frame = _frameAt(_controller.value);
    final settling = frame.settling;
    if (settling != null) {
      row.showSwipeAt(_width * settling, arm: false);
      return;
    }
    final swipe = frame.swipe;
    final side = (swipe < 0 ? _leftActions : _rightActions) * _actionWidth;
    final fullAt = (_width * 0.85).clamp(side + 80, _width).toDouble();
    final v = swipe.abs();
    final magnitude = v <= 1
        ? side * v
        : v <= 2
        ? side + (fullAt - side) * (v - 1)
        : fullAt + (_width - fullAt) * (v - 2);
    row.showSwipeAt(magnitude * swipe.sign);
  }

  static double _ease(double from, double to, double p) =>
      from + (to - from) * Curves.easeOutCubic.transform(p.clamp(0, 1));

  /// Where [from] .. [to] of the loop [t] is, from 0 to 1.
  static double _progress(double t, double from, double to) =>
      ((t - from) / (to - from)).clamp(0, 1);

  _Frame _frameAt(double t) {
    final ob = m.onboarding;
    // Right half: open, hold, all the way, the row leaves and comes back
    // checked off.
    if (t < 0.5) {
      final u = t / 0.5;
      if (u < 0.08) {
        return _Frame(
          swipe: _ease(0, 1, u / 0.08),
          hint: ob.swipeActionsHintBack,
          hintOpacity: u / 0.08,
        );
      }
      if (u < 0.28) {
        return _Frame(swipe: 1, hint: ob.swipeActionsHintBack, hintOpacity: 1);
      }
      if (u < 0.38) {
        return _Frame(
          swipe: _ease(1, _Frame.full, _progress(u, 0.28, 0.38)),
          hint: ob.swipeActionsHintFull,
          hintOpacity: 1,
        );
      }
      if (u < 0.52) {
        return _Frame(
          swipe: _Frame.full,
          hint: ob.swipeActionsHintFull,
          hintOpacity: 1,
        );
      }
      if (u < 0.58) {
        return _Frame(
          swipe: _Frame.full + _progress(u, 0.52, 0.58),
          hint: ob.swipeActionsHintFull,
          hintOpacity: 1 - _progress(u, 0.52, 0.58),
        );
      }
      if (u < 0.64) return const _Frame(settling: 1, checked: true);
      if (u < 0.74) {
        // Back in from the edge, checked off.
        return _Frame(
          settling: _ease(1, 0, _progress(u, 0.64, 0.74)),
          checked: true,
        );
      }
      return const _Frame(checked: true);
    }
    // Left half: open, hold, all the way, the row is removed and Undo brings
    // it back.
    final u = (t - 0.5) / 0.5;
    const left = _SwipeDirection.left;
    if (u < 0.06) return const _Frame();
    if (u < 0.14) {
      return _Frame(
        swipe: -_ease(0, 1, _progress(u, 0.06, 0.14)),
        hint: ob.swipeActionsHint,
        hintDirection: left,
        hintOpacity: _progress(u, 0.06, 0.14),
      );
    }
    if (u < 0.32) {
      return _Frame(
        swipe: -1,
        hint: ob.swipeActionsHint,
        hintDirection: left,
        hintOpacity: 1,
      );
    }
    if (u < 0.42) {
      return _Frame(
        swipe: -_ease(1, _Frame.full, _progress(u, 0.32, 0.42)),
        hint: ob.swipeActionsHintFull,
        hintDirection: left,
        hintOpacity: 1,
      );
    }
    if (u < 0.56) {
      return _Frame(
        swipe: -_Frame.full,
        hint: ob.swipeActionsHintFull,
        hintDirection: left,
        hintOpacity: 1,
      );
    }
    if (u < 0.62) {
      final p = _progress(u, 0.56, 0.62);
      return _Frame(
        rowOpacity: 1 - p,
        toastOpacity: p,
        hint: ob.swipeActionsHintFull,
        hintDirection: left,
        hintOpacity: 1 - p,
      );
    }
    if (u < 0.84) return const _Frame(rowOpacity: 0, toastOpacity: 1);
    if (u < 0.94) {
      final p = _progress(u, 0.84, 0.94);
      return _Frame(rowOpacity: p, toastOpacity: 1 - p);
    }
    return const _Frame();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final ob = m.onboarding;
    final c = m.checklists;
    final success = AppSurfaces.of(context).success;
    Color tinted(Color tint, double alpha) =>
        Color.alphaBlend(tint.withValues(alpha: alpha), cs.surface);

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            ob.swipeActionsTitle,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            ob.swipeActionsBody,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final frame = _frameAt(_controller.value);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 30,
                    child: Center(
                      child: Opacity(
                        opacity: frame.hintOpacity,
                        child: frame.hint == null
                            ? null
                            : _SwipeHintPill(
                                text: frame.hint!,
                                direction: frame.hintDirection,
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Opacity(
                    opacity: frame.rowOpacity,
                    // Card-shaped like the list's own rows. The border is a
                    // foreground decoration so it paints over the clipped
                    // swipe rather than being eroded by it.
                    child: Container(
                      decoration: BoxDecoration(
                        color: cs.surface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      foregroundDecoration: BoxDecoration(
                        border: Border.all(color: cs.outlineVariant),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          _width = constraints.maxWidth;
                          return IgnorePointer(
                            child: SwipeRevealRow(
                              key: _row,
                              hoverWithPointer: false,
                              startActions: [
                                SwipeAction(
                                  icon: Icons.check,
                                  label: c.swipeCheck,
                                  tint: success,
                                  background: tinted(success, 0.16),
                                  onPressed: () {},
                                  carriesRow: true,
                                ),
                              ],
                              endActions: [
                                SwipeAction(
                                  icon: Icons.delete_outline,
                                  label: c.swipeDelete,
                                  tint: SwipeActionColors.delete,
                                  background: tinted(
                                    SwipeActionColors.delete,
                                    0.2,
                                  ),
                                  onPressed: () {},
                                ),
                                SwipeAction(
                                  icon: Icons.archive_outlined,
                                  label: c.swipeArchive,
                                  tint: SwipeActionColors.archive,
                                  background: tinted(
                                    SwipeActionColors.archive,
                                    0.2,
                                  ),
                                  onPressed: () {},
                                ),
                                SwipeAction.more(
                                  label: m.common.more,
                                  tint: cs.onSurfaceVariant,
                                  background: tinted(cs.onSurface, 0.07),
                                  menu: () => const [],
                                ),
                              ],
                              child: _MockListItem(checked: frame.checked),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 40,
                    child: Center(
                      child: Opacity(
                        opacity: frame.toastOpacity,
                        child: const _UndoToast(),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

enum _SwipeDirection { left, right }

/// The toast a removal leaves, with Undo to bring the item back.
class _UndoToast extends StatelessWidget {
  const _UndoToast();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 8, 8),
      decoration: BoxDecoration(
        color: cs.inverseSurface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            m.checklists.itemRemoved,
            style: TextStyle(color: cs.onInverseSurface, fontSize: 13),
          ),
          const SizedBox(width: 16),
          Text(
            m.checklists.undo,
            style: TextStyle(
              color: cs.inversePrimary,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SwipeHintPill extends StatelessWidget {
  final String text;
  final _SwipeDirection direction;

  const _SwipeHintPill({required this.text, required this.direction});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    // Visual arrow points in the literal gesture direction. In RTL the user
    // still drags physically in that screen direction (the SwipeRevealRow
    // implementation flips its internal sign), so the icon flips with the
    // locale to keep the visual instruction true to the screen.
    final isLeft = direction == _SwipeDirection.left;
    final visualLeft = isRtl ? !isLeft : isLeft;
    // Use west/east instead of arrow_back/arrow_forward — the latter have
    // `matchTextDirection: true`, which silently flips the glyph again under
    // an RTL Directionality and lands the arrow opposite the hint text.
    final arrowIcon = visualLeft ? Icons.west : Icons.east;
    final iconWidget = Icon(arrowIcon, size: 14, color: cs.onInverseSurface);
    final textWidget = Text(
      text,
      style: TextStyle(
        color: cs.onInverseSurface,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: cs.inverseSurface,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      // Force LTR layout so the arrow always sits on the side it points to,
      // regardless of the locale's reading direction. With RTL Row layout,
      // children appear in reverse, which would land the arrow on the
      // opposite visual side from where it points.
      child: Row(
        textDirection: TextDirection.ltr,
        mainAxisSize: MainAxisSize.min,
        children: visualLeft
            ? [iconWidget, const SizedBox(width: 6), textWidget]
            : [textWidget, const SizedBox(width: 6), iconWidget],
      ),
    );
  }
}

/// Mocked list-item row — checkbox + name + quantity pill + category chip,
/// styled to match the real ChecklistItemTile content.
class _MockListItem extends StatelessWidget {
  final bool checked;

  const _MockListItem({this.checked = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final ob = m.onboarding;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      color: cs.surface,
      child: Row(
        children: [
          _MockCheckbox(checked: checked),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  ob.mockItemName,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w600,
                    color: checked ? cs.onSurfaceVariant : null,
                    decoration: checked ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _MockChip(
                      label: ob.mockItemQuantity,
                      color: cs.onSurfaceVariant,
                      background: cs.surfaceContainerHighest,
                    ),
                    const SizedBox(width: 6),
                    _MockChip(
                      label: ob.mockItemCategory,
                      color: cs.primary,
                      background: cs.primary.withValues(alpha: 0.14),
                      icon: Icons.local_florist,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MockCheckbox extends StatelessWidget {
  final bool checked;

  const _MockCheckbox({required this.checked});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: checked ? cs.primary : null,
        border: Border.all(color: checked ? cs.primary : cs.outline, width: 2),
        borderRadius: BorderRadius.circular(7),
      ),
      child: checked ? Icon(Icons.check, size: 14, color: cs.onPrimary) : null,
    );
  }
}

class _MockChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color background;
  final IconData? icon;

  const _MockChip({
    required this.label,
    required this.color,
    required this.background,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
