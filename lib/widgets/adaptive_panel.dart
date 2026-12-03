import 'package:material_ui/material_ui.dart';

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
    return showTopSheet<T>(
      anchorContext,
      builder: (context) => SingleChildScrollView(child: builder(context)),
    );
  }
  return showModalBottomSheet<T>(
    context: anchorContext,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) =>
        SafeArea(child: SingleChildScrollView(child: builder(context))),
  );
}

/// Opens what [builder] makes where nothing anchors it, such as a form or a
/// choice that follows another screen closing: a bottom sheet on a narrow
/// touch screen, within the thumb's reach and above the keyboard, and a
/// dialog with a pointer or on a wide window, where a sheet spanning the
/// window's foot reads as out of place.
Future<T?> showSheetOrDialog<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  double maxWidth = 480,
  double? maxHeight,
}) {
  if (usesPointer(context) || isWideWindow(context)) {
    return showDialog<T>(
      context: context,
      builder: (context) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: maxWidth,
            maxHeight: maxHeight ?? double.infinity,
          ),
          child: Builder(builder: builder),
        ),
      ),
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsetsDirectional.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.85,
        ),
        child: Builder(builder: builder),
      ),
    ),
  );
}

bool _inTopHalf(BuildContext context) {
  final box = context.findRenderObject() as RenderBox?;
  if (box == null || !box.attached) return true;
  final centre = box.localToGlobal(box.size.center(Offset.zero));
  return centre.dy < MediaQuery.sizeOf(context).height / 2;
}
