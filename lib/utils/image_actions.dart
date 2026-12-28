import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:pantry/utils/app_toast.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/downloaded_image.dart';
import 'package:pantry_core/utils/platform_info.dart';

typedef ImageSource = Future<DownloadedImage> Function();

/// share_plus has no way to share files on Linux.
bool get canShareImages => !PlatformInfo.isWeb && !PlatformInfo.isLinux;

/// Asks where to save the image, then writes it there.
Future<void> saveImage(ImageSource source) async {
  final image = await _fetch(source, m.imageActions.saveFailed);
  if (image == null) return;
  try {
    final saved = await FilePicker.saveFile(
      fileName: image.fileName,
      bytes: image.bytes,
      mimeType: image.mimeType,
      dialogTitle: m.imageActions.download,
    );
    if (saved == null) return;
    showAppToast(message: m.imageActions.saved, kind: ToastKind.success);
  } catch (e) {
    debugPrint('[ImageActions] save failed: $e');
    showAppToast(message: m.imageActions.saveFailed, kind: ToastKind.error);
  }
}

/// Opens the system share sheet with the image. [anchor] is where an iPad or
/// a Mac points the share popover.
Future<void> shareImage(ImageSource source, {BuildContext? anchor}) async {
  final box = anchor?.findRenderObject() as RenderBox?;
  final origin = box == null || !box.hasSize
      ? null
      : box.localToGlobal(Offset.zero) & box.size;
  final image = await _fetch(source, m.imageActions.shareFailed);
  if (image == null) return;
  try {
    final dir = Directory('${(await getTemporaryDirectory()).path}/shared');
    await dir.create(recursive: true);
    final file = File('${dir.path}/${image.fileName}');
    await file.writeAsBytes(image.bytes);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: image.mimeType)],
        sharePositionOrigin: origin,
      ),
    );
  } catch (e) {
    debugPrint('[ImageActions] share failed: $e');
    showAppToast(message: m.imageActions.shareFailed, kind: ToastKind.error);
  }
}

Future<DownloadedImage?> _fetch(ImageSource source, String failure) async {
  final progress = showAppToast(
    message: m.imageActions.preparing,
    duration: const Duration(minutes: 1),
  );
  try {
    return await source();
  } catch (e) {
    debugPrint('[ImageActions] fetch failed: $e');
    showAppToast(message: failure, kind: ToastKind.error);
    return null;
  } finally {
    progress?.dismiss();
  }
}
