import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/member.dart';
import 'package:pantry_core/models/share.dart';
import 'package:pantry_core/services/api_client.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/house_service.dart';
import 'package:pantry_core/services/share_service.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/widgets/member_avatar.dart';

/// Lets the user choose which house members [entityId] is shared with, and
/// whether each may view or edit it. [ownerUid] names someone who already has
/// it, like a private list's owner, and is never offered.
///
/// Resolves to true once the shares were saved.
Future<bool> showShareEditor(
  BuildContext context, {
  required int houseId,
  required ShareEntity entity,
  required int entityId,
  String? ownerUid,
}) async {
  final saved = await showDialog<bool>(
    context: context,
    builder: (_) => ShareEditorDialog(
      houseId: houseId,
      entity: entity,
      entityId: entityId,
      ownerUid: ownerUid,
    ),
  );
  return saved ?? false;
}

class ShareEditorDialog extends StatefulWidget {
  final int houseId;
  final ShareEntity entity;
  final int entityId;
  final String? ownerUid;

  const ShareEditorDialog({
    super.key,
    required this.houseId,
    required this.entity,
    required this.entityId,
    this.ownerUid,
  });

  @override
  State<ShareEditorDialog> createState() => _ShareEditorDialogState();
}

class _ShareEditorDialogState extends State<ShareEditorDialog> {
  Map<String, Member> _members = {};
  List<ItemShare> _original = const [];
  List<ItemShare>? _shares;
  bool _loadFailed = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _members = _byUid(HouseService.instance.getCachedMembers(widget.houseId));
    _load();
  }

  static Map<String, Member> _byUid(List<Member>? members) => {
    for (final m in members ?? const <Member>[]) m.userId: m,
  };

  Future<void> _load() async {
    setState(() => _loadFailed = false);
    try {
      final (shares, members) = await (
        ShareService.instance.getShares(
          widget.houseId,
          widget.entity,
          widget.entityId,
        ),
        HouseService.instance
            .getMembers(widget.houseId)
            .then<List<Member>?>((m) => m, onError: (_) => null),
      ).wait;
      if (!mounted) return;
      setState(() {
        if (members != null) _members = _byUid(members);
        _original = shares;
        _shares = [...shares];
      });
    } catch (e) {
      debugPrint('[ShareEditor] Failed to load shares: $e');
      if (mounted) setState(() => _loadFailed = true);
    }
  }

  bool get _changed {
    final shares = _shares;
    if (shares == null) return false;
    return shares.length != _original.length ||
        !shares.toSet().containsAll(_original);
  }

  String _nameOf(String uid) => _members[uid]?.displayName ?? uid;

  List<Member> get _candidates {
    final me = AuthService.instance.knownUserId;
    final taken = {for (final s in _shares ?? const <ItemShare>[]) s.uid};
    return [
      for (final m in _members.values)
        if (m.userId != me &&
            m.userId != widget.ownerUid &&
            !taken.contains(m.userId))
          m,
    ]..sort(
      (a, b) =>
          a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()),
    );
  }

  Future<void> _add() async {
    final candidates = _candidates;
    final picked = await showDialog<Member>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(m.sharing.addTitle),
        children: [
          for (final member in candidates)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(member),
              child: Row(
                children: [
                  MemberAvatar(
                    userId: member.userId,
                    displayName: member.displayName,
                  ),
                  const SizedBox(width: 12),
                  Flexible(child: Text(member.displayName)),
                ],
              ),
            ),
        ],
      ),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _shares = [
        ...?_shares,
        ItemShare(uid: picked.userId, permission: SharePermission.view),
      ];
    });
  }

  void _setPermission(ItemShare share, SharePermission permission) {
    setState(() {
      _shares = [
        for (final s in _shares!)
          s.uid == share.uid ? s.copyWith(permission: permission) : s,
      ];
    });
  }

  void _remove(ItemShare share) {
    setState(() {
      _shares = [
        for (final s in _shares!)
          if (s.uid != share.uid) s,
      ];
    });
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ShareService.instance.setShares(
        widget.houseId,
        widget.entity,
        widget.entityId,
        _shares!,
      );
      if (!mounted) return;
      showAppToast(message: m.sharing.saved);
      Navigator.of(context).pop(true);
    } catch (e) {
      debugPrint('[ShareEditor] Failed to save shares: $e');
      if (!mounted) return;
      setState(() => _saving = false);
      showAppToast(
        message: switch (e) {
          ApiException(statusCode: 403) => m.sharing.notAllowed,
          ApiException(statusCode: 400) => m.sharing.notMember,
          _ => m.sharing.saveFailed,
        },
        kind: ToastKind.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final shares = _shares;
    return AlertDialog(
      title: Text(m.sharing.title),
      content: SizedBox(
        width: 420,
        child: shares == null
            ? _loadFailed
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(m.sharing.loadFailed),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: _load,
                          child: Text(m.common.retry),
                        ),
                      ],
                    )
                  : const Padding(
                      padding: EdgeInsetsDirectional.symmetric(vertical: 24),
                      child: Center(child: CircularProgressIndicator()),
                    )
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      m.sharing.hint,
                      style: TextStyle(
                        fontSize: 12,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (shares.isEmpty)
                      Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                          vertical: 8,
                        ),
                        child: Text(
                          m.sharing.empty,
                          style: TextStyle(color: cs.onSurfaceVariant),
                        ),
                      ),
                    for (final share in shares) _shareRow(share),
                    const SizedBox(height: 4),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton.icon(
                        onPressed: _saving || _candidates.isEmpty ? null : _add,
                        icon: const Icon(Icons.person_add_alt_outlined),
                        label: Text(
                          _candidates.isEmpty && shares.isEmpty
                              ? m.sharing.noOneToAdd
                              : m.sharing.add,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: Text(m.common.cancel),
        ),
        FilledButton(
          onPressed: _saving || !_changed ? null : _save,
          child: Text(m.common.save),
        ),
      ],
    );
  }

  Widget _shareRow(ItemShare share) {
    final name = _nameOf(share.uid);
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
      child: Row(
        children: [
          MemberAvatar(userId: share.uid, displayName: name),
          const SizedBox(width: 12),
          Expanded(child: Text(name, overflow: TextOverflow.ellipsis)),
          DropdownButton<SharePermission>(
            value: share.permission,
            underline: const SizedBox.shrink(),
            onChanged: _saving
                ? null
                : (p) {
                    if (p != null) _setPermission(share, p);
                  },
            items: [
              DropdownMenuItem(
                value: SharePermission.view,
                child: Text(m.sharing.canView),
              ),
              DropdownMenuItem(
                value: SharePermission.edit,
                child: Text(m.sharing.canEdit),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.close),
            tooltip: m.sharing.remove(name),
            onPressed: _saving ? null : () => _remove(share),
          ),
        ],
      ),
    );
  }
}
