import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry_core/utils/platform_info.dart';

void main() {
  final input = InputKindService.instance;
  tearDown(() => input.debugForced = null);

  test('pretending to use touch switches back when turned off', () {
    final own = PlatformInfo.isDesktopHost
        ? InputKind.pointer
        : InputKind.touch;
    final other = own == InputKind.pointer
        ? InputKind.touch
        : InputKind.pointer;

    input.debugForced = other;
    expect(input.value, other);

    input.debugForced = null;
    expect(input.value, own);
  });
}
