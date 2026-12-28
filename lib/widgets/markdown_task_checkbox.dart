import 'package:material_ui/material_ui.dart';

/// A markdown task-list checkbox, centred on the first line of its item.
///
/// The markdown renderer lines a list item's marker up with its text on a
/// shared baseline, and a bare icon's baseline is the foot of its glyph, which
/// lifts the box above the text beside it. Set in a line of the item's own
/// [style], the icon takes that text's baseline and sits in the middle of it.
class MarkdownTaskCheckbox extends StatelessWidget {
  final bool checked;
  final TextStyle? style;
  final Color? color;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const MarkdownTaskCheckbox({
    super.key,
    required this.checked,
    required this.style,
    this.color,
    this.padding = EdgeInsetsDirectional.zero,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final onTap = this.onTap;
    return Text.rich(
      WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: Padding(
          padding: padding,
          child: TaskCheckbox(
            checked: checked,
            color: color,
            onChanged: onTap == null ? null : (_) => onTap(),
          ),
        ),
      ),
      style: style,
    );
  }
}

/// A standard Material checkbox sized to sit in a line of body text, for task
/// lists in both the markdown views and the editor.
///
/// With [onChanged] null it keeps its enabled look but ignores taps: a
/// disabled checkbox greys out, which would read as "can't be done" rather
/// than "not editable here".
class TaskCheckbox extends StatelessWidget {
  final bool checked;

  /// Border and fill color, for content drawn on a colored note background.
  /// Null uses the theme's checkbox colors.
  final Color? color;
  final ValueChanged<bool>? onChanged;

  const TaskCheckbox({
    super.key,
    required this.checked,
    this.color,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final color = this.color;
    final onChanged = this.onChanged;
    final checkbox = Checkbox(
      value: checked,
      onChanged: (value) => onChanged?.call(value ?? false),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      activeColor: color,
      checkColor: color == null
          ? null
          : ThemeData.estimateBrightnessForColor(color) == Brightness.dark
          ? Colors.white
          : Colors.black,
      side: color == null ? null : BorderSide(color: color, width: 2),
    );
    return SizedBox.square(
      dimension: 22,
      child: onChanged == null ? IgnorePointer(child: checkbox) : checkbox,
    );
  }
}

/// Which task line the [built]-th call of a markdown `checkboxBuilder` renders,
/// given [buildOrder] from `taskLinesInBuildOrder`.
///
/// The markdown widgets re-parse on their own whenever their dependencies
/// change (a route transition does so several times), and each parse builds
/// every checkbox again through the same builder closure, so a count kept
/// across calls runs on past the last line. Every parse builds each checkbox
/// once, in the same order, which makes the count's remainder the position
/// within the current parse.
int? taskLineForBuiltCheckbox(int built, List<int> buildOrder) =>
    buildOrder.isEmpty ? null : buildOrder[built % buildOrder.length];
