import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/utils/search_match.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/readable_width.dart';

/// How far a [SettingsGroup]'s card sits in from the screen's edges.
const double _groupInset = 12;

/// Where text above a card lines up: with the text of the rows inside it.
const double _textInset = _groupInset + 16;

/// A settings row that tells search what it says, for rows whose text isn't a
/// plain [ListTile] title and subtitle.
abstract interface class SettingsSearchable {
  Iterable<String?> get searchText;
}

/// The words search looks for in [row]. A row it can't read is never found.
Iterable<String?> settingsSearchText(Widget row) => switch (row) {
  SettingsSearchable(:final searchText) => searchText,
  SwitchListTile(:final title, :final subtitle) => [
    _textOf(title),
    _textOf(subtitle),
  ],
  ListTile(:final title, :final subtitle) => [
    _textOf(title),
    _textOf(subtitle),
  ],
  _ => const [],
};

String? _textOf(Widget? widget) => widget is Text ? widget.data : null;

/// Puts a settings page into search results: its [SettingsGroup]s keep only
/// the rows matching [query], under a heading naming [path], and its
/// [SettingsList] gives up scrolling to the results around it.
class SettingsSearchScope extends InheritedWidget {
  final SearchQuery query;

  /// Where the page lives, such as "Interface → Lists".
  final String path;

  /// Opens the page itself, from the heading over its results.
  final VoidCallback onOpen;

  /// Called by each group that has a row to show, so the results can tell
  /// when nothing matched anywhere.
  final VoidCallback onFound;

  const SettingsSearchScope({
    super.key,
    required this.query,
    required this.path,
    required this.onOpen,
    required this.onFound,
    required super.child,
  });

  static SettingsSearchScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SettingsSearchScope>();

  @override
  bool updateShouldNotify(SettingsSearchScope oldWidget) =>
      !listEquals(query.words, oldWidget.query.words) || path != oldWidget.path;
}

/// A settings page's screen, or only its [body] where search results show the
/// page among others.
Widget settingsScaffold(
  BuildContext context, {
  PreferredSizeWidget? appBar,
  required Widget body,
}) => SettingsSearchScope.maybeOf(context) == null
    ? Scaffold(appBar: appBar, body: body)
    : body;

/// A settings screen's scrolling body, carrying the muted subtitle styling
/// every settings row shares.
class SettingsList extends StatelessWidget {
  final List<Widget> children;

  /// False where the list sits inside something that scrolls already.
  final bool scrolls;

