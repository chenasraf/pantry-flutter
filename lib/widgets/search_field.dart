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

  const SearchField({super.key, required this.onChanged, this.hintText});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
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

  const SearchableBody({
    super.key,
    required this.query,
    required this.onSearch,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 4),
          child: SearchField(onChanged: onSearch),
        ),
        Expanded(
          child: SearchHighlightScope(query: query, child: child),
        ),
      ],
    );
  }
}
