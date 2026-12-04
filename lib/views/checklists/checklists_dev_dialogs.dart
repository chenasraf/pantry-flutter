import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry/views/onboarding/app_tour.dart';
import 'package:pantry/views/onboarding/onboarding_pages.dart';

/// A platform the onboarding preview can stand in for.
enum DevOnboardingPlatform {
  android(OnboardingAudience(isAndroid: true, isDesktop: false), touch: true),
  iphone(OnboardingAudience(isAndroid: false, isDesktop: false), touch: true),
  desktop(OnboardingAudience(isAndroid: false, isDesktop: true), touch: false);

  const DevOnboardingPlatform(this.audience, {required this.touch});

  final OnboardingAudience audience;

  /// Whether the preview lays the app out for touch rather than a pointer.
  final bool touch;

  static DevOnboardingPlatform get current => PlatformInfo.isAndroidPhone
      ? android
      : PlatformInfo.isDesktop
      ? desktop
      : iphone;

  String get label => switch (this) {
    android => m.onboarding.dev.platformAndroid,
    iphone => m.onboarding.dev.platformIphone,
    desktop => m.onboarding.dev.platformDesktop,
  };
}

/// Result type for [ChecklistsDevLastSeenPickerDialog]. Carrying a wrapper
/// instead of a raw `String?` lets the dialog return "never seen" (null)
/// distinctly from dismissal.
class ChecklistsDevLastSeenChoice {
  /// `null` means simulate a brand-new user (no version seen yet).
  final String? value;

  final DevOnboardingPlatform platform;

  const ChecklistsDevLastSeenChoice(this.value, this.platform);
}

class ChecklistsDevLastSeenPickerDialog extends StatefulWidget {
  const ChecklistsDevLastSeenPickerDialog({super.key});

  @override
  State<ChecklistsDevLastSeenPickerDialog> createState() =>
      _ChecklistsDevLastSeenPickerDialogState();
}

class _ChecklistsDevLastSeenPickerDialogState
    extends State<ChecklistsDevLastSeenPickerDialog> {
  DevOnboardingPlatform _platform = DevOnboardingPlatform.current;

  String _summary(String version) {
    final dev = m.onboarding.dev;
    final lastSeen = onboardingPreviewLastSeen(version);
    final pages = resolveWhatsNewPages(
      lastSeen,
      audience: _platform.audience,
    ).length;
    final tours = Tour.upgradeToursAfter(lastSeen).length;
    return [
      pages == 0 ? dev.previewNoPages : dev.previewPages(pages),
      if (tours > 0) dev.previewTours(tours),
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final dev = m.onboarding.dev;
    final small = Theme.of(context).textTheme.bodySmall;
    return SimpleDialog(
      title: Text(dev.pickLastSeenTitle),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
          child: Text(dev.pickLastSeenBody, style: small),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
          child: SegmentedButton<DevOnboardingPlatform>(
            segments: [
              for (final platform in DevOnboardingPlatform.values)
                ButtonSegment(value: platform, label: Text(platform.label)),
            ],
            selected: {_platform},
            showSelectedIcon: false,
            onSelectionChanged: (picked) =>
                setState(() => _platform = picked.single),
          ),
        ),
        _option(null, dev.neverSeen, dev.previewNewUser),
        for (final version in kDevOnboardingPickableVersions)
          _option(version, version, _summary(version)),
      ],
    );
  }

  Widget _option(String? version, String title, String summary) =>
      SimpleDialogOption(
        onPressed: () => Navigator.of(
          context,
        ).pop(ChecklistsDevLastSeenChoice(version, _platform)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title),
            Text(summary, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      );
}