  const SettingsList({required this.children, this.scrolls = true, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTileTheme(
      data: theme.listTileTheme.copyWith(
        subtitleTextStyle: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
        ),
        minVerticalPadding: 14,
        minLeadingWidth: 28,
      ),
      child: scrolls && SettingsSearchScope.maybeOf(context) == null
          ? ReadableWidth(
              child: ListView(
                padding: const EdgeInsets.only(top: 4, bottom: 24),
                children: children,
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
    );
  }
}

/// A set of settings rows sharing one rounded card, divided from each other,
/// under an optional [title] and [body]. Nothing at all when [children] is
/// empty, so a section the server or platform leaves bare disappears.
class SettingsGroup extends StatelessWidget {
  final String? title;
  final String? body;
  final List<Widget> children;

  /// Where the dividers start: past the rows' leading icons by default.
  final double dividerIndent;

  const SettingsGroup({
    this.title,
    this.body,
    required this.children,
    this.dividerIndent = 56,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final search = SettingsSearchScope.maybeOf(context);
    final rows = search == null
        ? children
        : [
            for (final row in children)
              if (search.query.matches([title, ...settingsSearchText(row)]))
                row,
          ];
    if (rows.isEmpty) return const SizedBox.shrink();
    search?.onFound();
    final surfaces = AppSurfaces.of(context);
    final radius = BorderRadius.circular(SurfaceRadius.card);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (search != null)
          _ResultHeading(
            path: [search.path, ?title].join(' · '),
            onTap: search.onOpen,
          )
        else if (title case final title?)
          SettingsSectionHeader(title)
        else
          const SizedBox(height: 12),
        if (search == null)
          if (body case final body?) SettingsSectionBody(body),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: _groupInset),
          child: DecoratedBox(
            decoration: surfaces.card(),
            child: ClipRRect(
              borderRadius: radius,
              child: Material(
                type: MaterialType.transparency,
                child: Column(
                  children: [
                    for (var i = 0; i < rows.length; i++) ...[
                      if (i > 0)
                        Divider(
                          height: 1,
                          thickness: 1,
                          indent: dividerIndent,
                          color: surfaces.edge,
                        ),
                      rows[i],
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Names where a group of search results lives, and opens that page.
class _ResultHeading extends StatelessWidget {
  final String path;
  final VoidCallback onTap;

  const _ResultHeading({required this.path, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.titleSmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.bold,
    );
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(_groupInset, 12, 0, 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(SurfaceRadius.chip),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
          child: Row(
            children: [
              Flexible(child: Text(path, style: style)),
              Icon(
                Icons.chevron_right,
                size: 18,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsSectionHeader extends StatelessWidget {
  final String title;

  const SettingsSectionHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        _textInset,
        20,
        _textInset,
        8,
      ),
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// Explanatory text under a section header.
class SettingsSectionBody extends StatelessWidget {
  final String text;

  const SettingsSectionBody(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        _textInset,
        0,
        _textInset,
        8,
      ),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// A settings row that opens another screen.
class SettingsPageTile extends StatelessWidget implements SettingsSearchable {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  /// Whether this row is the one whose screen is on show beside it. Null where
  /// the row opens a screen of its own instead, which is what the chevron
  /// promises — a sidebar entry drops it, having nowhere to go.
  final bool? selected;

  const SettingsPageTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.selected,
    super.key,
  });

  @override
  Iterable<String?> get searchText => [title, subtitle];

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: HighlightedText(title),
      subtitle: HighlightedText(subtitle),
      trailing: selected == null ? const Icon(Icons.chevron_right) : null,
      selected: selected ?? false,
      onTap: onTap,
    );
  }
}

/// A settings row that turns something on or off.
class SwitchSettingTile extends StatelessWidget implements SettingsSearchable {
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  const SwitchSettingTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    super.key,
  });

  @override
  Iterable<String?> get searchText => [title, subtitle];

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      secondary: Icon(icon),
      title: HighlightedText(title),
      subtitle: switch (subtitle) {
        final subtitle? => HighlightedText(subtitle),
        null => null,
      },
      value: value,
      onChanged: onChanged,
    );
  }
}

/// A settings row that holds one of several [options]. The current pick shows
/// under the description, so the row reads complete without opening it.
/// Opening it lists every option, each with its [descriptionOf] where it has
/// one: in a popover by the row on wide windows, on a screen of its own on
/// narrow ones.
class ChoiceSettingTile<T> extends StatelessWidget
    implements SettingsSearchable {
  final IconData icon;
  final String title;
  final String? subtitle;
  final T value;
  final List<T> options;
  final String Function(T value) labelOf;
  final String? Function(T value)? descriptionOf;
  final ValueChanged<T?>? onChanged;
  final bool enabled;

  const ChoiceSettingTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
    this.subtitle,
    this.descriptionOf,
    this.enabled = true,
    super.key,
  });

  @override
  Iterable<String?> get searchText => [
    title,
    subtitle,
    for (final option in options) ...[
      labelOf(option),
      descriptionOf?.call(option),
    ],
  ];

  /// Wide enough for an option's description to wrap over two or three lines.
  static const double _popoverWidth = 340;

  Future<void> _pick(BuildContext context) async {
    final picked = isWideWindow(context)
        ? await _pickFromPopover(context)
        : await Navigator.of(context).push<({T value})>(
            MaterialPageRoute(builder: (_) => _ChoicePickerView<T>(tile: this)),
          );
    if (picked != null && picked.value != value) onChanged?.call(picked.value);
  }

  Future<({T value})?> _pickFromPopover(BuildContext context) async {
    final box = context.findRenderObject() as RenderBox?;
    final overlay =
        Navigator.of(context).overlay?.context.findRenderObject() as RenderBox?;
    if (box == null || overlay == null) return null;
    final rect = Rect.fromPoints(
      box.localToGlobal(Offset.zero, ancestor: overlay),
      box.localToGlobal(box.size.bottomRight(Offset.zero), ancestor: overlay),
    );
    // Lined up with the row's trailing edge, where the chevron points.
    final width = math.min(_popoverWidth, rect.width);
    final start = Directionality.of(context) == TextDirection.rtl
        ? rect.left
        : rect.right - width;
    final anchor = Rect.fromLTWH(start, rect.bottom, width, 0);
    final theme = Theme.of(context);
    final index = await showMenu<int>(
      context: context,
      position: RelativeRect.fromRect(anchor, Offset.zero & overlay.size),
      constraints: BoxConstraints.tightFor(width: width),
      initialValue: options.indexOf(value),
      items: [
        for (var i = 0; i < options.length; i++)
          PopupMenuItem<int>(
            value: i,
            child: _OptionLabel(
              label: labelOf(options[i]),
              description: descriptionOf?.call(options[i]),
              selected: options[i] == value,
              theme: theme,
            ),
          ),
      ],
    );
    return index == null ? null : (value: options[index]);
  }

  @override
  Widget build(BuildContext context) {
    final active = enabled && onChanged != null;
    return ListTile(
      enabled: active,
      leading: Icon(icon),
      title: HighlightedText(title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (subtitle case final subtitle?) HighlightedText(subtitle),
          Padding(
            padding: EdgeInsetsDirectional.only(top: subtitle == null ? 4 : 8),
            child: _ValuePill(label: labelOf(value), active: active),
          ),
        ],
      ),
      trailing: Icon(
        isWideWindow(context) ? Icons.unfold_more : Icons.chevron_right,
      ),
      onTap: active ? () => _pick(context) : null,
    );
  }
}

/// A settings row showing a value, such as a name or a time, that [onTap]
/// edits. Without [onTap] the value shows, greyed, and can't be changed.
class ValueSettingTile extends StatelessWidget implements SettingsSearchable {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String value;
  final VoidCallback? onTap;

  const ValueSettingTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
    this.subtitle,
    super.key,
  });

  @override
  Iterable<String?> get searchText => [title, subtitle];

  @override
  Widget build(BuildContext context) {
    final active = onTap != null;
    return ListTile(
      leading: Icon(icon),
      title: HighlightedText(title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (subtitle case final subtitle?) HighlightedText(subtitle),
          Padding(
            padding: EdgeInsetsDirectional.only(top: subtitle == null ? 4 : 8),
            child: _ValuePill(label: value, active: active),
          ),
        ],
      ),
      trailing: active ? const Icon(Icons.chevron_right) : null,
      onTap: onTap,
    );
  }
}

/// A [ChoiceSettingTile]'s current pick, filled in the theme's container
/// colours, which keep their text readable whatever the accent.
class _ValuePill extends StatelessWidget {
  final String label;
  final bool active;

  const _ValuePill({required this.label, required this.active});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: active
            ? cs.secondaryContainer
            : cs.onSurface.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(SurfaceRadius.chip),
      ),
      child: Text(
        label,
        textDirection: detectTextDirection(label),
        style: theme.textTheme.labelLarge?.copyWith(
          color: active ? cs.onSecondaryContainer : theme.disabledColor,
        ),
      ),
    );
  }
}

