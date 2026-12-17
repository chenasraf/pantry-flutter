import 'dart:async';

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/api_client.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/cache_store.dart';
import 'services/background_notification_task.dart';
import 'package:pantry_core/services/cert_trust_service.dart';
import 'package:pantry_core/services/diagnostic_log.dart';
import 'package:pantry_core/services/locale_service.dart';
import 'services/localizations_delegates.dart';
import 'package:pantry_core/services/category_service.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/custom_field_service.dart';
import 'package:pantry_core/services/house_service.dart';
import 'package:pantry_core/services/item_memory_service.dart';
import 'services/image_cache_service.dart';
import 'package:pantry_core/services/label_service.dart';
import 'services/list_link_service.dart';
import 'services/local_notifications_service.dart';
import 'package:pantry_core/services/nn_localizations.dart';
import 'package:pantry_core/services/shopping_service.dart';
import 'package:pantry_core/services/store_service.dart';
import 'package:pantry_core/services/note_service.dart';
import 'package:pantry_core/services/photo_service.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/reachability_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'services/share_intent_service.dart';
import 'services/unified_push_service.dart';
import 'services/wear_mirror_host.dart';
import 'services/wear_appearance_host.dart';
import 'services/wear_pairing_host.dart';
import 'services/wear_relay_host.dart';
import 'services/widget_link_service.dart';
import 'services/checklist_widget_service.dart';
import 'package:pantry_core/services/theming_service.dart';
import 'package:pantry_core/services/user_prefs_service.dart';
import 'services/widget_interactivity.dart';
import 'services/widget_service.dart';
import 'services/widget_theme.dart';
import 'services/window_service.dart';
import 'theme/app_theme.dart';
import 'package:pantry_core/sync/sync_drop_notices.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry_core/widgets/legacy_material_bridge.dart';
import 'utils/app_toast.dart';
import 'utils/form_factor.dart';
import 'views/home/home_view.dart';
import 'views/login/login_view.dart';
import 'views/notifications_intro/notifications_intro_view.dart';
import 'views/onboarding/app_tour.dart';
import 'views/onboarding/onboarding_pages.dart';
import 'views/widget/checklist_widget_config_view.dart';
import 'views/widget/widget_config_view.dart';
import 'widgets/mac_title_bar.dart';
import 'widgets/server_redirect_banner.dart';
import 'widgets/session_expired_banner.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

/// Suppress a burst of 403 toasts (e.g. SyncManager flushing several queued
/// ops that all violate the same revoked permission) down to one.
DateTime? _lastForbiddenToast;

void _showPermissionDeniedToast() {
  final now = DateTime.now();
  if (_lastForbiddenToast != null &&
      now.difference(_lastForbiddenToast!) < const Duration(seconds: 3)) {
    return;
  }
  _lastForbiddenToast = now;
  showAppToast(message: m.common.permissionDenied, kind: ToastKind.error);
}

void _showSyncDropToast(SyncDropReport report) {
  showAppToast(
    message: report.message,
    kind: ToastKind.error,
    duration: const Duration(seconds: 8),
    action: ToastAction(
      label: m.sync.retry,
      onPressed: () => SyncDropNotices.instance.retry(report),
    ),
  );
}

/// Resolved at startup from `package_info_plus`. Defaulted to the bundled
/// onboarding baseline so anything that reads it before main() finishes still
/// has a sane value to compare against.
String appVersion = kAppOnboardingFirstVersion;

