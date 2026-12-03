import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/form_factor.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/services/wear_link_service.dart';
import 'package:pantry/views/settings/diagnostic_logs_view.dart';
import 'package:pantry/views/settings/general_settings_view.dart';
import 'package:pantry/views/settings/house_settings_view.dart';
import 'package:pantry/views/settings/interface_settings_view.dart';
import 'package:pantry/views/settings/notification_settings_view.dart';
import 'package:pantry/views/settings/refresh_settings_view.dart';
import 'package:pantry/views/settings/settings_search_view.dart';
import 'package:pantry/views/settings/settings_tiles.dart';
import 'package:pantry/widgets/search_field.dart';
import 'package:pantry_core/utils/search_match.dart';
import 'package:pantry/views/watch/watch_pairing_view.dart';

const double _sidebarWidth = 300;

enum _Section { general, interface, house, refresh, notifications, diagnostics }

typedef _SectionEntry = ({
  _Section section,
  IconData icon,
  String title,
  String subtitle,
});

class SettingsView extends StatefulWidget {
  /// The house on screen, whose house-wide setup Settings → House holds.
  final House? house;

  const SettingsView({super.key, this.house});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  /// Whether this build can reach a watch at all. The FLOSS build carries no
  /// Data Layer, so the row is absent there rather than present and dead.
  var _watchLinkAvailable = false;

  /// The section the sidebar shows beside itself. Nothing opens by itself on
  /// the narrow layout, where this is the section last opened and never read.
  var _section = _Section.general;

  @override
  void initState() {
    super.initState();
    unawaited(_resolveWatchLink());
  }

  Future<void> _resolveWatchLink() async {
    final available = await WearLinkService.instance.isAvailable();
    if (mounted && available) setState(() => _watchLinkAvailable = true);
  }

  List<_SectionEntry> get _sections => [
    (
      section: _Section.general,
      icon: Icons.tune,
      title: m.settings.generalSection,
      subtitle: m.settings.generalSectionBody,
    ),
    (
      section: _Section.interface,
      icon: Icons.dashboard_customize_outlined,
      title: m.settings.interfaceSection,
      subtitle: m.settings.interfaceSectionBody,
    ),
    if (widget.house case final house? when HouseSettingsView.hasRows(house))
      (
        section: _Section.house,
        icon: Icons.home_outlined,
        title: m.settings.houseSection,
        subtitle: m.settings.houseSectionBody,
      ),
    (
      section: _Section.refresh,
      icon: Icons.sync,
      title: m.settings.refreshSection,
      subtitle: m.settings.refreshSectionSubtitle,
    ),
    (
      section: _Section.notifications,
      icon: Icons.notifications_outlined,
      title: m.settings.notificationsSection,
      subtitle: m.settings.notificationsSectionBody,
    ),
    (
      section: _Section.diagnostics,
      icon: Icons.bug_report_outlined,
      title: m.settings.diagnostics.title,
      subtitle: m.settings.diagnostics.subtitle,
    ),
  ];

  Widget _page(_Section section, {required bool embedded}) => switch (section) {
    _Section.general => GeneralSettingsView(embedded: embedded),
    _Section.interface => InterfaceSettingsView(embedded: embedded),
    _Section.house => HouseSettingsView(
      house: widget.house!,
      embedded: embedded,
    ),
    _Section.refresh => RefreshSettingsView(embedded: embedded),
    _Section.notifications => NotificationSettingsView(embedded: embedded),
    _Section.diagnostics => DiagnosticLogsView(embedded: embedded),
  };

  void _open(Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  /// Pairing is a flow rather than a page of settings, so it opens as a screen
  /// from either layout.
  Widget? _watchTile() => _watchLinkAvailable
      // Reactive by design: the phone never raises the subject first, because
      // the flow starts on the watch, which is where a user who has the watch
      // app will meet it.
      ? SettingsPageTile(
          icon: Icons.watch_outlined,
          title: m.watch.title,
          subtitle: m.settings.watchSubtitle,
          onTap: () => WatchPairingView.open(context),
        )
      : null;

  /// What's typed in the search field; settings show as results while it
  /// holds anything.
  var _query = SearchQuery('');
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchCtrl.clear();
    setState(() => _query = SearchQuery(''));
  }

  /// Opens [section] from search: beside the sidebar on a wide window, where
  /// the search then gives way to it, or as a screen of its own.
  void _openSection(_Section section, {required bool wide}) {
    if (!wide) return _open(_page(section, embedded: false));
    _clearSearch();
    setState(() => _section = section);
  }

