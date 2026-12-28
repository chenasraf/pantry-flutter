import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

/// Space above and below a heading, as fractions of its font size, so a
/// heading sits closer to the section it introduces than to the one before it.
/// Shared with the editor, so a heading is spaced the same while editing.
const headingSpaceAbove = 0.6;
const headingSpaceBelow = 0.2;

EdgeInsets _headingPadding(TextStyle? style) {
  final size = style?.fontSize ?? 16;
  return EdgeInsets.only(
    top: size * headingSpaceAbove,
    bottom: size * headingSpaceBelow,
  );
}

extension MarkdownHeadingSpacing on MarkdownStyleSheet {
  MarkdownStyleSheet withHeadingSpacing() => copyWith(
    h1Padding: _headingPadding(h1),
    h2Padding: _headingPadding(h2),
    h3Padding: _headingPadding(h3),
    h4Padding: _headingPadding(h4),
    h5Padding: _headingPadding(h5),
    h6Padding: _headingPadding(h6),
  );
}

/// Drops the heading padding at the very top and bottom of the rendered
/// document, where it would only push the content away from its container.
/// Top-level [Padding] children come only from heading and paragraph padding.
List<Widget> _trimOuterPadding(List<Widget>? children) {
  if (children == null || children.isEmpty) return children ?? const [];
  final out = [...children];
  EdgeInsets? padding(Widget w) =>
      w is Padding && w.padding is EdgeInsets ? w.padding as EdgeInsets : null;

  final first = padding(out.first);
  if (first != null) {
    out.first = Padding(
      padding: first.copyWith(top: 0),
      child: (out.first as Padding).child,
    );
  }
  final last = padding(out.last);
  if (last != null) {
    out.last = Padding(
      padding: last.copyWith(bottom: 0),
      child: (out.last as Padding).child,
    );
  }
  return out;
}

/// A [Markdown] whose headings are spaced apart from the surrounding text.
class SpacedMarkdown extends Markdown {
  SpacedMarkdown({
    super.key,
    required super.data,
    required MarkdownStyleSheet styleSheet,
    super.padding,
    super.shrinkWrap,
    super.physics,
    super.selectable,
    super.softLineBreak,
    super.onTapLink,
    super.checkboxBuilder,
  }) : super(styleSheet: styleSheet.withHeadingSpacing());

  @override
  Widget build(BuildContext context, List<Widget>? children) =>
      super.build(context, _trimOuterPadding(children));
}

/// A [MarkdownBody] whose headings are spaced apart from the surrounding text.
class SpacedMarkdownBody extends MarkdownBody {
  SpacedMarkdownBody({
    super.key,
    required super.data,
    required MarkdownStyleSheet styleSheet,
    super.shrinkWrap,
    super.softLineBreak,
    super.onTapLink,
    super.checkboxBuilder,
  }) : super(styleSheet: styleSheet.withHeadingSpacing());

  @override
  Widget build(BuildContext context, List<Widget>? children) =>
      super.build(context, _trimOuterPadding(children));
}
