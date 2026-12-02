import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:pantry/utils/form_factor.dart';
import 'package:pantry_core/utils/layout_breakpoints.dart';
import 'package:pantry/views/checklists/checklist_density.dart';
import 'package:pantry/widgets/context_menu.dart';

/// A row whose actions slide in from either edge on swipe, over a foreground
/// that stays put. Swiping toward the start reveals [endActions] at the
/// trailing edge; swiping toward the end reveals [startActions] at the leading
/// edge. A short swipe snaps open past a third of the actions' width; a swipe
/// most of the way across stretches the first action over the row and runs it
/// on release.
///
/// With a pointer the swipe gesture isn't reliably available (mice without
/// touchpads), so on a row wide enough to spare the room the actions render
/// permanently pinned at the trailing edge instead, with the content shrinking
/// to make room. Gated on [usesPointer] and [isNarrowListPane].
class SwipeRevealRow extends StatefulWidget {
  final Widget child;
  final List<SwipeAction> startActions;
  final List<SwipeAction> endActions;
  final bool enabled;

  /// Trims action-button width, icon size and label spacing so the swipe
  /// actions match the checklist's chosen visual density.
  final ChecklistDensity density;
  final VoidCallback? onOpened;

  /// Whether a pointer pins the actions at the row's end. Off where the row
  /// offers its actions some other way with a pointer, such as a ⋮, so a
  /// mouse drags it open like a finger does.
  final bool pinWithPointer;

  const SwipeRevealRow({
    super.key,
    required this.child,
    this.startActions = const [],
    this.endActions = const [],
    this.enabled = true,
    this.density = ChecklistDensity.normal,
    this.onOpened,
    this.pinWithPointer = true,
  });

  /// Overrides [usesPointer] for deciding whether the actions are pinned, so
  /// tests on a desktop host can reach the swipe layout.
  @visibleForTesting
  static bool? debugPinActions;

  @override
  State<SwipeRevealRow> createState() => SwipeRevealRowState();
}

