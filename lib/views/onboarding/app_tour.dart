import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:showcase_tutorial/showcase_tutorial.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry/utils/form_factor.dart';

/// A stop on one of the tours; [Tour.steps] puts them in order.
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

  /// An inventory row's − and +.
  stockStepper,

  /// An inventory row's amount, held to type it.
  stockAmount,

  /// A shopping trip's row, swiped toward the end to check it off.
  tripCheck,

  /// A shopping trip's row, swiped toward the start to drop it from the trip.
  tripDrop,

  /// The add bar's button that expands it into the full item form.
  composeExpand,

  /// The grid of everything a list's ⋮ holds.
  gridMenu,

  /// The selection's count, at the top while selecting.
  selection,
}

/// A run of steps shown together.
enum Tour {
  /// The first-run tour of the list screen.
  list([
    TourStep.switcher,
    TourStep.compose,
    TourStep.rowMenu,
    TourStep.rowActions,
    TourStep.listMenu,
  ]),

  /// An inventory's stock controls, the first time an inventory shows a row.
  inventory([TourStep.stockStepper, TourStep.stockAmount]),

  /// A shopping trip's swipes, the first time a trip shows a row.
  trip([TourStep.tripCheck, TourStep.tripDrop]),

  /// The add bar's expand button, the first time it shows.
  expand([TourStep.composeExpand]),

  /// The list menu's grid, the first time it opens.
  gridMenu([TourStep.gridMenu]),

  /// Selecting, the first time something is selected.
  selection([TourStep.selection]);

  const Tour(this.steps);

  final List<TourStep> steps;

  /// The tours that wait for their screen or feature to show, rather than
  /// being asked for.
  static const pageTours = [inventory, trip, expand, gridMenu, selection];
}

/// The tours: each spotlights a real screen one control at a time, and each
/// step moves on once the person does what it describes, or presses Next.
///
/// The screens' own widgets take part through [TourTarget], and report what
/// was done with [reached].
class AppTour {
  AppTour._();

  static final instance = AppTour._();

  final Map<TourStep, GlobalKey> _keys = {
    for (final step in TourStep.values)
      step: GlobalKey(debugLabel: 'tour.${step.name}'),
  };

  bool _listPending = false;
  ({Tour tour, List<TourStep> steps, ShowCaseWidgetState showcase})? _running;

  /// Whether a tour is on screen.
  bool get isRunning {
    final showcase = _running?.showcase;
    return showcase != null && showcase.mounted && showcase.isShowcaseRunning;
  }

  /// The tour on screen, if any.
  Tour? get runningTour => isRunning ? _running!.tour : null;

  bool get _hasPending =>
      _listPending || PrefsService.instance.pendingTours.isNotEmpty;

  /// Asks for the list tour. It starts as soon as a list is on screen, which
  /// on a cold start can be a moment after home first appears.
  void request() {
    _listPending = true;
    _tryStart();
  }

  /// The list tour now, and each page tour the next time its page shows.
  void requestAll() {
    unawaited(
      PrefsService.instance.setPendingTours({
        for (final tour in Tour.pageTours) tour.name,
      }),
    );
    request();
  }

  void _tryStart() {
    if (isRunning) return;
    final pending = PrefsService.instance.pendingTours;
    for (final tour in Tour.values) {
      final wanted = tour == Tour.list
          ? _listPending
          : pending.contains(tour.name);
      if (wanted && _start(tour)) return;
    }
  }

  /// Starts [tour] in the scope its targets are in, once they're on screen.
  bool _start(Tour tour) {
    final mounted = [
      for (final step in tour.steps)
        if (_keys[step]!.currentContext != null) step,
    ];
    // The list tour opens on the switcher and its row steps can mount
    // partway, after an item is added; a page tour shows what its row has.
    final steps = tour == Tour.list ? tour.steps : mounted;
    if (mounted.isEmpty || !mounted.contains(steps.first)) return false;
    final context = _keys[steps.first]!.currentContext!;
    // A page under another screen, such as home under About, would run the
    // tour out of sight.
    if (!(ModalRoute.isCurrentOf(context) ?? true)) return false;
    final showcase = context.findAncestorStateOfType<ShowCaseWidgetState>();
    if (showcase == null || !showcase.mounted) return false;
    if (tour == Tour.list) _listPending = false;
    _running = (tour: tour, steps: steps, showcase: showcase);
    showcase.startShowCase(
      [for (final step in steps) _keys[step]!],
      force: true,
      // Lets the screen finish its entrance before it dims.
      delay: const Duration(milliseconds: 400),
    );
    return true;
  }