/// Initial routes the native widget-config activities launch their Flutter
/// engines with. The matching lean config app runs instead of the full app.
const kWidgetConfigRoutePrefix = '/widget-config/';
const kChecklistWidgetConfigRoutePrefix = '/checklist-widget-config/';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  // A push that arrives with no app engine alive starts this one headless.
  if (args.contains(unifiedPushBackgroundArg)) {
    await runUnifiedPushBackground();
    return;
  }
  // Ahead of the config-app branch below: those engines draw item tiles too,
  // and core's providers have no store until one is installed.
  ImageCacheService.instance.install();

  // The widget-config activities run this same entrypoint in their own engines;
  // branch to the matching lean selector app instead of the full app.
  final initialRoute =
      WidgetsBinding.instance.platformDispatcher.defaultRouteName;
  if (initialRoute.startsWith(kChecklistWidgetConfigRoutePrefix)) {
    await _runChecklistWidgetConfigApp(initialRoute);
    return;
  }
  if (initialRoute.startsWith(kWidgetConfigRoutePrefix)) {
    await _runWidgetConfigApp(initialRoute);
    return;
  }

  // After the config-app branches: those engines run beside this one, and two
  // processes appending to one file would interleave their lines.
  unawaited(DiagnosticLog.instance.init());
  DiagnosticLog.instance.installErrorHandlers();

  if (kDebugMode) {
    WakelockPlus.enable();
  }

  // intl ships no Nynorsk (nn) data, so register it before the first frame or
  // the nn localization delegates throw when building their DateFormats.
  registerNnLocaleData();

  // Independent platform-channel reads run concurrently to roughly halve
  // cold-start wall-clock on the pre-frame critical path.
  await Future.wait([
    AuthService.instance.loadCredentials(),
    PrefsService.instance.load(),
    CertTrustService.instance.load(),
    LocalNotificationsService.instance.init(),
    PackageInfo.fromPlatform().then((info) => appVersion = info.version),
  ]);
  DiagnosticLog.instance.info('app', 'Started $appVersion');
  // Ahead of the rest of startup: on macOS the window is waiting on this to
  // appear at all, and every desktop wants its frame settled before the first
  // frame is painted into it.
  await WindowService.instance.restore();
  InputKindService.instance.attach();
  // Install pinned-cert HttpOverrides before any HTTP call fires so user-trusted
  // self-signed certs are accepted from the first request (fetches start below).
  CertTrustService.instance.install();
  // Seed the auth profile from cache so display name / server language / first
  // day of week are available on first frame without waiting for the network.
  AuthService.instance.hydrateFromCache();
  UserPrefsService.instance.init();
  ThemingService.instance.loadCached();

  if (AuthService.instance.isLoggedIn) {
    // Awaited: the home view needs these on first frame to avoid an empty flash.
    await Future.wait([
      HouseService.instance.cache.load(),
      CategoryService.instance.cache.load(),
      ItemMemoryService.instance.cache.load(),
      StoreService.instance.cache.load(),
      LabelService.instance.cache.load(),
      CustomFieldService.instance.cache.load(),
      ChecklistService.instance.cache.load(),
      ShoppingService.instance.cache.load(),
      PhotoService.instance.cache.load(),
      NoteService.instance.cache.load(),
      ServerVersionService.instance.loadCached(),
      SyncManager.instance.init(),
    ]);
    // Network-bound refreshes kept off the critical path; the cached theme color
    // already drives the initial paint. ServerVersionService must land before
    // ThemingService — on NC ≥ 34 the theme color comes from the cached
    // capabilities `theming` block.
    //
    // Exception: with unseen onboarding pending, await the capabilities fetch
    // (short timeout so offline launches still proceed) so onboarding's
    // server-version checks don't fire off stale cached capabilities.
    if (hasPendingOnboardingCandidates(
      PrefsService.instance.lastSeenOnboardingVersion,
    )) {
      await ServerVersionService.instance.fetch().timeout(
        const Duration(seconds: 2),
        onTimeout: () {},
      );
      unawaited(ThemingService.instance.fetchTheme());
    } else {
      unawaited(
        ServerVersionService.instance.fetch().then(
          (_) => ThemingService.instance.fetchTheme(),
        ),
      );
    }
    // Re-apply the locale once the user profile lands — if there's no saved
    // locale pref, the effective locale falls back to the Nextcloud user
    // language, which isn't known until [refreshUserState] completes.
    unawaited(
      AuthService.instance.refreshUserState().then(
        (_) => LocaleService.instance.apply(),
      ),
    );
    // Refresh each home-screen widget's payload from caches — item counts and
    // rows drift as the user checks things off, and a fresh install wipes
    // HomeWidgetPreferences. Also resyncs the launcher quick actions.
    unawaited(WidgetService.instance.refreshAll());
    unawaited(ChecklistWidgetService.instance.refreshAll());
    unawaited(
      UnifiedPushService.instance.init().then(
        (_) => applyNotificationDelivery(),
      ),
    );
    // Answers a paired watch for as long as this process lives. It hides
    // itself on a build with no Data Layer, so there is nothing to gate here.
    unawaited(WearMirrorHost.instance.init());
  }
  LocaleService.instance.apply();
  ApiClient.onForbidden = _showPermissionDeniedToast;
  SyncDropNotices.instance
    ..start()
    ..reports.listen(_showSyncDropToast);
  // A debounced cache write needs somewhere to land before the process goes,
  // and a queue waiting out a backoff needs telling when a link returns.
  CacheStore.installPauseCheckpoint();
  ReachabilityService.instance.start();
  unawaited(ShareIntentService.instance.init());
  WidgetLinkService.instance.init();
  unawaited(ListLinkService.instance.init());
  // Unconditional, unlike the mirror: a watch asking a signed-out phone is the
  // likeliest failure of the whole flow, and the refusal that stops it
  // retrying is the one answer a phone with no credential can still give.
  // Then say how this phone draws itself, which only means anything once the
  // pairing host knows whether there is a watch to say it to.
  // The relay joins them for the same reason the appearance host does: it
  // serves the paired watch only, so it has nothing to answer until the
  // pairing host knows who that is.
  unawaited(
    WearPairingHost.instance.init().then((_) async {
      await WearAppearanceHost.instance.init();
      await WearRelayHost.instance.init();
    }),
  );
  registerWidgetInteractivity();
  runApp(const PantryApp());
}

