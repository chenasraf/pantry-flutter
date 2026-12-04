import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/views/checklists/checklist_density.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'package:pantry/views/onboarding/app_tour.dart';

/// A row whose actions slide in from either edge on swipe, over a foreground
/// that stays put. Swiping toward the start reveals [endActions] at the
/// trailing edge; swiping toward the end reveals [startActions] at the leading
/// edge. A short swipe snaps open past a third of the actions' width; a swipe
/// most of the way across stretches the first action over the row and runs it
/// on release.
///
/// With a pointer the swipe gesture isn't reliably available (mice without
/// touchpads), so the same actions appear instead as a small toolbar at the
/// row's top-end corner while the pointer is over the row. It straddles the
/// row's top edge, clear of the checkbox, steppers and avatar along the row's
/// middle, and draws in the overlay so a clipped card can't cut it off.
class SwipeRevealRow extends StatefulWidget {
  final Widget child;
  final List<SwipeAction> startActions;
  final List<SwipeAction> endActions;
  final bool enabled;

  /// Trims action-button width, icon size and label spacing so the swipe
  /// actions match the checklist's chosen visual density.
  final ChecklistDensity density;
  final VoidCallback? onOpened;

  /// Whether a pointer gets the hover toolbar. Off where the row offers its
  /// actions some other way with a pointer, such as a ⋮, so a mouse drags it
  /// open like a finger does.
  final bool hoverWithPointer;

  const SwipeRevealRow({
    super.key,
    required this.child,
    this.startActions = const [],
    this.endActions = const [],
    this.enabled = true,
    this.density = ChecklistDensity.normal,
    this.onOpened,
    this.hoverWithPointer = true,
  });

