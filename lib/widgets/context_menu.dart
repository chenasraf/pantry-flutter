import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/views/onboarding/app_tour.dart';

/// One entry of a row's or tile's menu.
class ContextMenuAction {
  final IconData icon;
  final String label;
  final VoidCallback onSelected;

  /// Drawn in the error colour, for actions that remove something.
  final bool destructive;

  const ContextMenuAction({
    required this.icon,
    required this.label,
    required this.onSelected,
    this.destructive = false,
  });
}

/// Opens [actions] at [position], a global offset such as where a finger or
/// pointer came down, and runs the one picked after the menu has closed.
Future<void> showContextMenu(
  BuildContext context, {
  required Offset position,
  required List<ContextMenuAction> actions,
}) {
  return _show(context, Rect.fromPoints(position, position), actions);
}

/// Opens [actions] under the widget [anchorContext] belongs to, such as a ⋮
/// button.
Future<void> showContextMenuBelow(
  BuildContext anchorContext,
  List<ContextMenuAction> actions,
) {
  final box = anchorContext.findRenderObject() as RenderBox?;
  if (box == null || !box.attached) return Future.value();
  final topLeft = box.localToGlobal(Offset.zero);
  final bottom = topLeft.dy + box.size.height;
  return _show(
    anchorContext,
    Rect.fromLTRB(topLeft.dx, bottom, topLeft.dx + box.size.width, bottom),
    actions,
  );
}

Future<void> _show(
  BuildContext context,
  Rect globalAnchor,
  List<ContextMenuAction> actions,
) async {
  if (actions.isEmpty) return;
  AppTour.instance.reached(TourStep.rowMenu);
  final overlay =
      Navigator.of(context).overlay?.context.findRenderObject() as RenderBox?;
  if (overlay == null) return;
  final anchor = Rect.fromPoints(
    overlay.globalToLocal(globalAnchor.topLeft),
    overlay.globalToLocal(globalAnchor.bottomRight),
  );
  final error = Theme.of(context).colorScheme.error;
  final picked = await showMenu<int>(
    context: context,
    position: RelativeRect.fromRect(anchor, Offset.zero & overlay.size),
    items: [
      for (var i = 0; i < actions.length; i++)
        PopupMenuItem<int>(
          value: i,
          child: Row(
            children: [
              Icon(
                actions[i].icon,
                size: 20,
                color: actions[i].destructive ? error : null,
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  actions[i].label,
                  style: actions[i].destructive
                      ? TextStyle(color: error)
                      : null,
                ),
              ),
            ],
          ),
        ),
    ],
  );
  if (picked != null) actions[picked].onSelected();
}

/// A tap or long-press the user has set to do something other than open the
/// menu, given a context that is still mounted and where the finger came down.
typedef GestureAction = void Function(BuildContext context, Offset position);

/// The [GestureAction] for one of the `gestureChoices` a tile's setting holds:
/// [actions] for 'menu', a no-op for 'none', and [others] for the rest. A
/// choice [others] can't serve (an edit the user has no rights to) falls back
/// to [fallback].
GestureAction gestureActionFor(
  String choice, {
  required List<ContextMenuAction> Function() actions,
  required Map<String, GestureAction> others,
  required GestureAction fallback,
}) => switch (choice) {
  'menu' => (context, position) => showContextMenu(
    context,
    position: position,
    actions: actions(),
  ),
  'none' => (_, _) {},
  _ => others[choice] ?? fallback,
};

/// Opens a row's or tile's menu on right-click, and on long-press unless
/// [longPress] is off, which it is where a long-press does something else.
/// [onLongPress] takes the long-press's place where the user set it to do
/// something other than open the menu.
class ContextMenuArea extends StatelessWidget {
  final List<ContextMenuAction> Function() actions;
  final bool longPress;
  final GestureAction? onLongPress;
  final Widget child;

  const ContextMenuArea({
    super.key,
    required this.actions,
    this.longPress = true,
    this.onLongPress,
    required this.child,
  });

