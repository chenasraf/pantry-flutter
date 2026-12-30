import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/note.dart';
import 'package:pantry_core/models/photo.dart';
import 'package:pantry_core/services/server_version_service.dart';

/// The kinds of things that can be shared with individual house members.
enum ShareEntity {
  checklist('checklist'),
  note('note'),
  photo('photo'),
  photoFolder('photos-folder');

  /// The name the server uses for the kind in share routes.
  final String path;

  const ShareEntity(this.path);
}

enum SharePermission {
  view,
  edit;

  static SharePermission parse(String? value) =>
      value == 'edit' ? SharePermission.edit : SharePermission.view;
}

/// One house member something is shared with, and what they may do with it.
class ItemShare {
  final String uid;
  final SharePermission permission;

  const ItemShare({required this.uid, required this.permission});

  factory ItemShare.fromJson(Map<String, dynamic> json) => ItemShare(
    uid: json['sharedWithUid'] as String,
    permission: SharePermission.parse(json['permission'] as String?),
  );

  Map<String, dynamic> toJson() => {'uid': uid, 'permission': permission.name};

  ItemShare copyWith({SharePermission? permission}) =>
      ItemShare(uid: uid, permission: permission ?? this.permission);

  @override
  bool operator ==(Object other) =>
      other is ItemShare && other.uid == uid && other.permission == permission;

  @override
  int get hashCode => Object.hash(uid, permission);
}

// Who may change an item's shares mirrors the server, which refuses everyone
// else: a private list's owner alone, otherwise a house admin, or the person
// who created a note or uploaded a photo. Lists and folders record no creator.

extension ChecklistShareRules on ChecklistList {
  bool canManageShares({required String? uid, required bool isAdmin}) {
    if (!ServerFeature.shareUsers || id <= 0) return false;
    return showsAsPrivate ? isOwnedBy(uid) : isAdmin;
  }
}

extension NoteShareRules on Note {
  bool canManageShares({required String? uid, required bool isAdmin}) =>
      ServerFeature.shareUsers && id > 0 && (isAdmin || createdBy == uid);
}

extension PhotoShareRules on Photo {
  bool canManageShares({required String? uid, required bool isAdmin}) =>
      ServerFeature.shareUsers && id > 0 && (isAdmin || uploadedBy == uid);
}

extension PhotoFolderShareRules on PhotoFolder {
  bool canManageShares({required bool isAdmin}) =>
      ServerFeature.shareUsers && id > 0 && isAdmin;
}
