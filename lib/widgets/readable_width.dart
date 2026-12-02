import 'package:flutter/widgets.dart';

/// How wide a page of rows grows before a wide window centres it instead.
const double kReadableWidth = 720;

/// Centres [child] at no more than [kReadableWidth], so rows of a list stay
/// short enough to read across on a wide window. Narrower windows are
/// unaffected.
class ReadableWidth extends StatelessWidget {
  final Widget child;

  const ReadableWidth({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: kReadableWidth),
        child: child,
      ),
    );
  }
}
