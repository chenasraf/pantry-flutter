import 'package:flutter/material.dart';

import 'package:pantry/utils/form_factor.dart';
import 'package:pantry_core/utils/layout_breakpoints.dart';
import 'package:pantry/views/checklists/checklist_density.dart';

/// A row whose action buttons slide in from the trailing edge on swipe, on top
/// of a stationary foreground that stays fully visible. Snaps open past a ~1/3
/// threshold, snaps closed otherwise; transform animation is off while dragging.
///
/// With a pointer the swipe gesture isn't reliably available (mice without
/// touchpads), so on a row wide enough to spare the room the actions render
/// permanently pinned at the trailing edge instead, with the content shrinking
/// to make room. Gated on [usesPointer] and [isNarrowListPane].
class SwipeRevealRow extends StatefulWidget {
  final Widget child;
  final List<SwipeAction> actions;
  final bool enabled;

  /// Trims action-button width, icon size and label spacing so the swipe
  /// actions match the checklist's chosen visual density.
  final ChecklistDensity density;
  final VoidCallback? onOpened;

  const SwipeRevealRow({
    super.key,
    required this.child,
    required this.actions,
    this.enabled = true,
    this.density = ChecklistDensity.normal,
    this.onOpened,
  });

  /// Overrides [usesPointer] for deciding whether the actions are pinned, so
  /// tests on a desktop host can reach the swipe layout.
  @visibleForTesting
  static bool? debugPinActions;

  @override
  State<SwipeRevealRow> createState() => SwipeRevealRowState();
}

class SwipeRevealRowState extends State<SwipeRevealRow> {
  double _offset = 0;
  bool _dragging = false;

  double get _actionWidth => widget.density.swipeActionWidth;

  double get _maxSwipe => widget.actions.length * _actionWidth;

  void close() {
    if (_offset == 0) return;
    setState(() {
      _offset = 0;
      _dragging = false;
    });
  }

  void _onPanStart(DragStartDetails d) {
    _dragging = true;
  }

  void _onPanUpdate(DragUpdateDetails d) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    // In LTR, dragging foreground left (negative dx) opens trailing actions.
    // In RTL, dragging right (positive dx) opens trailing actions.
    final delta = isRtl ? -d.delta.dx : d.delta.dx;
    setState(() {
      _offset = (_offset + delta).clamp(-_maxSwipe, 0.0);
    });
  }

  void _onPanEnd(DragEndDetails d) {
    final shouldOpen = _offset.abs() > _maxSwipe / 3;
    setState(() {
      _offset = shouldOpen ? -_maxSwipe : 0;
      _dragging = false;
    });
    if (shouldOpen) widget.onOpened?.call();
  }

  @override
  Widget build(BuildContext context) {
    final pointer = SwipeRevealRow.debugPinActions ?? usesPointer(context);
    if (!pointer) return _buildSwipeable(context);
    // A narrow row can't spare the room the pinned actions take, so it keeps
    // the swipe, which a mouse can still drag open.
    return LayoutBuilder(
      builder: (context, constraints) => isNarrowListPane(constraints.maxWidth)
          ? _buildSwipeable(context)
          : _buildPinned(),
    );
  }

  Widget _buildPinned() {
    // Always-visible actions (no clip, slide, or gesture). The content alone
    // sizes the row, leaving room for the actions, which are pinned over
    // that room at the row's full height. An IntrinsicHeight would do the
    // same, but rows that lay themselves out from their width through a
    // LayoutBuilder can't report an intrinsic height.
    return Stack(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(end: _maxSwipe),
          child: widget.child,
        ),
        PositionedDirectional(
          top: 0,
          bottom: 0,
          end: 0,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final a in widget.actions)
                _ActionButton(
                  action: a,
                  width: _actionWidth,
                  density: widget.density,
                  onTap: a.onPressed,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSwipeable(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    // Translate the action row in from off-screen. `_offset` ranges 0 (closed,
    // actions shifted +_maxSwipe past the trailing edge behind the ClipRect) to
    // -_maxSwipe (open, translation 0). RTL flips the trailing edge to the left.
    final slide = (_maxSwipe + _offset) * (isRtl ? -1 : 1);
    // The drag wraps the action buttons too, so an open row can be swiped shut
    // from on top of them; a tap that never moves still reaches the button.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: widget.enabled ? _onPanStart : null,
      onHorizontalDragUpdate: widget.enabled ? _onPanUpdate : null,
      onHorizontalDragEnd: widget.enabled ? _onPanEnd : null,
      child: ClipRect(
        child: Stack(
          children: [
            // Foreground stays put and fully visible regardless of swipe state.
            widget.child,
            // Action row anchored at the trailing edge, translated in/out by
            // `slide`. Sits on top so the buttons cover (not displace) the
            // content.
            PositionedDirectional(
              top: 0,
              bottom: 0,
              end: 0,
              child: AnimatedContainer(
                duration: _dragging
                    ? Duration.zero
                    : const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                transform: Matrix4.translationValues(slide, 0, 0),
                child: Row(
                  children: [
                    for (final a in widget.actions)
                      _ActionButton(
                        action: a,
                        width: _actionWidth,
                        density: widget.density,
                        onTap: () {
                          close();
                          a.onPressed();
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The tint of each swipe action, shared with the onboarding pages that
/// illustrate them so the walkthrough shows the colours the list really uses.
abstract final class SwipeActionColors {
  static const view = Color(0xFF5CB3EC);
  static const move = Color(0xFFD9B441);
  static const copy = Color(0xFF7AAE8E);
  static const archive = Color(0xFF9B8AD9);
  static const tasks = Color(0xFF4FBFC4);
  static const delete = Color(0xFFEF7878);
}

class SwipeAction {
  final IconData icon;
  final String label;
  final Color tint;
  final Color background;
  final VoidCallback onPressed;

  const SwipeAction({
    required this.icon,
    required this.label,
    required this.tint,
    required this.background,
    required this.onPressed,
  });
}

class _ActionButton extends StatelessWidget {
  final SwipeAction action;
  final double width;
  final ChecklistDensity density;
  final VoidCallback onTap;

  const _ActionButton({
    required this.action,
    required this.width,
    required this.density,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: action.background,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                action.icon,
                color: action.tint,
                size: density.swipeIconSize,
              ),
              SizedBox(height: density.swipeLabelGap),
              Text(
                action.label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: action.tint,
                  fontSize: density.swipeFontSize,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