  void _ended() {
    final tour = _running?.tour;
    if (tour != null && tour != Tour.list) {
      unawaited(
        PrefsService.instance.setPendingTours(
          PrefsService.instance.pendingTours.difference({tour.name}),
        ),
      );
    }
  }

  /// Tells the tour [step]'s action was done, so it moves on if that step is
  /// showing. Returns whether it was.
  bool reached(TourStep step, {Duration settle = Duration.zero}) {
    final running = _running;
    if (running == null || !isRunning) return false;
    final showcase = running.showcase;
    final index = showcase.currentIndex;
    if (index == null ||
        index >= running.steps.length ||
        running.steps[index] != step) {
      return false;
    }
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

/// Holds the tours whose targets are in [child], in an overlay of its own so
/// that a sheet or menu opened during a step lands above the dimmed screen,
/// not under it.
class AppTourScope extends StatefulWidget {
  final Widget child;

  /// Called once a tour here has ended, finished or skipped.
  final ValueChanged<Tour>? onEnded;

  const AppTourScope({super.key, required this.child, this.onEnded});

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

  void _ended() {
    final tour = AppTour.instance._running?.tour;
    AppTour.instance._ended();
    if (tour != null) widget.onEnded?.call(tour);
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
      onFinish: _ended,
      onDismiss: (_) => _ended(),
      builder: widget.child,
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

/// A step's footer: how far along the tour is, then Back, Skip and Next, with
/// Next the one that stands out. The last step trades Skip and Next for Done.
class _TourActions extends StatelessWidget {
  const _TourActions();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final running = AppTour.instance._running;
    final index = running?.showcase.currentIndex ?? 0;
    final total = running?.steps.length ?? 1;
    final last = index == total - 1;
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
            text: !last
                ? null
                : running?.tour == Tour.list
                ? m.onboarding.done
                : m.tour.gotIt,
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

/// Marks the row the tours spotlight, so controls inside it can mark
/// themselves as steps too.
class TourRow extends InheritedWidget {
  const TourRow({super.key, required super.child});

  /// Whether [context] is inside the spotlit row.
  static bool of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<TourRow>() != null;

  @override
  bool updateShouldNotify(TourRow oldWidget) => false;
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

  /// When false, [child] alone, as outside a tour.
  final bool enabled;

  const TourTarget({
    super.key,
    required this.step,
    required this.child,
    this.completesOnTap = false,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled ||
        !TourActiveScope.of(context) ||
        context.findAncestorStateOfType<ShowCaseWidgetState>() == null) {
      return child;
    }
    // Rebuilds when the page comes back to the front, to try again then.
    ModalRoute.isCurrentOf(context);
    if (AppTour.instance._hasPending) {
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
      TourStep.stockStepper => (t.stockStepperTitle, t.stockStepperBody),
      TourStep.stockAmount => (t.stockAmountTitle, t.stockAmountBody),
      TourStep.tripCheck => (
        t.tripCheckTitle,
        pointer ? t.tripCheckBodyPointer : t.tripCheckBodyTouch,
      ),
      TourStep.tripDrop => (
        t.tripDropTitle,
        pointer ? t.tripDropBodyPointer : t.tripDropBodyTouch,
      ),
      TourStep.composeExpand => (t.expandTitle, t.expandBody),
      TourStep.gridMenu => (t.gridMenuTitle, t.gridMenuBody),
      TourStep.selection => (
        t.selectionTitle,
        pointer ? t.selectionBodyPointer : t.selectionBodyTouch,
      ),
    };
    return Showcase(
      key: AppTour.instance._keys[step]!,
      title: title,
      description: body,
      disableDefaultTargetGestures: true,
      targetPadding: const EdgeInsets.all(4),
      targetBorderRadius: BorderRadius.circular(12),
      child: completesOnTap
          ? Listener(
              onPointerUp: (_) => AppTour.instance.reached(step),
              child: child,
            )
          : child,
    );
  }
}
