import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill/quill_delta.dart';
import 'package:markdown_quill/markdown_quill.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/utils/markdown_delta.dart';
import 'package:pantry/widgets/markdown_table_embed.dart';
import 'package:pantry/widgets/markdown_task_checkbox.dart';
import 'package:pantry/widgets/spaced_markdown.dart';
import 'package:pantry_core/utils/text_direction.dart';

/// A markdown editor with two synced views: a rich WYSIWYG surface
/// (flutter_quill) and a raw-markdown source field, toggled in the toolbar row —
/// mirroring the Nextcloud web app's "Rich text" switch. Toggling carries the
/// content across (rich → source serializes, source → rich reparses).
///
/// Speaks plain markdown throughout: seeds from [initialValue], reports edits via
/// [onChanged] as markdown. Uncontrolled — a *different* [initialValue] later
/// reseeds it, but its own output echoed back does not. Direction is detected
/// from the content.
class MarkdownEditor extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;
  final String? placeholder;

  /// Fill the parent's height (wraps in [Expanded], so it must sit in a flex
  /// parent). When false, sizes between [minHeight] and [maxHeight], scrolling
  /// internally past the max.
  final bool expands;
  final double minHeight;
  final double maxHeight;
  final bool autofocus;
  final FocusNode? focusNode;

  /// Overrides text + icon color for the toolbar and rendered content. The
  /// notes editor sets it so content stays legible on colored note backgrounds.
  final Color? foregroundColor;
  final EdgeInsetsGeometry contentPadding;

  /// When non-null the rich ⇄ source mode is parent-controlled (parent renders
  /// its own toggle, built-in one hidden). When null the editor owns the mode
  /// and shows its own toggle in the toolbar row.
  final bool? sourceMode;

  const MarkdownEditor({
    super.key,
    required this.initialValue,
    this.onChanged,
    this.placeholder,
    this.expands = false,
    this.minHeight = 72,
    this.maxHeight = 220,
    this.autofocus = false,
    this.focusNode,
    this.foregroundColor,
    this.contentPadding = EdgeInsets.zero,
    this.sourceMode,
  });

  @override
  State<MarkdownEditor> createState() => _MarkdownEditorState();
}

class _MarkdownEditorState extends State<MarkdownEditor> {
  late QuillController _controller;
  StreamSubscription<DocChange>? _docChanges;
  late final ScrollController _scrollController = ScrollController();
  late final FocusNode _focusNode = widget.focusNode ?? FocusNode();

  final TableEmbedHost _embedHost = TableEmbedHost();
  final GlobalKey<EditorState> _editorKey = GlobalKey();

  /// Set while the user works in a table. Quill's gesture layer is removed
  /// meanwhile: its tap recognizer accepts taps it has lost, and its double
  /// tap, long press and drag selection act on the table as one character,
  /// fighting the cell for every gesture. Disposing the layer mid-press also
  /// withdraws it from that press, so even the first drag lands in the cell.
  bool _tableActive = false;
  bool get _ownsFocusNode => widget.focusNode == null;

  /// Raw-markdown view, populated from the rich document on entering source mode.
  final TextEditingController _sourceController = TextEditingController();
  final FocusNode _sourceFocus = FocusNode();

  /// Internal mode, used only when the parent doesn't control it.
  bool _ownSourceMode = false;
  bool get _sourceMode => widget.sourceMode ?? _ownSourceMode;

  /// The last markdown we surfaced to [onChanged]. Also the yardstick for
  /// deciding whether an incoming [initialValue] is a genuine external reset
  /// versus our own value echoed back.
  String _lastEmitted = '';
  TextDirection _dir = TextDirection.ltr;

  @override
  void initState() {
    super.initState();
    _controller = _makeController(widget.initialValue);
    if (_sourceMode) _sourceController.text = _lastEmitted;
  }

  QuillController _makeController(String markdown) {
    final controller = QuillController(
      document: markdownToDocument(markdown),
      selection: const TextSelection.collapsed(offset: 0),
    );
    _lastEmitted = documentToMarkdown(controller.document);
    _dir = detectTextDirection(controller.document.toPlainText());
    controller.addListener(_onRichChanged);
    _docChanges = controller.document.changes.listen(_onDocChange);
    return controller;
  }

