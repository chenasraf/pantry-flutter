import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/shopping_reminder.dart';
import 'package:pantry_core/models/shopping_session.dart';
import 'package:pantry_core/models/store.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/entity_icons.dart';
import 'package:pantry_core/utils/store_icons.dart';

import '../checklists/checklists_controller.dart';
import '../widgets/focus_list.dart';
import '../widgets/wear_avatar.dart';
import '../widgets/wear_cta.dart';
import '../widgets/wear_mechanics.dart';
import '../widgets/wear_metrics.dart';
import '../widgets/wear_row.dart';
import 'cancel_trip_page.dart';
import 'leave_trip_page.dart';
import 'store_till_page.dart';
import 'trip_reminders_page.dart';
import 'trip_summary_page.dart';

/// Where the trip has got to: the reminders for the moment it is at, the legs
/// behind and ahead of it, and the one move it can make from here.
///
/// The call to action goes by way of the leaving shop's till, so the figure is
/// asked for while the wearer is still standing at it. Tapping a leg does not,
/// which is what makes advance reversible: any leg is a legal target there,
/// including one already walked, and a move backwards is a correction rather
/// than a checkout.
///
/// Neither call to action is held back by a dead link, though both of the
/// writes behind them are. Each opens a page that is worth reaching offline —
/// the till takes its figure into the queue, the summary reads from what the
/// trip already loaded — and each of those pages says why the one write it
/// cannot make is out of reach.
///
/// The rail already names the shop the wearer is standing in, so the page never
/// repeats it.
///
/// It does not auto-advance. Ticking the last thing off a shop's list is not
/// the same as having left it.
class ProgressionPage extends StatefulWidget {
  final ChecklistsController controller;

  /// Whether this is the page in front.
  final bool active;

  /// Whether the crown is this list's to steer: [active], and only while
  /// turning it scrolls rather than turns pages.
  final bool rotary;

  const ProgressionPage({
    super.key,
    required this.controller,
    required this.active,
    required this.rotary,
  });

  @override
  State<ProgressionPage> createState() => _ProgressionPageState();
}

class _ProgressionPageState extends State<ProgressionPage> {
  final _scroll = ScrollController();
  final _listKey = GlobalKey<SnapFocusListState>();
  final _geometry = ValueNotifier(const FocusGeometry());

  /// A route pushed over this page takes the crown with it: the detent stream
  /// is broadcast and a covered list stays mounted, so without this one turn of
  /// the bezel scrolls both.
  var _covered = false;

  /// The trip refusing to move, said above the button that asked it to and
  /// standing until the next attempt — the wearer is still looking at the leg
  /// they aimed at, and the button is what to try again.
  String? _error;

  /// A second tap while the first is still in flight would advance twice.
  var _busy = false;

  @override
  void initState() {
    super.initState();
    // Whether the last request reached the server decides both moves this page
    // offers, and it changes without the page asking anything.
    SyncManager.instance.status.addListener(_onChanged);
    unawaited(widget.controller.loadReminders());
  }

  @override
  void didUpdateWidget(ProgressionPage old) {
    super.didUpdateWidget(old);
    // Arriving on the page is the moment its reminders are worth re-reading:
    // they change on the scale of weeks, so a poll would only spend the link.
    if (widget.active && !old.active) {
      unawaited(widget.controller.loadReminders());
    }
  }

