import 'package:material_ui/material_ui.dart';

/// A count of unread notifications, as a small pill in the error color.
class UnreadBadge extends StatelessWidget {
  final int count;

  /// A ring around the pill, to set it off from what it sits on.
  final Color? ringColor;

  const UnreadBadge({super.key, required this.count, this.ringColor});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ring = ringColor;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: cs.error,
        borderRadius: BorderRadius.circular(10),
        border: ring == null ? null : Border.all(color: ring, width: 1.5),
      ),
      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
      child: Text(
        count > 99 ? '99+' : '$count',
        style: TextStyle(
          color: cs.onError,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