  void _disposeController() {
    _docChanges?.cancel();
    _controller.removeListener(_onRichChanged);
    _controller.dispose();
  }

  /// Clears the block style (checkbox, bullet, quote, …) of a first line that a
  /// deletion has just emptied.
  ///
  /// Backspace on an empty styled line is what normally clears its style, but
  /// on the document's first line the caret sits at offset 0, and Flutter's iOS
  /// text input drops a soft-keyboard backspace there without telling the
  /// editor. Some Android keyboards do the same. With nothing left to delete,
  /// the checkbox would otherwise be stuck.
  void _onDocChange(DocChange change) {
    if (change.source != ChangeSource.local) return;
    if (!_deletesFromFirstLine(change)) return;
    final query = _controller.document.queryChild(0);
    final line = query.node;
    if (line is! Line || line.length != 1) return;
    final blockAttrs = line.style.values
        .where((a) => a.scope == AttributeScope.block)
        .toList();
    for (final attr in blockAttrs) {
      _controller.formatText(0, 0, Attribute.clone(attr, null));
    }
  }

  /// Whether [change] deletes text that sat on the document's first line.
  static bool _deletesFromFirstLine(DocChange change) {
    var firstLineEnd = 0;
    for (final op in change.before.operations) {
      final data = op.data;
      if (data is! String) {
        firstLineEnd += op.length ?? 1;
        continue;
      }
      final newline = data.indexOf('\n');
      if (newline != -1) {
        firstLineEnd += newline;
        break;
      }
      firstLineEnd += data.length;
    }
    var offset = 0;
    for (final op in change.change.operations) {
      if (op.isDelete) return offset <= firstLineEnd;
      if (op.isRetain) offset += op.length!;
    }
    return false;
  }

  void _emit(String markdown) {
    final dir = detectTextDirection(markdown);
    if (dir != _dir) setState(() => _dir = dir);
    if (markdown == _lastEmitted) return;
    _lastEmitted = markdown;
    widget.onChanged?.call(markdown);
  }

  void _onRichChanged() => _emit(documentToMarkdown(_controller.document));

  void _onSourceChanged(String text) => _emit(text);

  void _onEditorPointerDown(PointerDownEvent event) {
    final inTable = _embedHost.covers(event.position);
    if (inTable == _tableActive) return;
    setState(() => _tableActive = inTable);
    if (!inTable) _placeCaretAt(event.position);
  }

  /// With the gesture layer down, the press that leaves a table never reaches
  /// Quill, so its caret placement and focus are done here.
  void _placeCaretAt(Offset globalPosition) {
    final renderEditor = _editorKey.currentState?.renderEditor;
    if (renderEditor == null) return;
    final position = renderEditor.getPositionForOffset(globalPosition);
    _controller.updateSelection(
      TextSelection.collapsed(offset: position.offset),
      ChangeSource.local,
    );
    _focusNode.requestFocus();
  }

  /// Rich → source: fill the source field with the document's markdown.
  void _enterSourceMode() {
    _sourceController.text = documentToMarkdown(_controller.document);
    _sourceFocus.requestFocus();
  }

  /// Source → rich: reparse the (possibly hand-edited) markdown into a fresh
  /// document.
  void _enterRichMode() {
    _disposeController();
    _controller = _makeController(_sourceController.text);
    _focusNode.requestFocus();
  }

  /// Sets the editor's own mode (only when the parent isn't controlling it).
  void _setOwnMode({required bool source}) {
    if (source == _ownSourceMode) return;
    if (source) {
      _enterSourceMode();
    } else {
      _enterRichMode();
    }
    setState(() => _ownSourceMode = source);
  }

