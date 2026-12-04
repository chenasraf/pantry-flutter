import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

import 'package:pantry_core/utils/platform_info.dart';

/// Windows at least this wide get the roomy layout: a side rail, a settings
/// sidebar, dialogs and anchored popovers. Narrower ones get the bottom nav,
/// full pages and sheets.
const double kWideWindowWidth = 720;

bool isWideWidth(double width) => width >= kWideWindowWidth;

/// Layout follows the window, not the platform, so a tablet, a resized desktop
/// window and a browser tab of the same width all get the same screens.
bool isWideWindow(BuildContext context) =>
    isWideWidth(MediaQuery.sizeOf(context).width);

enum InputKind { pointer, touch }

/// The kind of input the user last reached for. Interaction follows it rather
/// than the platform: a tablet with a trackpad gets hover and right-click, a
/// touchscreen laptop gets swipe and long-press.
class InputKindService extends ValueNotifier<InputKind> {
  InputKindService._() : super(_platformDefault);

  static InputKind get _platformDefault =>
      PlatformInfo.isDesktopHost ? InputKind.pointer : InputKind.touch;
  static final InputKindService instance = InputKindService._();

  bool get isPointer => value == InputKind.pointer;

  bool _attached = false;
  InputKind? _debugForced;
  InputKind? get debugForced => _debugForced;

  /// Pins the input kind regardless of what the user touches, so the touch
  /// layout can be checked from a desktop build. Null goes back to the
  /// platform's own kind and follows the user again.
  set debugForced(InputKind? kind) {
    _debugForced = kind;
    value = kind ?? _platformDefault;
  }

  void attach() {
    if (_attached) return;
    _attached = true;
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
  }

  void _onPointer(PointerEvent event) {
    if (_debugForced != null) return;
    // Switching rebuilds rows into a different shape, and a gesture already
    // under way would lose the widgets tracking it. A mouse announces itself
    // with a hover before it clicks; a finger has no such signal, so touch
    // takes over once the first touch has finished rather than as it lands.
    final kind = switch (event.kind) {
      PointerDeviceKind.mouse || PointerDeviceKind.trackpad
          when event is PointerHoverEvent ||
              event is PointerPanZoomStartEvent ||
              event is PointerSignalEvent =>
        InputKind.pointer,
      PointerDeviceKind.touch ||
      PointerDeviceKind.stylus ||
      PointerDeviceKind.invertedStylus
          when event is PointerUpEvent || event is PointerCancelEvent =>
        InputKind.touch,
      _ => null,
    };
    if (kind != null) value = kind;
  }
}

/// Rebuilds its subtree when the input kind changes, for [usesPointer].
class InputKindScope extends InheritedNotifier<InputKindService> {
  InputKindScope({super.key, required super.child})
    : super(notifier: InputKindService.instance);
}

/// Whether interaction should assume a pointer (hover, right-click, buttons in
/// place of gestures) rather than touch. Rebuilds the caller when the user
/// switches between the two.
bool usesPointer(BuildContext context) {
  context.dependOnInheritedWidgetOfExactType<InputKindScope>();
  return InputKindService.instance.isPointer;
}