  /// Overrides [usesPointer] for deciding between the hover toolbar and the
  /// swipe, so tests on a desktop host can reach either.
  @visibleForTesting
  static bool? debugUsesPointer;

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
    if (_hovered == this) _hovered = null;
    _hideToolbar?.cancel();
    _comeBack?.cancel();
    _offset.dispose();
    super.dispose();
  }

  void close() => _settle(0);

  /// Holds the row where a drag to [value] would leave it, armed for a full
  /// swipe past the same point unless [arm] is off, without running anything.
  /// Lets the swipe onboarding page play the gesture on a real row. Positive
  /// reveals [SwipeRevealRow.startActions].
  void showSwipeAt(double value, {bool arm = true}) {
    _offset.value = value;
    final actions = _shownActions;
    final armed =
        arm && actions.isNotEmpty && value.abs() >= _fullSwipeAt(actions);
    if (armed != _armed) setState(() => _armed = armed);
  }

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
      _reportSwipe();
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
    if (open) {
      widget.onOpened?.call();
      _reportSwipe();
    }
  }

  void _reportSwipe() {
    AppTour.instance.reached(TourStep.rowActions);
    AppTour.instance.reached(
      _offset.value < 0 ? TourStep.tripDrop : TourStep.tripCheck,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pointer =
        widget.hoverWithPointer &&
        (SwipeRevealRow.debugUsesPointer ?? usesPointer(context));
    if (pointer) return _buildHover();
    return LayoutBuilder(
      builder: (context, constraints) {
        _width = constraints.maxWidth;
        return _buildSwipeable();
      },
    );
  }

  final _toolbar = OverlayPortalController();
  bool _overRow = false;
  bool _overToolbar = false;
  Timer? _hideToolbar;
  bool _menuOpen = false;

  /// The one row showing its toolbar. A row taking the pointer puts the last
  /// one's away at once, so a quick sweep down the list never leaves a trail.
  static SwipeRevealRowState? _hovered;

  void _hideToolbarNow() {
    _hideToolbar?.cancel();
    _overRow = false;
    _overToolbar = false;
    _menuOpen = false;
    _toolbar.hide();
    if (_hovered == this) _hovered = null;
  }

  /// The toolbar sits half outside the row, so moving onto it leaves the row
  /// first: the brief delay keeps it up for that trip.
  void _hover({bool? row, bool? toolbar, bool? menu}) {
    _overRow = row ?? _overRow;
    _overToolbar = toolbar ?? _overToolbar;
    _menuOpen = menu ?? _menuOpen;
    _hideToolbar?.cancel();
    if (_overRow || _overToolbar || _menuOpen) {
      if (_hovered != this) _hovered?._hideToolbarNow();
      _hovered = this;
      _toolbar.show();
      // Long enough to take in what came up before the tour moves on.
      AppTour.instance.reached(
        TourStep.rowActions,
        settle: const Duration(milliseconds: 1500),
      );
      return;
    }
    _hideToolbar = Timer(const Duration(milliseconds: 120), () {
      if (mounted && !_overRow && !_overToolbar && !_menuOpen) {
        _hideToolbarNow();
      }
    });
  }

  Widget _buildHover() {
    final actions = [
      for (final action in [...widget.startActions, ...widget.endActions])
        if (!action.swipeOnly) action,
    ];
    if (actions.isEmpty) return widget.child;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return MouseRegion(
      onEnter: (_) => _hover(row: true),
      onExit: (_) => _hover(row: false),
      child: OverlayPortal.overlayChildLayoutBuilder(
        controller: _toolbar,
        overlayChildBuilder: (context, info) => CustomSingleChildLayout(
          delegate: _ToolbarPlacement(
            corner: MatrixUtils.transformPoint(
              info.childPaintTransform,
              Offset(rtl ? 0 : info.childSize.width, 0),
            ),
            rtl: rtl,
          ),
          child: MouseRegion(
            onEnter: (_) => _hover(toolbar: true),
            onExit: (_) => _hover(toolbar: false),
            child: _HoverToolbar(
              actions: actions,
              onMenuOpen: (open) {
                if (mounted) _hover(menu: open);
              },
            ),
          ),
        ),
        child: widget.child,
      ),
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

  /// Left out of the hover toolbar, where the row already offers it in plain
  /// sight with a pointer, such as a checkbox.
  final bool swipeOnly;

  const SwipeAction({
    required this.icon,
    required this.label,
    required this.tint,
    required this.background,
    required VoidCallback this.onPressed,
    this.carriesRow = false,
    this.swipeOnly = false,
  }) : menu = null;

  const SwipeAction.more({
    required this.label,
    required this.tint,
    required this.background,
    required List<ContextMenuAction> Function() this.menu,
  }) : icon = Icons.more_horiz,
       onPressed = null,
       carriesRow = false,
       swipeOnly = false;

  void run() => onPressed?.call();
}

/// Centres the hover toolbar on the row's top edge, its end just inside the
/// row's end.
class _ToolbarPlacement extends SingleChildLayoutDelegate {
  final Offset corner;
  final bool rtl;

  const _ToolbarPlacement({required this.corner, required this.rtl});

  static const _inset = 8.0;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final x = rtl ? corner.dx + _inset : corner.dx - _inset - childSize.width;
    return Offset(
      x.clamp(0, size.width - childSize.width),
      (corner.dy - childSize.height / 2).clamp(
        0,
        size.height - childSize.height,
      ),
    );
  }

  @override
  bool shouldRelayout(_ToolbarPlacement old) =>
      old.corner != corner || old.rtl != rtl;
}

class _HoverToolbar extends StatelessWidget {
  final List<SwipeAction> actions;

  /// Told when the ⋮ menu opens and closes, so the toolbar it hangs from
  /// stays put while it's open.
  final ValueChanged<bool> onMenuOpen;

  const _HoverToolbar({required this.actions, required this.onMenuOpen});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.surfaceContainerHigh,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: cs.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final a in actions)
              Builder(
                builder: (context) => IconButton(
                  tooltip: a.label,
                  visualDensity: VisualDensity.compact,
                  iconSize: 18,
                  icon: Icon(
                    a.menu == null ? a.icon : Icons.more_vert,
                    color: a.menu == null ? a.tint : cs.onSurfaceVariant,
                  ),
                  onPressed: () async {
                    final menu = a.menu;
                    if (menu == null) {
                      a.run();
                      return;
                    }
                    onMenuOpen(true);
                    await showContextMenuBelow(context, menu());
                    onMenuOpen(false);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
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