  void _open(BuildContext context, Offset position) {
    showContextMenu(context, position: position, actions: actions());
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onSecondaryTapUp: (d) => _open(context, d.globalPosition),
      onLongPressStart: longPress
          ? (d) {
              Feedback.forLongPress(context);
              (onLongPress ?? _open)(context, d.globalPosition);
            }
          : null,
      child: child,
    );
  }
}

/// The ⋮ that opens the same menu as a long-press or right-click.
class ContextMenuButton extends StatelessWidget {
  final List<ContextMenuAction> Function() actions;
  final Color? color;
  final double size;
  final List<Shadow>? shadows;
  final EdgeInsetsGeometry padding;

  const ContextMenuButton({
    super.key,
    required this.actions,
    this.color,
    this.size = 20,
    this.shadows,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: m.common.more,
      icon: Icon(Icons.more_vert, size: size, color: color, shadows: shadows),
      padding: padding,
      constraints: const BoxConstraints(),
      onPressed: () => showContextMenuBelow(context, actions()),
    );
  }
}

/// A tile a long-press lifts for dragging. Put back down where it was picked
/// up, it opens its menu instead (or runs [onHeld]), so a long-press means the
/// same here as on tiles that can't be moved. A right-click opens the menu as
/// well.
class DraggableWithMenu<T extends Object> extends StatefulWidget {
  final T data;
  final Widget feedback;
  final List<ContextMenuAction> Function() actions;

  /// What putting the tile back down does where the user set long-press to
  /// something other than the menu.
  final GestureAction? onHeld;
  final VoidCallback onDragStarted;

  /// The tile was dragged somewhere and let go, wherever it landed: the order
  /// it was dragged into is the one to keep.
  final VoidCallback onDragEnd;

  /// The tile was put back down where it was picked up.
  final VoidCallback onDragCanceled;
  final Widget child;

  const DraggableWithMenu({
    super.key,
    required this.data,
    required this.feedback,
    required this.actions,
    this.onHeld,
    required this.onDragStarted,
    required this.onDragEnd,
    required this.onDragCanceled,
    required this.child,
  });

  @override
  State<DraggableWithMenu<T>> createState() => _DraggableWithMenuState<T>();
}

class _DraggableWithMenuState<T extends Object>
    extends State<DraggableWithMenu<T>> {
  Offset _down = Offset.zero;
  Offset _origin = Offset.zero;
  BuildContext? _menuContext;

  // Screens swap a lifted tile for a placeholder, which unmounts this state
  // mid-drag; the draggable then skips its mounted-only callbacks (onDragEnd,
  // onDragUpdate). So the drop is read from the two that always run, the move
  // is measured from where the drop lands, and the menu opens from the
  // overlay rather than this tile's context.
  void _started() {
    final box = context.findRenderObject() as RenderBox?;
    _origin = box?.localToGlobal(Offset.zero) ?? Offset.zero;
    _menuContext = Navigator.of(context).overlay?.context;
    widget.onDragStarted();
  }

  // A drop mostly lands on the placeholder, which no target accepts, so a
  // drop nobody took still ends a real move when the tile travelled.
  void _canceled(Offset dropped) {
    if ((dropped - _origin).distance > kTouchSlop) {
      widget.onDragEnd();
      return;
    }
    widget.onDragCanceled();
    final menuContext = _menuContext;
    if (menuContext == null || !menuContext.mounted) return;
    if (widget.onHeld case final held?) {
      held(menuContext, _down);
      return;
    }
    showContextMenu(menuContext, position: _down, actions: widget.actions());
  }

  @override
  Widget build(BuildContext context) {
    return ContextMenuArea(
      actions: widget.actions,
      longPress: false,
      child: Listener(
        onPointerDown: (e) => _down = e.position,
        child: LongPressDraggable<T>(
          data: widget.data,
          feedback: widget.feedback,
          onDragStarted: _started,
          onDragCompleted: widget.onDragEnd,
          onDraggableCanceled: (_, offset) => _canceled(offset),
          child: widget.child,
        ),
      ),
    );
  }
}
