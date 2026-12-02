import 'package:flutter/material.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry/widgets/adaptive_panel.dart';
import 'onboarding_pages.dart';
import 'pages/welcome_page.dart';

/// The full-screen first-run tour. On Skip or Done it records [appVersion] as
/// seen, so neither the tour nor this version's What's new shows again; a
/// [replay] leaves that record alone.
class OnboardingView extends StatelessWidget {
  final String appVersion;
  final VoidCallback onDone;
  final bool replay;

  const OnboardingView({
    super.key,
    required this.appVersion,
    required this.onDone,
    this.replay = false,
  });

  /// Plays the tour again over the current screen.
  static Future<void> replayTour(BuildContext context) =>
      Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (context) => OnboardingView(
            appVersion: '',
            replay: true,
            onDone: () => Navigator.of(context).pop(),
          ),
        ),
      );

  Future<void> _finish() async {
    if (!replay) {
      await PrefsService.instance.setLastSeenOnboardingVersion(
        onboardingMarkSeenVersion(appVersion),
      );
    }
    onDone();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // Intercept back instead of popping the route (on Android that would
      // close the app during onboarding cold-start). Treat back as Skip.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _finish();
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: kOnboardingChromeMaxWidth,
              ),
              child: OnboardingPager(
                pages: [
                  (_) => const WelcomeOnboardingPage(isNewUser: true),
                  ...resolveTourPages(),
                ],
                onDone: _finish,
                doneLabel: m.onboarding.done,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows What's new to someone updating from an older version, once: the
/// version is recorded as seen when it opens, so closing the app halfway
/// through doesn't bring it back.
Future<void> showWhatsNewIfPending(
  BuildContext context, {
  required String appVersion,
}) async {
  final prefs = PrefsService.instance;
  final pages = resolveWhatsNewPages(prefs.lastSeenOnboardingVersion);
  if (pages.isEmpty) return;
  await prefs.setLastSeenOnboardingVersion(
    onboardingMarkSeenVersion(appVersion),
  );
  if (!context.mounted) return;
  await showWhatsNew(context, pages);
}

/// Shows [pages] as What's new, a sheet on a narrow touch screen and a dialog
/// elsewhere. Defaults to the newest version's pages.
Future<void> showWhatsNew(BuildContext context, [List<WidgetBuilder>? pages]) {
  final shown = pages ?? resolveLatestWhatsNewPages();
  if (shown.isEmpty) return Future.value();
  return showSheetOrDialog<void>(
    context,
    maxWidth: kOnboardingChromeMaxWidth,
    builder: (context) => SizedBox(
      height: (MediaQuery.sizeOf(context).height * 0.85).clamp(0, 720),
      child: OnboardingPager(
        title: m.onboarding.welcomeUpdateTitle,
        pages: shown,
        onDone: () => Navigator.of(context).pop(),
        doneLabel: m.common.closeDialog,
      ),
    ),
  );
}

/// Steps through [pages] with a progress bar, Back and Next. Skip, or the ✕
/// when there's a [title], ends it early through [onDone], the same as the
/// last page's [doneLabel] button.
class OnboardingPager extends StatefulWidget {
  final List<WidgetBuilder> pages;
  final VoidCallback onDone;
  final String doneLabel;

  /// Heads the pager in place of the step count, for a pager shown over the
  /// app rather than in place of it.
  final String? title;

  const OnboardingPager({
    super.key,
    required this.pages,
    required this.onDone,
    required this.doneLabel,
    this.title,
  });

  @override
  State<OnboardingPager> createState() => _OnboardingPagerState();
}

class _OnboardingPagerState extends State<OnboardingPager> {
  final _pageCtrl = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  bool get _isLast => _index == widget.pages.length - 1;

  void _next() {
    if (_isLast) {
      widget.onDone();
      return;
    }
    _pageCtrl.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final ob = m.onboarding;
    final total = widget.pages.length;
    final title = widget.title;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 8, 8),
          child: Row(
            children: [
              Expanded(
                child: title != null
                    ? Text(
                        title,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      )
                    : Text(
                        ob.stepLabel(_index + 1, total),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: cs.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
              if (title != null)
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: widget.onDone,
                )
              else
                TextButton(onPressed: widget.onDone, child: Text(ob.skip)),
            ],
          ),
        ),
        if (total > 1)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _StepProgress(current: _index + 1, total: total),
          ),
        Expanded(
          child: PageView.builder(
            controller: _pageCtrl,
            onPageChanged: (i) => setState(() => _index = i),
            itemCount: total,
            itemBuilder: (ctx, i) => _CenteredPage(child: widget.pages[i](ctx)),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 20),
          child: Row(
            children: [
              if (_index > 0)
                TextButton(
                  onPressed: () => _pageCtrl.previousPage(
                    duration: const Duration(milliseconds: 240),
                    curve: Curves.easeOutCubic,
                  ),
                  style: TextButton.styleFrom(minimumSize: const Size(0, 52)),
                  child: Text(ob.back),
                ),
              const Spacer(),
              FilledButton(
                onPressed: _next,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(140, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(_isLast ? widget.doneLabel : ob.next),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Caps the stepper chrome (header row, progress bar, footer buttons) so it
/// doesn't stretch edge-to-edge on tablet / desktop windows.
const double kOnboardingChromeMaxWidth = 640;

/// Caps a single onboarding page's content narrower than the chrome — keeps
/// body copy at a comfortable reading width on large screens.
const double kOnboardingPageMaxWidth = 460;

/// Vertically-centers a page's content inside the PageView slot, while still
/// allowing it to scroll if the content is taller than the viewport. Pages
/// themselves return their content without an outer scroll view.
class _CenteredPage extends StatelessWidget {
  final Widget child;

  const _CenteredPage({required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, c) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: c.maxHeight),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: kOnboardingPageMaxWidth,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [child],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Thin segmented progress bar — one rounded segment per step, filled left to
/// right as the user advances.
class _StepProgress extends StatelessWidget {
  final int current;
  final int total;

  const _StepProgress({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      height: 4,
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                decoration: BoxDecoration(
                  color: i < current ? cs.primary : cs.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            if (i < total - 1) const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }
}
