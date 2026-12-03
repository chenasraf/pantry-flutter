import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/utils/search_match.dart';
import 'package:pantry/views/settings/settings_tiles.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/readable_width.dart';

/// A settings page search looks through.
typedef SettingsSearchPage = ({
  /// Where the page lives, such as "Interface → Lists".
  String path,
  WidgetBuilder build,
  VoidCallback open,
});

/// Joins the steps of a settings path with an arrow pointing the way the
/// language reads.
String settingsPath(BuildContext context, List<String> steps) =>
    steps.join(Directionality.of(context) == TextDirection.rtl ? ' ← ' : ' → ');

/// Every setting matching [query], drawn as the rows themselves so a result
/// can be changed where it is found. Each page's matches sit under a heading
/// naming where they live, which opens that page. [pageTiles] are the pages
/// whose own names match, offered first.
class SettingsSearchResults extends StatefulWidget {
  final SearchQuery query;
  final List<SettingsSearchPage> pages;
  final List<Widget> pageTiles;

  const SettingsSearchResults({
    super.key,
    required this.query,
    required this.pages,
    required this.pageTiles,
  });

  @override
  State<SettingsSearchResults> createState() => _SettingsSearchResultsState();
}

class _SettingsSearchResultsState extends State<SettingsSearchResults> {
  // Groups report a match as they build, which is after this does, so whether
  // anything turned up is only known once the frame is laid out.
  var _anyFound = true;
  var _foundThisFrame = false;

  @override
  Widget build(BuildContext context) {
    _foundThisFrame = widget.pageTiles.isNotEmpty;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _anyFound != _foundThisFrame) {
        setState(() => _anyFound = _foundThisFrame);
      }
    });
    final theme = Theme.of(context);
    return SearchHighlightScope(
      query: widget.query,
      child: ReadableWidth(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 4, bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!_anyFound)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    m.settings.searchEmpty,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              if (widget.pageTiles.isNotEmpty)
                SettingsList(
                  scrolls: false,
                  children: [SettingsGroup(children: widget.pageTiles)],
                ),
              for (final page in widget.pages)
                SettingsSearchScope(
                  query: widget.query,
                  path: page.path,
                  onOpen: page.open,
                  onFound: () => _foundThisFrame = true,
                  child: Builder(builder: page.build),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