class _OptionLabel extends StatelessWidget {
  final String label;
  final String? description;
  final bool selected;
  final ThemeData theme;

  const _OptionLabel({
    required this.label,
    required this.description,
    required this.selected,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: selected ? const Icon(Icons.check, size: 20) : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: selected ? FontWeight.w700 : null,
                  ),
                ),
                if (description case final description?)
                  Text(
                    description,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The options of a [ChoiceSettingTile] as a screen, for narrow windows. Picking
/// one returns it and closes the screen.
class _ChoicePickerView<T> extends StatelessWidget {
  final ChoiceSettingTile<T> tile;

  const _ChoicePickerView({required this.tile, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(tile.title)),
      body: SettingsList(
        children: [
          SettingsGroup(
            body: tile.subtitle,
            dividerIndent: 16,
            children: [
              for (final option in tile.options)
                ListTile(
                  tileColor: option == tile.value
                      ? theme.colorScheme.secondaryContainer
                      : null,
                  textColor: option == tile.value
                      ? theme.colorScheme.onSecondaryContainer
                      : null,
                  iconColor: theme.colorScheme.onSecondaryContainer,
                  title: Text(
                    tile.labelOf(option),
                    style: option == tile.value
                        ? const TextStyle(fontWeight: FontWeight.w700)
                        : null,
                  ),
                  subtitle: switch (tile.descriptionOf?.call(option)) {
                    final description? => Text(description),
                    null => null,
                  },
                  trailing: option == tile.value
                      ? const Icon(Icons.check)
                      : null,
                  onTap: () => Navigator.of(context).pop((value: option)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
