import 'package:material_ui/material_ui.dart';

/// How long things along the bottom edge take to move in and out. Matches the
/// floating nav's own slide, so a bar arriving and the nav leaving travel
/// together. Nothing moves when the system asks for reduced motion.
Duration bottomEdgeMotion(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : const Duration(milliseconds: 240);

/// The bar holding the bottom edge (a search bar, a selection bar, or
/// nothing), sliding the outgoing one down and the incoming one up so they
/// never pop. Give each kind of bar its own key, so a swap between two bars
/// animates rather than updating one in place.
class BottomEdgeSwitcher extends StatelessWidget {
  final Widget? child;

  const BottomEdgeSwitcher({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: bottomEdgeMotion(context),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      // Stacked from the bottom, so the outgoing bar sinks while the incoming
      // one rises over the same strip.
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.bottomCenter,
        children: [...previous, ?current],
      ),
      transitionBuilder: (child, animation) => SlideTransition(
        position: Tween(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(animation),
        child: FadeTransition(opacity: animation, child: child),
      ),
      child: child ?? const SizedBox.shrink(key: ValueKey('bottom-edge-empty')),
    );
  }
}
