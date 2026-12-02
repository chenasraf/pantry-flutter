import 'package:flutter/material.dart';

import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/widgets/overflow_grid.dart';
import 'package:pantry/widgets/top_sheet.dart';

/// Opens what [builder] makes from the control at [anchorContext], where the
/// hand already is: a popover hanging from the control with a pointer or on a
/// wide window, and on a narrow touch screen a sheet from the nearer edge, so
/// a button at the top unfolds its choices at the top rather than sending the
/// thumb to the bottom. Resolves to what the panel is closed with.
Future<T?> showAdaptivePanel<T>(
  BuildContext anchorContext, {
  required WidgetBuilder builder,
  double popoverWidth = 280,
}) {
  if (usesPointer(anchorContext) || isWideWindow(anchorContext)) {
    return showAnchoredPopover<T>(
      anchorContext,
      width: popoverWidth,
      builder: builder,
    );
  }
  if (_inTopHalf(anchorContext)) {
    return showTopSheet<T>(anchorContext, builder: builder);
  }
  return showModalBottomSheet<T>(
    context: anchorContext,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) =>
        SafeArea(child: SingleChildScrollView(child: builder(context))),
  );
}

bool _inTopHalf(BuildContext context) {
  final box = context.findRenderObject() as RenderBox?;
  if (box == null || !box.attached) return true;
  final centre = box.localToGlobal(box.size.center(Offset.zero));
  return centre.dy < MediaQuery.sizeOf(context).height / 2;
}