  @override
  void didUpdateWidget(covariant MarkdownEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reseed only when the caller hands us a genuinely different starting value
    // (a reset), not when it feeds our own last output back as initialValue.
    // Callers that hold the editor's output in their own state hand it back on
    // every keystroke, and reseeding mid-edit would drop the caret along with
    // anything markdown can't yet represent (an empty list item, say).
    if (widget.initialValue != oldWidget.initialValue &&
        widget.initialValue != _lastEmitted &&
        normalizeMarkdown(widget.initialValue) != _lastEmitted) {
      _disposeController();
      _controller = _makeController(widget.initialValue);
      if (_sourceMode) _sourceController.text = _lastEmitted;
    }
    // Parent-driven mode change (toggle lives in their app bar).
    if (widget.sourceMode != null &&
        widget.sourceMode != oldWidget.sourceMode) {
      if (widget.sourceMode!) {
        _enterSourceMode();
      } else {
        _enterRichMode();
      }
    }
  }

  @override
  void dispose() {
    _disposeController();
    _sourceController.dispose();
    _sourceFocus.dispose();
    _scrollController.dispose();
    _embedHost.dispose();
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final body = _sourceMode ? _sourceField() : _richEditor();

    Widget column = Column(
      mainAxisSize: widget.expands ? MainAxisSize.max : MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(),
        const SizedBox(height: 4),
        widget.expands ? Expanded(child: body) : _bounded(body),
      ],
    );

