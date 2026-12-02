import 'dart:async';

import 'package:flutter/material.dart';
import 'package:showcase_tutorial/showcase_tutorial.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/utils/form_factor.dart';

/// A stop on the first-run tour, in the order the tour visits them.
enum TourStep {
  /// The list's name, which opens the list switcher.
  switcher,

  /// The bar that adds items.
  compose,

  /// The first row, long-pressed or right-clicked for its menu.
  rowMenu,

  /// The first row, swiped, or pointed at for its quick actions.
  rowActions,

  /// The list's ⋮, with everything about the list itself.
  listMenu,
}

/// The first-run tour: it spotlights the real list screen one control at a
/// time, and each step moves on once the person does what it describes, or
/// presses Next.
///
/// The screen's own widgets take part through [TourTarget], and report what
/// was done with [reached].
class AppTour {
  AppTour._();

  static final instance = AppTour._();

  final Map<TourStep, GlobalKey> _keys = {
    for (final step in TourStep.values)
      step: GlobalKey(debugLabel: 'tour.${step.name}'),
  };

  ShowCaseWidgetState? _showcase;
  bool _pending = false;

  /// Whether the tour is on screen.
  bool get isRunning => _showcase?.isShowcaseRunning ?? false;

  /// Asks for the tour. It starts as soon as a list is on screen, which on a
  /// cold start can be a moment after home first appears.
  void request() {
    _pending = true;
    _tryStart();
  }

  void _tryStart() {
    final showcase = _showcase;
    if (!_pending || showcase == null || !showcase.mounted) return;
    if (showcase.isShowcaseRunning) return;
    if (_keys[TourStep.switcher]!.currentContext == null) return;
    _pending = false;
    showcase.startShowCase(
      [for (final step in TourStep.values) _keys[step]!],
      force: true,
      // Lets the list finish its entrance before the screen dims.
      delay: const Duration(milliseconds: 400),
    );
  }

  /// Tells the tour [step]'s action was done, so it moves on if that step is
  /// showing. Returns whether it was.
  bool reached(TourStep step, {Duration settle = Duration.zero}) {
    final showcase = _showcase;
    if (showcase == null || !showcase.isShowcaseRunning) return false;
    final index = showcase.currentIndex;
    if (index == null || TourStep.values[index] != step) return false;
    // What the action put on screen, such as the row of an item just added,
    // has to be there before the tour looks for the next step's target.
    unawaited(
      Future<void>.delayed(settle + const Duration(milliseconds: 300), () {
        if (showcase.mounted && showcase.currentIndex == index) {
          showcase.next();
        }
      }),
    );
    return true;
  }
}

/// Holds the tour over [child], in an overlay of its own so that a sheet or
/// menu opened during a step lands above the dimmed screen, not under it.
class AppTourScope extends StatefulWidget {
  final Widget child;

  /// Called once the tour has ended, finished or skipped.
  final VoidCallback onEnded;

  const AppTourScope({super.key, required this.child, required this.onEnded});

  @override
  State<AppTourScope> createState() => _AppTourScopeState();
}

class _AppTourScopeState extends State<AppTourScope> {
  /// Where this scope sits in the window. The package draws its dimming and
  /// tooltips in window coordinates from its overlay's corner, so the overlay
  /// reaches up and back to the window's corner, past whatever sits above
  /// home, such as the macOS title bar.
  Offset _origin = Offset.zero;