/// Load just enough (auth + list caches + theme/locale) for a widget-config
/// engine to render and save, then run [home] in a minimal themed app.
Future<void> _runConfigApp(Widget home) async {
  registerNnLocaleData();
  await Future.wait([
    AuthService.instance.loadCredentials(),
    PrefsService.instance.load(),
    CertTrustService.instance.load(),
  ]);
  CertTrustService.instance.install();
  AuthService.instance.hydrateFromCache();
  ThemingService.instance.loadCached();
  await Future.wait([
    HouseService.instance.cache.load(),
    ChecklistService.instance.cache.load(),
    CategoryService.instance.cache.load(),
    StoreService.instance.cache.load(),
    LabelService.instance.cache.load(),
  ]);
  LocaleService.instance.apply();
  runApp(_LeanConfigApp(home: home));
}

Future<void> _runWidgetConfigApp(String route) async {
  final id = int.tryParse(route.substring(kWidgetConfigRoutePrefix.length));
  await _runConfigApp(WidgetConfigView(appWidgetId: id ?? -1));
}

Future<void> _runChecklistWidgetConfigApp(String route) async {
  final id = int.tryParse(
    route.substring(kChecklistWidgetConfigRoutePrefix.length),
  );
  await _runConfigApp(ChecklistWidgetConfigView(appWidgetId: id ?? -1));
}

/// Minimal MaterialApp wrapper for the widget-config screens, themed and
/// localised like the main app for a consistent look.
class _LeanConfigApp extends StatelessWidget {
  final Widget home;

  const _LeanConfigApp({required this.home});

  @override
  Widget build(BuildContext context) {
    final color = ThemingService.instance.effectiveColor;
    return Directionality(
      textDirection: LocaleService.instance.textDirection,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: LocaleService.instance.effectiveLocale,
        supportedLocales: supportedLocales,
        localizationsDelegates: localizationsDelegates,
        theme: buildAppTheme(color, Brightness.light),
        darkTheme: buildAppTheme(color, Brightness.dark),
        themeMode: ThemingService.instance.themeMode,
        builder: (_, child) => LegacyMaterialBridge(child: child!),
        // The engine's initial route is the deep config path (e.g.
        // /checklist-widget-config/131); resolve any route to [home] so it
        // isn't reported as an unresolved initial route.
        onGenerateInitialRoutes: (_) => [
          MaterialPageRoute(builder: (_) => home),
        ],
        onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => home),
      ),
    );
  }
}

