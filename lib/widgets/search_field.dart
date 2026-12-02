import 'package:flutter/material.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/utils/search_match.dart';
import 'package:pantry_core/utils/text_direction.dart';

import 'search_highlight.dart';

/// The search field the screens outside lists share: the same look as list
/// search, without its operators and options. It reports the parsed
/// [SearchQuery] as it changes, and offers a clear ✕ once it holds text.
class SearchField extends StatefulWidget {
  final ValueChanged<SearchQuery> onChanged;
  final String? hintText;

  /// Holds the text for a screen that shows the field in more than one place,
  /// so it reads the same in each. The field keeps its own otherwise.
  final TextEditingController? controller;
  final bool autofocus;

  const SearchField({
    super.key,
    required this.onChanged,
    this.hintText,
    this.controller,
    this.autofocus = false,
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  TextEditingController? _owned;
  TextEditingController get _controller =>
      widget.controller ?? (_owned ??= TextEditingController());

  @override
  void dispose() {
    _owned?.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged(SearchQuery(''));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _controller,
        builder: (context, value, _) => TextField(
          controller: _controller,
          autofocus: widget.autofocus,
          textDirection: detectTextDirection(value.text),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: widget.hintText ?? m.checklists.searchHint,
            prefixIcon: const Icon(Icons.search, size: 20),
            suffixIcon: value.text.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    tooltip: m.checklists.search.clear,
                    visualDensity: VisualDensity.compact,
                    onPressed: _clear,
                  ),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
          ),
          onChanged: (text) => widget.onChanged(SearchQuery(text)),
        ),
      ),
    );
  }
}

/// A screen body with a [SearchField] above its content, and the content set
/// up to highlight what [query] matched.
class SearchableBody extends StatelessWidget {
  final SearchQuery query;
  final ValueChanged<SearchQuery> onSearch;
  final Widget child;

  /// Sits beside the field, such as a filter that narrows what is searched.
  final Widget? trailing;

  const SearchableBody({
    super.key,
    required this.query,
    required this.onSearch,
    required this.child,
    this.trailing,
  });

  /// How wide the field and the list under it grow: a wide window centres
  /// them rather than stretching rows the length of the screen.
  static const double maxWidth = 720;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxWidth),
        child: _body(),
      ),
    );
  }

  Widget _body() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 4),
          child: Row(
            children: [
              Expanded(child: SearchField(onChanged: onSearch)),
              if (trailing case final trailing?) ...[
                const SizedBox(width: 8),
                trailing,
              ],
            ],
          ),
        ),
        Expanded(
          child: SearchHighlightScope(query: query, child: child),
        ),
      ],
    );
  }
}

/// Search along the bottom edge, within thumb reach, in place of whatever bar
/// rests there. "Done" puts it away; what was typed stays applied.
class BottomSearchBar extends StatelessWidget {
  final Widget field;
  final VoidCallback onDone;

  const BottomSearchBar({super.key, required this.field, required this.onDone});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      elevation: 8,
      color: cs.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 12, 8),
        child: Row(
          children: [
            IconButton(
              icon: const BackButtonIcon(),
              tooltip: m.common.closeDialog,
              onPressed: onDone,
            ),
            Expanded(child: field),
          ],
        ),
      ),
    );
  }
}
