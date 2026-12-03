import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/views/about/about_view.dart';
import 'package:pantry/views/notifications/notifications_controller.dart';
import 'package:pantry/widgets/sync_status.dart';
import 'package:pantry/widgets/unread_badge.dart';

/// The avatar, badged with unread notifications and the sync state, opening
/// the menu with notifications, houses, settings and the account.
class UserMenuButton extends StatelessWidget {
  final List<House> houses;
  final House? currentHouse;
  final ValueChanged<House> onHouseSelected;
  final VoidCallback onCreateHouse;
  final VoidCallback onOpenSettings;
  final VoidCallback onLogout;
  final NotificationsController notifications;
  final VoidCallback onOpenNotifications;

  /// Shows the display name beside the avatar, for an extended side rail.
  final bool showName;

  const UserMenuButton({
    super.key,
    required this.houses,
    required this.currentHouse,
    required this.onHouseSelected,
    required this.onCreateHouse,
    required this.onOpenSettings,
    required this.onLogout,
    required this.notifications,
    required this.onOpenNotifications,
    this.showName = false,
  });

  @override
  Widget build(BuildContext context) {
    final creds = AuthService.instance.credentials;
    final loginName = creds?.loginName ?? '';
    final displayName = AuthService.instance.displayName ?? loginName;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final avatarPath = isDark
        ? 'index.php/avatar/$loginName/128/dark'
        : 'index.php/avatar/$loginName/128';

    final avatar = creds != null
        ? CachedNetworkImage(
            imageUrl: '${creds.serverUrl}/$avatarPath',
            httpHeaders: creds.basicAuthHeaders,
            imageBuilder: (_, imageProvider) =>
                CircleAvatar(radius: 18, backgroundImage: imageProvider),
            errorWidget: (_, _, _) => const CircleAvatar(
              radius: 18,
              child: Icon(Icons.person, size: 22),
            ),
            placeholder: (_, _) => const CircleAvatar(
              radius: 18,
              child: Icon(Icons.person, size: 22),
            ),
          )
        : const CircleAvatar(radius: 18, child: Icon(Icons.person, size: 22));

    final theme = Theme.of(context);
    final ring = theme.appBarTheme.backgroundColor ?? theme.colorScheme.surface;
    final badgedAvatar = ListenableBuilder(
      listenable: notifications,
      builder: (context, child) => Stack(
        clipBehavior: Clip.none,
        children: [
          child!,
          if (notifications.unreadCount > 0)
            PositionedDirectional(
              top: -4,
              end: -6,
              child: UnreadBadge(
                count: notifications.unreadCount,
                ringColor: ring,
              ),
            ),
        ],
      ),
      child: SyncStatusAvatarBadge(ringColor: ring, child: avatar),
    );

    void open() => _showMenu(context, displayName, loginName, avatar);

    if (!showName) {
      return IconButton(onPressed: open, icon: badgedAvatar);
    }
    return InkWell(
      onTap: open,
      borderRadius: BorderRadius.circular(SurfaceRadius.tile),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 8),
        child: Row(
          children: [
            badgedAvatar,
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                displayName,
                style: theme.textTheme.titleSmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showMenu(
    BuildContext context,
    String displayName,
    String loginName,
    Widget avatar,
  ) async {
    final theme = Theme.of(context);
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final button = context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(Offset.zero, ancestor: overlay),
        button.localToGlobal(
          button.size.bottomRight(Offset.zero),
          ancestor: overlay,
        ),
      ),
      Offset.zero & overlay.size,
    );

    final value = await showMenu<Object>(
      context: context,
      position: position,
      constraints: const BoxConstraints(minWidth: 260, maxWidth: 320),
      items: [
        PopupMenuItem(
          enabled: false,
          padding: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SizedBox(width: 40, height: 40, child: avatar),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            loginName,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                _SyncStatusMenuRow(onRetry: () => Navigator.of(context).pop()),
              ],
            ),
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'notifications',
          child: Row(
            children: [
              const Icon(Icons.notifications_outlined, size: 18),
              const SizedBox(width: 8),
              Expanded(child: Text(m.notifications.title)),
              if (notifications.unreadCount > 0)
                UnreadBadge(count: notifications.unreadCount),
            ],
          ),
        ),
        if (houses.isNotEmpty) ...[
          const PopupMenuDivider(),
          ...houses.map(
            (house) => PopupMenuItem<House>(
              value: house,
              child: Row(
                children: [
                  if (house.id == currentHouse?.id)
                    Icon(
                      Icons.check,
                      size: 18,
                      color: theme.colorScheme.primary,
                    )
                  else
                    const SizedBox(width: 18),
                  const SizedBox(width: 8),
                  Text(house.name),
                ],
              ),
            ),
          ),
        ],
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'create_house',
          child: Row(
            children: [
              const Icon(Icons.add, size: 18),
              const SizedBox(width: 8),
              Text(m.home.createHouse),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'settings',
          child: Row(
            children: [
              const Icon(Icons.settings_outlined, size: 18),
              const SizedBox(width: 8),
              Text(m.settings.title),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'about',
          child: Row(
            children: [
              const Icon(Icons.info_outlined, size: 18),
              const SizedBox(width: 8),
              Text(m.about.title),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'logout',
          child: Row(
            children: [
              const Icon(Icons.logout, size: 18),
              const SizedBox(width: 8),
              Text(m.common.logout),
            ],
          ),
        ),
      ],
    );

    if (value == 'notifications') {
      onOpenNotifications();
    } else if (value is House) {
      onHouseSelected(value);
    } else if (value == 'create_house') {
      onCreateHouse();
    } else if (value == 'settings') {
      onOpenSettings();
    } else if (value == 'about') {
      if (context.mounted) {
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const AboutView()));
      }
    } else if (value == 'logout') {
      onLogout();
    }
  }
}

/// Sync status shown under the user details in the menu. Renders nothing when
/// there's no backlog or error to report, so the header stays compact in the
/// common case. Reactive while the menu is open, and offers a retry on error.
class _SyncStatusMenuRow extends StatelessWidget {
  /// Called after a retry is triggered, to dismiss the menu.
  final VoidCallback onRetry;

  const _SyncStatusMenuRow({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SyncStatusBuilder(
      builder: (context, status, pending, hasBacklog) {
        final info = syncStatusPresentation(
          context,
          status: status,
          pending: pending,
          hasBacklog: hasBacklog,
        );
        if (info == null) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsetsDirectional.only(top: 10),
          child: Row(
            children: [
              Icon(info.icon, size: 16, color: info.color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  info.label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              if (status == SyncStatus.error)
                TextButton(
                  onPressed: () {
                    SyncManager.instance.flushNow();
                    onRetry();
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: info.color,
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 8,
                    ),
                    minimumSize: const Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(m.sync.retry),
                ),
            ],
          ),
        );
      },
    );
  }
}