class PantryApp extends StatefulWidget {
  const PantryApp({super.key});

  @override
  State<PantryApp> createState() => PantryAppState();
}

class _EscapePopWrapper extends StatelessWidget {
  final Widget child;
  const _EscapePopWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: const <ShortcutActivator, Intent>{
        SingleActivator(LogicalKeyboardKey.escape): _PopRouteIntent(),
      },
      child: Actions(
        actions: <Type, Action<Intent>>{_PopRouteIntent: _PopRouteAction()},
        child: child,
      ),
    );
  }
}

class _PopRouteIntent extends Intent {
  const _PopRouteIntent();
}

class _PopRouteAction extends Action<_PopRouteIntent> {
  @override
  Object? invoke(covariant _PopRouteIntent intent) {
    final nav = rootNavigatorKey.currentState;
    if (nav?.canPop() == true) {
      nav!.maybePop();
    }
    return null;
  }
}

class PantryAppState extends State<PantryApp> with WidgetsBindingObserver {
  bool _isLoggedIn = AuthService.instance.isLoggedIn;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    LocaleService.instance.addListener(_rebuild);
    ThemingService.instance.addListener(_rebuild);
    // Re-push the widget theme after first frame — at startup the platform
    // brightness can briefly report a stale value.
    PrefsService.instance.addListener(_pushWidgetTheme);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      invalidateWidgetTheme();
      unawaited(pushWidgetTheme());
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    LocaleService.instance.removeListener(_rebuild);
    ThemingService.instance.removeListener(_rebuild);
    PrefsService.instance.removeListener(_pushWidgetTheme);
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    invalidateWidgetTheme();
    unawaited(pushWidgetTheme());
  }

  void _pushWidgetTheme() => unawaited(pushWidgetTheme());

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Re-sync widget data from the foreground isolate — background
      // workers can't reliably resolve platform brightness, and item counts
      // drift as lists change.
      invalidateWidgetTheme();
      unawaited(pushWidgetTheme());
      unawaited(WidgetService.instance.refreshAll());
      unawaited(ChecklistWidgetService.instance.refreshAll());
    }
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  /// Pick the next route for a logged-in user: the notifications intro, then
  /// home. The tour and What's new run over home itself.
  String _nextPostLoginRoute() {
    if (!PrefsService.instance.notificationsIntroSeen) {
      return '/notifications-intro';
    }
    return '/home';
  }

  /// True while the re-authentication screen the banner offers is on the stack.
  bool _reauthOpen = false;

  /// Re-authentication keeps the user where they were: the sign-in screen is
  /// pushed over the app and popped on success, so the caches, the open route
  /// and the held sync queue all survive the round trip.
  Future<void> _onReauthRequested() async {
    final navigator = rootNavigatorKey.currentState;
    if (navigator == null) return;
    setState(() => _reauthOpen = true);
    await navigator.push(
      MaterialPageRoute(
        builder: (_) => LoginView(
          onLoginSuccess: () async {
            await ServerVersionService.instance.fetch();
            await ThemingService.instance.fetchTheme();
            navigator.pop();
          },
        ),
      ),
    );
    if (mounted) setState(() => _reauthOpen = false);
  }

  Future<void> _onLoginSuccess() async {
    await ServerVersionService.instance.fetch();
    await ThemingService.instance.fetchTheme();
    _isLoggedIn = true;
    rootNavigatorKey.currentState?.pushReplacementNamed(_nextPostLoginRoute());
    if (mounted) setState(() {});
  }

  void _onIntroDone() {
    rootNavigatorKey.currentState?.pushReplacementNamed('/home');
  }

  /// Cold-start widget for a logged-in user. Mirrors [_nextPostLoginRoute] but
  /// returns a widget instead of a route name so it can plug directly into
  /// `onGenerateInitialRoutes`.
  Widget _resolveLoggedInInitial() {
    final route = _nextPostLoginRoute();
    switch (route) {
      case '/notifications-intro':
        return NotificationsIntroView(onDone: _onIntroDone);
      default:
        return HomeView(onLogout: _onLogout);
    }
  }

  Future<void> _onLogout() async {
    await UnifiedPushService.instance.disable();
    await cancelBackgroundNotificationPoll();
    await LocalNotificationsService.instance.cancelAll();
    await AuthService.instance.logout();
    ThemingService.instance.clear();
    ServerVersionService.instance.clear();
    WearMirrorHost.instance.forget();
    await Future.wait([
      PrefsService.instance.clear(),
      HouseService.instance.cache.clear(),
      CategoryService.instance.cache.clear(),
      ItemMemoryService.instance.clear(),
      StoreService.instance.cache.clear(),
      LabelService.instance.cache.clear(),
      CustomFieldService.instance.cache.clear(),
      ChecklistService.instance.cache.clear(),
      ShoppingService.instance.cache.clear(),
      PhotoService.instance.cache.clear(),
      NoteService.instance.cache.clear(),
      ImageCacheService.instance.manager.emptyCache(),
      SyncManager.instance.reset(),
    ]);
    _isLoggedIn = false;
    rootNavigatorKey.currentState?.pushReplacementNamed('/login');
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final color = ThemingService.instance.effectiveColor;
    final locale = LocaleService.instance.effectiveLocale;
    return ChangeNotifierProvider<PrefsService>.value(
      value: PrefsService.instance,
      child: Directionality(
        textDirection: LocaleService.instance.textDirection,
        child: MaterialApp(
          // Key on an explicit-change counter, not the locale value: a
          // background locale re-resolution must update translations in place,
          // not rebuild the navigator and close whatever route is open.
          key: ValueKey(LocaleService.instance.revision),
          debugShowCheckedModeBanner: false,
          navigatorKey: rootNavigatorKey,
          locale: locale,
          supportedLocales: supportedLocales,
          localizationsDelegates: localizationsDelegates,
          title: m.common.appTitle,
          theme: buildAppTheme(color, Brightness.light),
          darkTheme: buildAppTheme(color, Brightness.dark),
          themeMode: ThemingService.instance.themeMode,
          builder: (context, child) {
            if (child == null) return const SizedBox.shrink();
            final wrapped = PlatformInfo.isDesktopHost
                ? _EscapePopWrapper(child: child)
                : child;
            // The title bar is the window's own chrome and stands outside the
            // app: above the toasts, which belong to what the app is doing.
            return LegacyMaterialBridge(
              child: InputKindScope(
                child: MacTitleBar(
                  // Outermost within the app, so a toast floats over routes,
                  // sheets and dialogs alike. It owns the overlay the toasts
                  // are inserted into, and sets the text direction for
                  // everything under it.
                  child: AppToastHost(
                    textDirection: LocaleService.instance.textDirection,
                    child: SessionExpiredBanner(
                      suppressed: _reauthOpen,
                      onSignIn: _onReauthRequested,
                      child: ServerRedirectBanner(
                        suppressed: _reauthOpen,
                        onSignIn: _onReauthRequested,
                        // For tips on what opens in a route of its own, such
                        // as a menu's sheet or popover. Home and the shopping
                        // trip hold their own, so a sheet opened during their
                        // tours lands above the dimming.
                        child: AppTourScope(child: wrapped),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
          onGenerateInitialRoutes: (initialRoute) => [
            MaterialPageRoute(
              builder: (_) => _isLoggedIn
                  ? _resolveLoggedInInitial()
                  : LoginView(onLoginSuccess: _onLoginSuccess),
            ),
          ],
          onGenerateRoute: (settings) {
            switch (settings.name) {
              case '/home':
                return MaterialPageRoute(
                  builder: (_) => HomeView(onLogout: _onLogout),
                );
              case '/notifications-intro':
                return MaterialPageRoute(
                  builder: (_) => NotificationsIntroView(onDone: _onIntroDone),
                );
              case '/login':
              default:
                return MaterialPageRoute(
                  builder: (_) => LoginView(onLoginSuccess: _onLoginSuccess),
                );
            }
          },
        ),
      ),
    );
  }
}