  void _measure() {
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return;
    final origin = box.localToGlobal(Offset.zero);
    if (origin != _origin) setState(() => _origin = origin);
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final ob = m.onboarding;
    final tour = ShowCaseWidget(
      // Progress is drawn by _TourActions, as a stepper beside the count.
      showProgress: false,
      disableMovingAnimation: true,
      // The built-in skip is small corner text; Skip sits with Back and Next
      // instead, as a full-size action.
      showSkip: false,
      labels: ShowcaseLabels(
        next: ob.next,
        previous: ob.back,
        stop: ob.skip,
        skip: ob.skip,
      ),
      globalActions: (_) => const _TourActions(),
      actionsPosition: TooltipActionPosition.inside,
      style: ShowcaseStyle(
        tooltipBackgroundColor: cs.surfaceContainerHigh,
        textColor: cs.onSurface,
        actionTextColor: cs.primary,
        actionDividerColor: cs.outlineVariant,
        arrowColor: cs.surfaceContainerHigh,
        overlayColor: cs.scrim,
        overlayOpacity: 0.6,
        tooltipBorderRadius: BorderRadius.circular(16),
        titleTextStyle: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: cs.onSurface,
        ),
        descTextStyle: theme.textTheme.bodyMedium?.copyWith(
          color: cs.onSurfaceVariant,
          height: 1.4,
        ),
      ),
      // A tap beside the spotlight is more likely a miss than a wish to move
      // on; Next and Skip are right there.
      barrierInteraction: BarrierInteraction.none,
      backButtonInteraction: BackButtonInteraction.dismiss,
      // An empty list has no row to show the row steps on.
      autoSkipUnmountedSteps: true,
      onFinish: widget.onEnded,
      onDismiss: (_) => widget.onEnded(),
      builder: _Attach(child: widget.child),
    );
    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: -_origin.dx,
            top: -_origin.dy,
            width: constraints.maxWidth + _origin.dx,
            height: constraints.maxHeight + _origin.dy,
            child: Overlay.wrap(
              clipBehavior: Clip.none,
              child: Padding(
                // A position measured in the window, so a physical inset: the
                // same in either text direction.
                padding: EdgeInsets.only(left: _origin.dx, top: _origin.dy),
                child: tour,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Attach extends StatefulWidget {
  final Widget child;

  const _Attach({required this.child});

  @override
  State<_Attach> createState() => _AttachState();
}

class _AttachState extends State<_Attach> {
  ShowCaseWidgetState? _showcase;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _showcase = ShowCaseWidget.of(context);
    AppTour.instance._showcase = _showcase;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => AppTour.instance._tryStart(),
    );
  }

  @override
  void dispose() {
    if (AppTour.instance._showcase == _showcase) {
      AppTour.instance._showcase = null;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// A step's footer: how far along the tour is, then Back, Skip and Next, with
/// Next the one that stands out. The last step trades Skip and Next for Done.
class _TourActions extends StatelessWidget {
  final bool last;

  const _TourActions({this.last = false});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final showcase = AppTour.instance._showcase;
    final index = showcase?.currentIndex ?? 0;
    final total = showcase?.totalSteps ?? TourStep.values.length;
    final quiet = ActionButtonConfig(textColor: cs.onSurfaceVariant);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${index + 1}/$total',
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant),
              ),
              const SizedBox(width: 8),
              for (var i = 0; i < total; i++)
                Container(
                  width: 20,
                  height: 4,
                  margin: const EdgeInsetsDirectional.only(end: 4),
                  decoration: BoxDecoration(
                    color: i <= index ? cs.primary : cs.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
            ],
          ),
        ),
        ShowCaseDefaultActions(
          previous: index == 0
              ? const ActionButtonConfig(buttonVisible: false)
              : quiet,
          stop: last ? const ActionButtonConfig(buttonVisible: false) : quiet,
          next: ActionButtonConfig(
            text: last ? m.onboarding.done : null,
            textColor: cs.onPrimary,
            textButtonBgColor: cs.primary,
          ),
        ),
      ],
    );
  }
}

/// Whether the screen under it is the one showing. Home keeps every tab
/// mounted, each with its own add bar and rows, and only the showing tab's
/// targets may hold the tour's keys.
class TourActiveScope extends InheritedWidget {
  final bool active;

  const TourActiveScope({
    super.key,
    required this.active,
    required super.child,
  });

  /// Whether [context] is on the showing screen; true outside any scope.
  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TourActiveScope>()?.active ??
      true;

  @override
  bool updateShouldNotify(TourActiveScope oldWidget) =>
      active != oldWidget.active;
}

/// Marks [child] as [step]'s spotlight. Outside an [AppTourScope] it's just
/// [child].
///
/// The spotlight lets touches through, so the real control does the real
/// thing. With [completesOnTap], a tap on it counts as the step done; other
/// steps report through [AppTour.reached] from where their action happens.
class TourTarget extends StatelessWidget {
  final TourStep step;
  final Widget child;
  final bool completesOnTap;

  const TourTarget({
    super.key,
    required this.step,
    required this.child,
    this.completesOnTap = false,
  });

  @override
  Widget build(BuildContext context) {
    if (!TourActiveScope.of(context) ||
        context.findAncestorStateOfType<ShowCaseWidgetState>() == null) {
      return child;
    }
    if (step == TourStep.switcher) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => AppTour.instance._tryStart(),
      );
    }
    final t = m.tour;
    final pointer = usesPointer(context);
    final (title, body) = switch (step) {
      TourStep.switcher => (t.switcherTitle, t.switcherBody),
      TourStep.compose => (t.composeTitle, t.composeBody),
      TourStep.rowMenu => (
        t.menuTitle,
        pointer ? t.menuBodyPointer : t.menuBodyTouch,
      ),
      TourStep.rowActions =>
        pointer ? (t.hoverTitle, t.hoverBody) : (t.swipeTitle, t.swipeBody),
      TourStep.listMenu => (t.listMenuTitle, t.listMenuBody),
    };
    return Showcase(
      key: AppTour.instance._keys[step]!,
      title: title,
      description: body,
      disableDefaultTargetGestures: true,
      targetPadding: const EdgeInsets.all(4),
      targetBorderRadius: BorderRadius.circular(12),
      actions: step == TourStep.listMenu
          ? const _TourActions(last: true)
          : null,
      child: completesOnTap
          ? Listener(
              onPointerUp: (_) => AppTour.instance.reached(step),
              child: child,
            )
          : child,
    );
  }
}