  void _openInterfacePage(InterfacePage page, {required bool wide}) {
    if (wide) {
      _clearSearch();
      setState(() => _section = _Section.interface);
    }
    InterfacePageView.open(context, page);
  }

  Widget _results(List<_SectionEntry> sections, {required bool wide}) {
    final interface = sections
        .firstWhere((e) => e.section == _Section.interface)
        .title;
    final pages = <SettingsSearchPage>[
      for (final entry in sections)
        if (entry.section == _Section.interface) ...[
          for (final page in InterfacePage.values)
            if (InterfacePageView.hasRows(page))
              (
                path: settingsPath(context, [
                  interface,
                  InterfacePageView.title(page),
                ]),
                build: (_) => InterfacePageView(page: page),
                open: () => _openInterfacePage(page, wide: wide),
              ),
        ] else if (entry.section != _Section.diagnostics)
          (
            path: entry.title,
            build: (_) => _page(entry.section, embedded: true),
            open: () => _openSection(entry.section, wide: wide),
          ),
    ];
    final watchTile = _watchTile();
    final pageTiles = <Widget>[
      for (final entry in sections)
        if (_query.matches([entry.title, entry.subtitle]))
          SettingsPageTile(
            icon: entry.icon,
            title: entry.title,
            subtitle: entry.subtitle,
            onTap: () => _openSection(entry.section, wide: wide),
          ),
      for (final page in InterfacePage.values)
        if (InterfacePageView.hasRows(page) &&
            _query.matches([
              InterfaceSettingsView.entry(page).title,
              InterfaceSettingsView.entry(page).subtitle,
            ]))
          SettingsPageTile(
            icon: InterfaceSettingsView.entry(page).icon,
            title: InterfaceSettingsView.entry(page).title,
            subtitle: settingsPath(context, [
              interface,
              InterfaceSettingsView.entry(page).subtitle,
            ]),
            onTap: () => _openInterfacePage(page, wide: wide),
          ),
      if (watchTile != null && _query.matches(settingsSearchText(watchTile)))
        watchTile,
    ];
    return SettingsSearchResults(
      query: _query,
      pages: pages,
      pageTiles: pageTiles,
    );
  }

  Widget _searchField() => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 4),
    child: SearchField(
      controller: _searchCtrl,
      hintText: m.settings.searchHint,
      onChanged: (query) => setState(() => _query = query),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final sections = _sections;
    // The server's capabilities can land after the first build and take a
    // section with them; fall back rather than leave the sidebar pointing at
    // nothing.
    final selected = sections.any((e) => e.section == _section)
        ? _section
        : sections.first.section;
    final searching = _query.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(m.settings.title)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final watchTile = _watchTile();
          if (!isWideWidth(constraints.maxWidth)) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _searchField(),
                Expanded(
                  child: searching
                      ? _results(sections, wide: false)
                      : SettingsList(
                          children: [
                            SettingsGroup(
                              children: [
                                for (final entry in sections)
                                  SettingsPageTile(
                                    icon: entry.icon,
                                    title: entry.title,
                                    subtitle: entry.subtitle,
                                    onTap: () => _open(
                                      _page(entry.section, embedded: false),
                                    ),
                                  ),
                                ?watchTile,
                              ],
                            ),
                          ],
                        ),
                ),
              ],
            );
          }
          return Row(
            children: [
              SizedBox(
                width: _sidebarWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _searchField(),
                    Expanded(
                      child: _Sidebar(
                        children: [
                          for (final entry in sections)
                            SettingsPageTile(
                              icon: entry.icon,
                              title: entry.title,
                              subtitle: entry.subtitle,
                              selected: !searching && entry.section == selected,
                              onTap: () =>
                                  _openSection(entry.section, wide: true),
                            ),
                          ?watchTile,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const VerticalDivider(width: 1, thickness: 1),
              Expanded(
                child: searching
                    ? _results(sections, wide: true)
                    : _page(selected, embedded: true),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The sections beside the open one on a wide window, drawn as a sidebar:
/// plain rows, the open one marked by a rounded highlight.
class _Sidebar extends StatelessWidget {
  final List<Widget> children;

  const _Sidebar({required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return ListTileTheme(
      data: theme.listTileTheme.copyWith(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SurfaceRadius.card),
        ),
        selectedColor: cs.onSecondaryContainer,
        selectedTileColor: cs.secondaryContainer,
        contentPadding: const EdgeInsetsDirectional.only(start: 12, end: 12),
        subtitleTextStyle: theme.textTheme.bodySmall?.copyWith(
          color: cs.onSurfaceVariant,
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
        children: [
          for (final child in children)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: child,
            ),
        ],
      ),
    );
  }
}
