import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Refreshes the screen [child] draws on Cmd+R, Ctrl+R or F5, and nothing
/// else on the way: a screen behind it, or a dialog above it, stays as it was.
///
/// Listens to the keyboard itself rather than through focus, so the keys work
/// with nothing focused, without taking focus from a field that autofocuses.
class RefreshShortcuts extends StatefulWidget {
  final VoidCallback? onRefresh;
  final Widget child;

  const RefreshShortcuts({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  static bool _isRefreshKey(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.f5) return true;
    if (key != LogicalKeyboardKey.keyR) return false;
    final keyboard = HardwareKeyboard.instance;
    return (keyboard.isMetaPressed || keyboard.isControlPressed) &&
        !keyboard.isShiftPressed &&
        !keyboard.isAltPressed;
  }

  @override
  State<RefreshShortcuts> createState() => _RefreshShortcutsState();
}

class _RefreshShortcutsState extends State<RefreshShortcuts> {
  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  bool _onKey(KeyEvent event) {
    final refresh = widget.onRefresh;
    if (refresh == null || !RefreshShortcuts._isRefreshKey(event)) return false;
    if (ModalRoute.of(context)?.isCurrent == false) return false;
    refresh();
    return true;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
