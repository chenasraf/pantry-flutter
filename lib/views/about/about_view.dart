import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/deep_link_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry/views/onboarding/app_tour.dart';
import 'package:pantry/views/onboarding/onboarding_view.dart';
import 'package:pantry/widgets/readable_width.dart';

class AboutView extends StatefulWidget {
  const AboutView({super.key});

  @override
  State<AboutView> createState() => _AboutViewState();
}

class _AboutViewState extends State<AboutView> {
  String _version = '';

  @override
  void initState() {
    super.initState();
    PackageInfo.fromPlatform().then((info) {
      if (mounted) {
        setState(() => _version = '${info.version} (${info.buildNumber})');
      }
    });
  }

  Future<void> _launch(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  // Donations are blocked on Apple platforms by App Store policy — hide
  // the affordance there. Everywhere else (Android, web, native desktop)
  // gets the button.
  bool get _showDonation => !PlatformInfo.isIOS && !PlatformInfo.isMacOS;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final a = m.about;
    final serverVersion = ServerVersionService.instance.serverVersion;
    final pantryServerVersion = ServerVersionService.instance.pantryVersion;

    return Scaffold(
      appBar: AppBar(title: Text(a.title)),
      floatingActionButton: _showDonation
          ? FloatingActionButton.extended(
              onPressed: () => _launch('https://ko-fi.com/casraf'),
              icon: const Icon(Icons.coffee_outlined),
              label: Text(a.buyMeACoffee),
            )
          : null,
      body: ReadableWidth(
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 24, 24, 96),
          children: [
            Center(
              child: Column(
                children: [
                  SvgPicture.asset(
                    'assets/logo_icon.svg',
                    width: 96,
                    height: 96,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    m.common.appTitle,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _version,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _AboutTile(
              icon: Icons.dns_outlined,
              label: a.serverVersion,
              value: serverVersion?.toString() ?? a.versionUnknown,
            ),
            _AboutTile(
              icon: Icons.extension_outlined,
              label: a.pantryServerVersion,
              value: pantryServerVersion?.toString() ?? a.versionUnknown,
            ),
            _AboutTile(
              icon: Icons.person_outlined,
              label: a.developer,
              value: 'Chen Asraf',
            ),
            _AboutTile(
              icon: Icons.tips_and_updates_outlined,
              label: a.tour,
              onTap: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(a.tour),
                    content: Text(a.tourConfirmBody),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(m.common.cancel),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text(a.tourConfirmStart),
                      ),
                    ],
                  ),
                );
                if (confirmed != true || !context.mounted) return;
                // The list tour runs on the Lists page, under this one.
                Navigator.of(context).popUntil((route) => route.isFirst);
                DeepLinkService.instance.push(const DeepLink(tabIndex: 0));
                AppTour.instance.requestAll();
              },
            ),
            _AboutTile(
              icon: Icons.new_releases_outlined,
              label: a.whatsNew,
              onTap: () => showWhatsNew(context),
            ),
            _AboutTile(
              icon: Icons.menu_book_outlined,
              label: a.documentation,
              onTap: () => _launch('https://pantry.casraf.dev/docs'),
            ),
            _AboutTile(
              icon: Icons.code,
              label: a.repository,
              onTap: () =>
                  _launch('https://github.com/chenasraf/pantry-flutter'),
            ),
            _AboutTile(
              icon: Icons.bug_report_outlined,
              label: a.feedback,
              onTap: () =>
                  _launch('https://github.com/chenasraf/pantry-flutter/issues'),
            ),
            _AboutTile(
              icon: Icons.cloud_outlined,
              label: a.nextcloudApp,
              onTap: () => _launch('https://apps.nextcloud.com/apps/pantry'),
            ),
            _AboutTile(
              icon: Icons.privacy_tip_outlined,
              label: a.privacyPolicy,
              onTap: () => _launch('https://pantry.casraf.dev/privacy'),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback? onTap;

  const _AboutTile({
    required this.icon,
    required this.label,
    this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(label),
      subtitle: value != null
          ? Text(
              value!,
              style: onTap != null
                  ? TextStyle(color: theme.colorScheme.primary)
                  : null,
            )
          : null,
      trailing: onTap != null
          ? Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant)
          : null,
      onTap: onTap,
    );
  }
}