    final fg = widget.foregroundColor;
    if (fg != null) {
      final base = Theme.of(context);
      column = Theme(
        data: base.copyWith(
          iconTheme: base.iconTheme.copyWith(color: fg),
          textTheme: base.textTheme.apply(bodyColor: fg, displayColor: fg),
        ),
        child: column,
      );
    }
    return column;
  }

  Widget _bounded(Widget child) => ConstrainedBox(
    constraints: BoxConstraints(
      minHeight: widget.minHeight,
      maxHeight: widget.maxHeight,
    ),
    child: child,
  );

  Widget _richEditor() => Directionality(
    textDirection: _dir,
    child: Focus(
      focusNode: _embedHost.focusParent,
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: _onEditorPointerDown,
        child: Builder(
          builder: (context) => QuillEditor(
            controller: _controller,
            focusNode: _focusNode,
            scrollController: _scrollController,
            config: QuillEditorConfig(
              editorKey: _editorKey,
              customStyles: _editorStyles(context),
              enableInteractiveSelection: !_tableActive,
              placeholder: widget.placeholder,
              padding: widget.contentPadding,
              autoFocus: widget.autofocus,
              expands: widget.expands,
              scrollable: true,
              // The persistent toolbar sits above the editor, so the OS selection
              // popover covers it for selections near the top — hiding formatting when
              // the user wants it. Fold the inline formats into the popover so they
              // stay reachable.
              contextMenuBuilder: _buildSelectionMenu,
              linkActionPickerDelegate: _pickLinkAction,
              embedBuilders: [TableEmbedBuilder(_embedHost)],
              // A tap released before the gesture layer is torn down still
              // reaches Quill, which would pull focus back from the cell.
              onTapUp: (details, _) =>
                  _embedHost.covers(details.globalPosition),
            ),
          ),
        ),
      ),
    ),
  );

  /// flutter_quill leaves no space below a heading, so it sits as close to the
  /// line after it as to unrelated text. Its own checkbox is a small square
  /// that matches neither the platform nor the read-only views.
  DefaultStyles _editorStyles(BuildContext context) {
    final base = DefaultStyles.getInstance(context);
    DefaultTextBlockStyle? spaced(DefaultTextBlockStyle? block) {
      if (block == null) return null;
      final size = block.style.fontSize ?? 16;
      return block.copyWith(
        verticalSpacing: VerticalSpacing(
          size * headingSpaceAbove,
          size * headingSpaceBelow,
        ),
      );
    }

    return DefaultStyles(
      h1: spaced(base.h1),
      h2: spaced(base.h2),
      h3: spaced(base.h3),
      h4: spaced(base.h4),
      h5: spaced(base.h5),
      h6: spaced(base.h6),
      lists: base.lists?.copyWith(
        checkboxUIBuilder: _TaskCheckboxBuilder(widget.foregroundColor),
      ),
    );
  }

  /// The link menu, with "remove" handled here rather than by flutter_quill.
  ///
  /// flutter_quill caches a link's gesture recognizer against the text node and
  /// consults that cache before asking whether the node is still a link,
  /// dropping it only when the line is disposed. Clearing the attribute leaves
  /// the recognizer bound to text that is no longer a link, where it goes on
  /// swallowing every long press — the text can never be selected again.
  /// Rewriting the text instead hands the line a new node, which no recognizer
  /// is attached to.
  Future<LinkMenuAction> _pickLinkAction(
    BuildContext context,
    String link,
    Node node,
  ) async {
    final action = await defaultLinkActionPickerDelegate(context, link, node);
    if (action != LinkMenuAction.remove) return action;

    final range = getLinkRange(node);
    final surviving = Map.of(node.style.attributes)..remove(Attribute.link.key);
    // Composed rather than replaced: an insert runs Quill's auto-format rules,
    // which would spot the URL and link it straight back.
    _controller.compose(
      Delta()
        ..retain(range.start)
        ..delete(range.end - range.start)
        ..insert(node.toPlainText(), {
          for (final entry in surviving.entries) entry.key: entry.value.value,
        }),
      _controller.selection,
      ChangeSource.local,
    );
    return LinkMenuAction.none;
  }

  /// Native copy/paste popover, with our inline formatting actions appended so
  /// formatting stays reachable when the popover covers the toolbar. Only shown
  /// for a ranged selection — the formats act on the highlighted text.
  Widget _buildSelectionMenu(BuildContext context, QuillRawEditorState state) {
    final items = [...state.contextMenuButtonItems];
    final selection = _controller.selection;
    if (selection.isValid && !selection.isCollapsed) {
      final loc = FlutterQuillLocalizations.of(context);
      final active = _controller.getSelectionStyle().attributes;
      void toggle(Attribute attr) {
        final isOn = active.containsKey(attr.key);
        _controller.formatSelection(isOn ? Attribute.clone(attr, null) : attr);
      }

      items.addAll([
        ContextMenuButtonItem(
          label: loc?.bold ?? 'Bold',
          onPressed: () => toggle(Attribute.bold),
        ),
        ContextMenuButtonItem(
          label: loc?.italic ?? 'Italic',
          onPressed: () => toggle(Attribute.italic),
        ),
        ContextMenuButtonItem(
          label: loc?.strikeThrough ?? 'Strikethrough',
          onPressed: () => toggle(Attribute.strikeThrough),
        ),
        ContextMenuButtonItem(
          label: loc?.inlineCode ?? 'Code',
          onPressed: () => toggle(Attribute.inlineCode),
        ),
      ]);
    }
    return TextFieldTapRegion(
      child: AdaptiveTextSelectionToolbar.buttonItems(
        buttonItems: items,
        anchors: state.contextMenuAnchors,
      ),
    );
  }

  Widget _sourceField() {
    final base = DefaultTextStyle.of(context).style;
    return TextField(
      controller: _sourceController,
      focusNode: _sourceFocus,
      onChanged: _onSourceChanged,
      textDirection: _dir,
      expands: widget.expands,
      maxLines: null,
      textAlignVertical: TextAlignVertical.top,
      keyboardType: TextInputType.multiline,
      style: base.copyWith(
        fontFamily: 'monospace',
        fontFamilyFallback: const ['Menlo', 'Roboto Mono', 'Courier'],
        fontSize: 14,
      ),
      decoration: InputDecoration(
        isCollapsed: true,
        border: InputBorder.none,
        contentPadding: widget.contentPadding,
        hintText: widget.placeholder,
      ),
    );
  }

  /// The toolbar (rich mode) or an empty spacer (source mode), plus the built-in
  /// rich ⇄ source toggle — unless the parent owns the toggle.
  Widget _header() {
    final ownsToggle = widget.sourceMode == null;
    if (_sourceMode) {
      return ownsToggle
          ? Align(
              alignment: AlignmentDirectional.centerEnd,
              child: _modeToggle(),
            )
          : const SizedBox.shrink();
    }
    return Row(
      children: [
        Expanded(
          child: ListenableBuilder(
            listenable: _embedHost,
            builder: (context, _) {
              final cell = _embedHost.activeCell;
              return cell != null ? TableCellToolbar(cell: cell) : _toolbar();
            },
          ),
        ),
        if (ownsToggle) ...[const SizedBox(width: 4), _modeToggle()],
      ],
    );
  }

  Widget _modeToggle() => MarkdownModeSwitch(
    richMode: !_sourceMode,
    foregroundColor: widget.foregroundColor,
    onChanged: (rich) => _setOwnMode(source: !rich),
  );

  Widget _toolbar() {
    return QuillSimpleToolbar(
      controller: _controller,
      config: QuillSimpleToolbarConfig(
        multiRowsDisplay: false,
        showDividers: false,
        // Blend into whatever sits behind the editor instead of flutter_quill's
        // default dark canvas strip.
        color: Colors.transparent,
        // Formatting we support (maps cleanly to markdown).
        showBoldButton: true,
        showItalicButton: true,
        showStrikeThrough: true,
        showInlineCode: true,
        showHeaderStyle: true,
        showListBullets: true,
        showListNumbers: true,
        showListCheck: true,
        showCodeBlock: true,
        showQuote: true,
        showLink: true,
        showDirection: true,
        // Everything else has no markdown representation — keep it out.
        showFontFamily: false,
        showFontSize: false,
        showSmallButton: false,
        showUnderLineButton: false,
        showLineHeightButton: false,
        showColorButton: false,
        showBackgroundColorButton: false,
        showClearFormat: false,
        showAlignmentButtons: false,
        showIndent: false,
        showSearchButton: false,
        showSubscript: false,
        showSuperscript: false,
        showUndo: false,
        showRedo: false,
        customButtons: [
          QuillToolbarCustomButtonOptions(
            tooltip: m.markdownEditor.insertTable,
            icon: const Icon(
              Icons.table_chart_outlined,
              size: kDefaultIconSize * 1.2,
            ),
            onPressed: _insertTable,
          ),
        ],
      ),
    );
  }

  Future<void> _insertTable() async {
    final selection = _controller.selection.isValid
        ? _controller.selection
        : TextSelection.collapsed(offset: _controller.document.length - 1);
    final table = await showInsertTableDialog(context);
    if (table == null || !mounted) return;
    _controller.replaceText(
      selection.start,
      selection.end - selection.start,
      EmbeddableTable(table.toMarkdown()),
      null,
    );
  }
}