class SwipeRevealRowState extends State<SwipeRevealRow>
    with SingleTickerProviderStateMixin {
  /// How far the row is swiped: negative reveals [SwipeRevealRow.endActions],
  /// positive [SwipeRevealRow.startActions]. Directional, so RTL needs no
  /// special casing past reading the drag.
  late final AnimationController _offset;
  double _width = 0;
  bool _armed = false;
  bool _dragging = false;
  Timer? _comeBack;

  @visibleForTesting
  double get offset => _offset.value;

  double get _actionWidth => widget.density.swipeActionWidth;

  double _sideWidth(List<SwipeAction> actions) => actions.length * _actionWidth;

  /// How far a swipe has to travel before the first action takes the row.
  double _fullSwipeAt(List<SwipeAction> actions) =>
      (_sideWidth(actions) + 56).clamp(_width * 0.6, double.infinity);

  List<SwipeAction> get _shownActions =>
      _offset.value < 0 ? widget.endActions : widget.startActions;

  @override
  void initState() {
    super.initState();
    _offset = AnimationController.unbounded(vsync: this);
  }

  @override
  void dispose() {
    _comeBack?.cancel();
    _offset.dispose();
    super.dispose();
  }

  void close() => _settle(0);

  void _settle(double to) {
    _armed = false;
    _offset.animateTo(
      to,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }

  void _onDragUpdate(DragUpdateDetails d) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final delta = isRtl ? -d.delta.dx : d.delta.dx;
    final next = (_offset.value + delta).clamp(
      widget.endActions.isEmpty ? 0.0 : -_width,
      widget.startActions.isEmpty ? 0.0 : _width,
    );
    _offset.value = next;
    final actions = _shownActions;
    final armed = actions.isNotEmpty && next.abs() >= _fullSwipeAt(actions);
    if (armed != _armed) {
      _armed = armed;
      HapticFeedback.selectionClick();
      setState(() {});
    }
  }

  /// Whether the row's content travels with the swipe rather than staying
  /// put under the actions: when the side leads with an action that takes the
  /// row away or checks it off, the row reads as being pushed along by it.
  bool get _rowFollows {
    final actions = _shownActions;
    return _offset.value != 0 && actions.isNotEmpty && actions.first.carriesRow;
  }

  void _onDragEnd(DragEndDetails d) {
    final actions = _shownActions;
    final travelled = _offset.value.abs();
    if (_armed) {
      final first = actions.first;
      if (!first.carriesRow) {
        close();
        first.run();
        return;
      }
      // The row leaves the way it was pushed, then the action runs. Whatever
      // keeps the row on screen afterwards (a cancelled confirmation, an item
      // that stays where it was) brings it back in.
      _offset
          .animateTo(
            _width * _offset.value.sign,
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeIn,
          )
          .whenCompleteOrCancel(() {
            first.run();
            _comeBack?.cancel();
            _comeBack = Timer(const Duration(milliseconds: 400), () {
              if (mounted && !_dragging) close();
            });
          });
      return;
    }
    final open = actions.isNotEmpty && travelled > _sideWidth(actions) / 3;
    _settle(open ? _sideWidth(actions) * _offset.value.sign : 0);
    if (open) widget.onOpened?.call();
  }

  @override
  Widget build(BuildContext context) {
    final pointer =
        widget.pinWithPointer &&
        (SwipeRevealRow.debugPinActions ?? usesPointer(context));
    return LayoutBuilder(
      builder: (context, constraints) {
        _width = constraints.maxWidth;
        // A narrow row can't spare the room the pinned actions take, so it
        // keeps the swipe, which a mouse can still drag open.
        return pointer && !isNarrowListPane(constraints.maxWidth)
            ? _buildPinned()
            : _buildSwipeable();
      },
    );
  }

  Widget _buildPinned() {
    final actions = [...widget.startActions, ...widget.endActions];
    // Always-visible actions (no clip, slide, or gesture). The content alone
    // sizes the row, leaving room for the actions, which are pinned over
    // that room at the row's full height. An IntrinsicHeight would do the
    // same, but rows that lay themselves out from their width through a
    // LayoutBuilder can't report an intrinsic height.
    return Stack(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(end: _sideWidth(actions)),
          child: widget.child,
        ),
        PositionedDirectional(
          top: 0,
          bottom: 0,
          end: 0,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final a in actions)
                SizedBox(
                  width: _actionWidth,
                  child: _ActionButton(
                    action: a,
                    density: widget.density,
                    onTap: a.run,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSwipeable() {
    // The drag wraps the action buttons too, so an open row can be swiped shut
    // from on top of them; a tap that never moves still reaches the button.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: widget.enabled
          ? (_) {
              _dragging = true;
              _offset.stop();
            }
          : null,
      onHorizontalDragUpdate: widget.enabled ? _onDragUpdate : null,
      onHorizontalDragEnd: widget.enabled
          ? (d) {
              _dragging = false;
              _onDragEnd(d);
            }
          : null,
      child: ClipRect(
        child: Stack(
          children: [
            // The foreground stays put under the actions, unless the side's
            // first action takes the row with it (see [_rowFollows]).
            AnimatedBuilder(
              animation: _offset,
              builder: (context, child) {
                if (!_rowFollows) return child!;
                final isRtl = Directionality.of(context) == TextDirection.rtl;
                final dx = isRtl ? -_offset.value : _offset.value;
                return Transform.translate(offset: Offset(dx, 0), child: child);
              },
              child: widget.child,
            ),
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _offset,
                builder: (context, _) => _revealed(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The strip of actions the swipe has uncovered, on the side it came from.
  Widget _revealed() {
    final value = _offset.value;
    if (value == 0) return const SizedBox.shrink();
    final fromEnd = value < 0;
    final actions = fromEnd ? widget.endActions : widget.startActions;
    if (actions.isEmpty) return const SizedBox.shrink();
    final revealed = value.abs();
    final sideWidth = _sideWidth(actions);
    // Short of the full set, the buttons slide in at their own width from the
    // edge; past it they share the strip, and once a full swipe is armed the
    // first one takes all of it.
    final buttons = Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, a) in actions.indexed)
          if (!_armed || i == 0)
            Expanded(
              child: _ActionButton(
                action: a,
                density: widget.density,
                armed: _armed,
                onTap: () {
                  close();
                  a.run();
                },
              ),
            ),
      ],
    );
    return Align(
      alignment: fromEnd
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: SizedBox(
        width: revealed,
        child: ClipRect(
          child: OverflowBox(
            alignment: fromEnd
                ? AlignmentDirectional.centerStart
                : AlignmentDirectional.centerEnd,
            minWidth: revealed < sideWidth ? sideWidth : revealed,
            maxWidth: revealed < sideWidth ? sideWidth : revealed,
            child: buttons,
          ),
        ),
      ),
    );
  }
}

class SwipeAction {
  final IconData icon;
  final String label;
  final Color tint;
  final Color background;
  final VoidCallback? onPressed;

  /// Set on a "More" action: tapping it opens these as a menu under it.
  final List<ContextMenuAction> Function()? menu;

  /// Running it takes the row away or checks it off. Leading a side, it makes
  /// the row slide along with the swipe instead of the actions covering it.
  final bool carriesRow;

  const SwipeAction({
    required this.icon,
    required this.label,
    required this.tint,
    required this.background,
    required VoidCallback this.onPressed,
    this.carriesRow = false,
  }) : menu = null;

  const SwipeAction.more({
    required this.label,
    required this.tint,
    required this.background,
    required List<ContextMenuAction> Function() this.menu,
  }) : icon = Icons.more_horiz,
       onPressed = null,
       carriesRow = false;

  void run() => onPressed?.call();
}

class _ActionButton extends StatelessWidget {
  final SwipeAction action;
  final ChecklistDensity density;
  final VoidCallback onTap;

  /// A full swipe will run this action on release: it fills with its own
  /// colour, so the row reads as committed rather than merely open.
  final bool armed;

  const _ActionButton({
    required this.action,
    required this.density,
    required this.onTap,
    this.armed = false,
  });

  static const _change = Duration(milliseconds: 140);

  @override
  Widget build(BuildContext context) {
    final menu = action.menu;
    final ink = armed
        ? (ThemeData.estimateBrightnessForColor(action.tint) == Brightness.dark
              ? Colors.white
              : Colors.black)
        : action.tint;
    return TweenAnimationBuilder<Color?>(
      duration: _change,
      tween: ColorTween(end: armed ? action.tint : action.background),
      builder: (context, fill, child) => Material(color: fill, child: child),
      child: InkWell(
        onTap: menu == null
            ? onTap
            : () => showContextMenuBelow(context, menu()),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              duration: _change,
              scale: armed ? 1.25 : 1,
              child: Icon(action.icon, color: ink, size: density.swipeIconSize),
            ),
            SizedBox(height: density.swipeLabelGap),
            AnimatedDefaultTextStyle(
              duration: _change,
              style: TextStyle(
                color: ink,
                fontSize: density.swipeFontSize,
                fontWeight: FontWeight.w700,
              ),
              child: Text(
                action.label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.fade,
                softWrap: false,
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