  @override
  void dispose() {
    SyncManager.instance.status.removeListener(_onChanged);
    _scroll.dispose();
    _geometry.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  ShoppingSession? get _session => widget.controller.session;

  /// The leg after the one being shopped, or null at the last of them — the
  /// same flag the phone's own call to action reads.
  int? get _nextStoreId => _session?.nextStoreId;

  Future<void> _push(Widget page) async {
    setState(() => _covered = true);
    await Navigator.of(context).push<void>(wearRoute<void>(page));
    if (mounted) setState(() => _covered = false);
  }

  /// The checklists page's rule, unchanged: a card that is not on the centre
  /// line scrolls there and nothing happens, so a mis-aim costs a scroll rather
  /// than a write.
  void _tap(int index, VoidCallback action) {
    final list = _listKey.currentState;
    if (list == null || !list.canActOn(index)) {
      list?.reveal(index);
      return;
    }
    action();
  }

  Future<void> _advanceTo(int storeId) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final moved = await widget.controller.advanceTo(storeId);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = moved ? null : m.wear.advanceFailed;
    });
  }

  /// Moving on goes through the leaving shop's till, which is in front of the
  /// wearer now and will not be again. The page is what advances; this only
  /// takes the crown back off it.
  ///
  /// A refusal is said on that page rather than carried back here — the wearer
  /// is still standing where they pressed, and so is the button they pressed.
  Future<void> _leave(int nextStoreId) async {
    setState(() {
      _covered = true;
      _error = null;
    });
    await Navigator.of(context).push<bool>(
      wearRoute<bool>(
        StoreTillPage(
          controller: widget.controller,
          storeId: _session?.activeStoreId,
          nextStoreId: nextStoreId,
        ),
      ),
    );
    if (mounted) setState(() => _covered = false);
  }

  /// Finishing goes through the summary, which doubles as the confirmation:
  /// closing is irreversible server-side, so it earns a page rather than the
  /// check's undo stroke.
  Future<void> _finish() async {
    setState(() {
      _covered = true;
      _error = null;
    });
    final closed = await Navigator.of(context).push<bool>(
      wearRoute<bool>(TripSummaryPage(controller: widget.controller)),
    );
    if (!mounted) return;
    setState(() {
      _covered = false;
      // A trip that would not close leaves the wearer back here, where the
      // button that asked is.
      if (closed == false) _error = m.wear.finishFailed;
    });
  }

  /// The reminders for the moment the trip is actually at, in the order the
  /// house put them.
  List<ShoppingReminder> get _reminders {
    final moment = _nextStoreId != null
        ? ShoppingReminderMoment.onStoreAdvance
        : ShoppingReminderMoment.onClose;
    return [
      for (final reminder in widget.controller.reminders)
        if (reminder.enabled && reminder.showOn == moment) reminder,
    ]..sort((a, b) => a.position.compareTo(b.position));
  }

  // -- The list --------------------------------------------------------------

  List<FocusElement> _elements() {
    final metrics = WearMetrics.of(context);
    final controller = widget.controller;
    final session = _session;
    final elements = <FocusElement>[];
    final reminders = _reminders;

    void row({
      IconData? icon,
      Widget? leading,
      Color tint = Colors.white70,
      required String label,
      String? value,
      bool spent = false,
      bool warning = false,
      VoidCallback? onTap,
    }) {
      // Captured as the row is added, so the order lives in one place.
      final index = elements.length;
      elements.add(
        FocusElement(
          extent: metrics.itemExtent,
          builder: (context, d) => Padding(
            padding: EdgeInsetsDirectional.only(bottom: metrics.cardGap),
            child: WearRow(
              icon: icon,
              leading: leading,
              tint: tint,
              label: label,
              value: value,
              spent: spent,
              warning: warning,
              distance: d,
              onTap: onTap == null ? null : () => _tap(index, onTap),
            ),
          ),
        ),
      );
    }

    // Who else is walking this trip, read before the reminders for it: the
    // call to action at the bottom of this page finishes the trip for all of
    // them, and a wearer has to be able to see that from here.
    final companions = controller.companions;
    if (companions.isNotEmpty) {
      row(
        leading: WearAvatarStack(
          members: [
            for (final member in companions)
              (userId: member.userId, displayName: member.displayName),
          ],
        ),
        label: m.wear.sharedTrip,
        value: companions.map((m) => m.displayName).join(', '),
        // Only a housemate who joined can step out; for the shopper who
        // started it there is no way out but finishing, so the row is a
        // statement rather than a door.
        onTap: controller.isTripStarter
            ? null
            : () => unawaited(_push(LeaveTripPage(controller: controller))),
      );
    }

    row(
      icon: Icons.notifications_none,
      label: m.shopping.remindersTitle,
      value: '${reminders.length}',
      onTap: () => unawaited(_push(TripRemindersPage(reminders: reminders))),
    );

    // An all-stores trip is one leg, walked everywhere at once: there is no
    // store to move on to.
    if (session != null && session.allStores) {
      row(
        icon: Icons.storefront,
        label: m.shopping.allItems,
        value: m.wear.hereNow,
        onTap: () {},
      );
    } else {
      final legs = session?.orderedStoreIds ?? const <int>[];
      final activeIndex = legs.indexOf(session?.activeStoreId ?? -1);
      for (var i = 0; i < legs.length; i++) {
        final id = legs[i];
        final store = controller.storeById(id);
        final here = id == session?.activeStoreId;
        row(
          icon: store == null ? EntityIcons.store : storeIcon(store.icon),
          tint: _tintOf(store),
          label: store?.name ?? m.shopping.anyStore,
          value: here ? m.wear.hereNow : null,
          spent: activeIndex >= 0 && i < activeIndex,
          onTap: here ? () {} : () => unawaited(_advanceTo(id)),
        );
      }
    }

    // Last, out of the way of the legs; the page it opens is the confirmation.
    if (ServerFeature.shoppingCancelTrip) {
      row(
        icon: Icons.cancel_outlined,
        warning: true,
        label: m.shopping.cancelTrip,
        onTap: () => unawaited(_push(CancelTripPage(controller: controller))),
      );
    }

    return elements;
  }

  static Color _tintOf(Store? store) => store == null
      ? Colors.white54
      : parseHexColor(store.color) ?? Colors.white54;

  // -- Frame -----------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final next = _nextStoreId;
    final nextStore = controller.storeById(next);
    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        children: [
          Positioned.fill(
            child: SnapFocusList(
              key: _listKey,
              controller: _scroll,
              itemExtent: WearMetrics.of(context).itemExtent,
              falloffRows: WearMetrics.falloffRows,
              rotaryActive: widget.rotary && !_covered,
              geometry: _geometry,
              underRail: true,
              elements: _elements(),
            ),
          ),
          PositionedDirectional(
            start: 0,
            end: 0,
            bottom: WearCta.insetFor(constraints.maxHeight),
            child: next != null
                ? WearCta(
                    key: const ValueKey('advance-trip'),
                    icon: Icons.arrow_forward,
                    label: m.wear.nextIs(
                      nextStore?.name ?? m.shopping.anyStore,
                    ),
                    error: _error,
                    busy: _busy,
                    onTap: () => unawaited(_leave(next)),
                  )
                : WearCta(
                    key: const ValueKey('finish-trip'),
                    icon: Icons.done_all,
                    label: m.shopping.finishTrip,
                    error: _error,
                    onTap: () => unawaited(_finish()),
                  ),
          ),
        ],
      ),
    );
  }
}