class _TaskCheckboxBuilder extends QuillCheckboxBuilder {
  final Color? color;

  _TaskCheckboxBuilder(this.color);

  @override
  Widget build({
    required BuildContext context,
    required bool isChecked,
    required ValueChanged<bool> onChanged,
  }) => Container(
    // Pinned to the item's first line rather than centred on a wrapped item.
    alignment: AlignmentDirectional.topEnd,
    padding: const EdgeInsetsDirectional.only(end: 6),
    child: TaskCheckbox(checked: isChecked, color: color, onChanged: onChanged),
  );
}

/// The "Rich text" switch flipping a [MarkdownEditor] between rich and source
/// views. Exposed so a parent hosting the editor (e.g. the note editor's app
/// bar) can render the toggle itself and drive [MarkdownEditor.sourceMode].
class MarkdownModeSwitch extends StatelessWidget {
  final bool richMode;
  final ValueChanged<bool> onChanged;
  final Color? foregroundColor;

  const MarkdownModeSwitch({
    super.key,
    required this.richMode,
    required this.onChanged,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final fg = foregroundColor ?? Theme.of(context).colorScheme.onSurface;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          m.markdownEditor.editRich,
          style: TextStyle(
            color: fg,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 4),
        Switch(
          value: richMode,
          onChanged: onChanged,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          // Tint the "on" (rich) state with the surrounding foreground so it
          // reads on colored note backgrounds.
          activeTrackColor: foregroundColor?.withValues(alpha: 0.5),
          activeThumbColor: foregroundColor,
        ),
      ],
    );
  }
}
