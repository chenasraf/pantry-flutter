import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry/utils/apple_host_info.dart';
import 'package:pantry/views/home/home_floating_nav.dart';
import 'package:pantry/views/notes/nextcloud_file_picker.dart';
import 'package:pantry/views/photos/photo_board_controller.dart';
import 'package:pantry/widgets/nav_action_offer.dart';

/// The board's ways of adding a photo, offered through [NavActionOffer].
///
/// Stateful only to hold the camera probe.
class PhotoAddActions extends StatefulWidget {
  final PhotoBoardController controller;
  final ValueNotifier<NavPrimaryAction?>? holder;
  final ValueNotifier<NavPrimaryAction?>? sideHolder;

  /// False in the trash view, where there is nothing to add to.
  final bool enabled;

  const PhotoAddActions({
    super.key,
    required this.controller,
    required this.holder,
    this.sideHolder,
    this.enabled = true,
  });

  @override
  State<PhotoAddActions> createState() => _PhotoAddActionsState();
}

class _PhotoAddActionsState extends State<PhotoAddActions> {
  bool _cameraSupported = !PlatformInfo.isDesktop;

  @override
  void initState() {
    super.initState();
    if (_cameraSupported) {
      isiOSAppOnMac().then((onMac) {
        if (!mounted || !onMac) return;
        setState(() => _cameraSupported = false);
      });
    }
  }

  Future<void> _pickPhotos() async {
    final useFilePicker = PlatformInfo.isMacOS || await isiOSAppOnMac();
    if (useFilePicker) {
      final picked = await FilePicker.pickFiles(type: FileType.image);
      final files = [
        for (final f in picked)
          if (f.path != null) XFile(f.path!, name: f.name),
      ];
      if (files.isNotEmpty) {
        widget.controller.uploadPhotos(files);
      }
      return;
    }
    final picker = ImagePicker();
    final files = await picker.pickMultiImage();
    if (files.isNotEmpty) {
      widget.controller.uploadPhotos(files);
    }
  }

  Future<void> _takePhoto() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.camera);
    if (file != null) {
      widget.controller.uploadPhotos([file]);
    }
  }

  Future<void> _pickFromNextcloud() async {
    final pick = await pickNextcloudImage(context);
    if (pick != null) await widget.controller.attachFromFile(pick);
  }

  Future<void> _createFolderDialog() async {
    if (!mounted) return;
    final textController = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(m.photoBoard.newFolder),
        content: TextField(
          controller: textController,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(labelText: m.photoBoard.folderName),
          onSubmitted: (value) {
            final v = value.trim();
            if (v.isNotEmpty) Navigator.pop(dialogCtx, v);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () {
              final v = textController.text.trim();
              if (v.isNotEmpty) Navigator.pop(dialogCtx, v);
            },
            child: Text(m.common.save),
          ),
        ],
      ),
    );
    if (name != null && name.isNotEmpty) {
      widget.controller.createFolder(name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final perms = widget.controller.permissions;
    final actions = <NavMenuAction>[
      if (widget.enabled && perms.canUploadPhotos)
        (
          icon: Icons.add_photo_alternate,
          label: PlatformInfo.isDesktop
              ? m.photoBoard.addMenu.fromComputer
              : m.photoBoard.addMenu.fromDevice,
          onTap: _pickPhotos,
        ),
      if (widget.enabled && perms.canUploadPhotos && _cameraSupported)
        (
          icon: Icons.camera_alt,
          label: m.photoBoard.addMenu.camera,
          onTap: _takePhoto,
        ),
      if (widget.enabled &&
          perms.canUploadPhotos &&
          ServerFeature.imagesFromFiles)
        (
          icon: Icons.cloud_outlined,
          label: m.photoBoard.addMenu.fromFiles,
          onTap: _pickFromNextcloud,
        ),
      if (widget.enabled && perms.canMovePhotos)
        (
          icon: Icons.create_new_folder,
          label: m.photoBoard.addMenu.newFolder,
          onTap: _createFolderDialog,
        ),
    ];
    // The overflow offers these when neither bottom button holds them.
    widget.controller.addActions = actions;
    final controller = widget.controller;
    return NavActionOffer(
      holder: widget.holder,
      sideHolder: widget.sideHolder,
      tab: 'photos',
      onSearch: widget.enabled ? controller.openBottomSearch : null,
      searchActive: controller.search.isNotEmpty,
      actions: actions,
    );
  }
}
