import 'dart:io';

import 'package:material_ui/material_ui.dart';

import 'package:pantry/utils/image_actions.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/downloaded_image.dart';
import 'package:pantry_core/widgets/avif_image.dart';

class ImagePreview extends StatelessWidget {
  /// The image on the server. Ignored when [file] is set.
  final String? imageUrl;
  final Map<String, String> headers;

  /// A local image to show instead of [imageUrl] — an upload the sync queue is
  /// still holding, which the server has no copy of to serve.
  final File? file;

  final String heroTag;

  /// Where Download and Share get the full image from. A local [file] is
  /// used as-is when this is null.
  final ImageSource? source;

  const ImagePreview({
    super.key,
    this.imageUrl,
    this.file,
    required this.heroTag,
    this.headers = const {},
    this.source,
  }) : assert(imageUrl != null || file != null, 'nothing to show');

  static void show(
    BuildContext context, {
    String? imageUrl,
    File? file,
    required String heroTag,
    Map<String, String> headers = const {},
    ImageSource? source,
  }) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black87,
        barrierDismissible: true,
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (context, _, _) => ImagePreview(
          imageUrl: imageUrl,
          file: file,
          heroTag: heroTag,
          headers: headers,
          source: source,
        ),
      ),
    );
  }

  ImageSource? get _source {
    if (source case final s?) return s;
    final local = file;
    if (local == null) return null;
    return () async {
      final name = local.uri.pathSegments.last;
      final ext = name.contains('.') ? name.split('.').last.toLowerCase() : '';
      return DownloadedImage(
        bytes: await local.readAsBytes(),
        fileName: name,
        mimeType: switch (ext) {
          'png' => 'image/png',
          'gif' => 'image/gif',
          'webp' => 'image/webp',
          'avif' => 'image/avif',
          'heic' => 'image/heic',
          _ => 'image/jpeg',
        },
      );
    };
  }

  @override
  Widget build(BuildContext context) {
    const broken = Icon(
      Icons.broken_image_outlined,
      size: 64,
      color: Colors.white54,
    );
    final local = file;
    final source = _source;
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
          actions: [
            if (source != null)
              IconButton(
                icon: const Icon(Icons.download_outlined),
                tooltip: m.imageActions.download,
                onPressed: () => saveImage(source),
              ),
            if (source != null && canShareImages)
              Builder(
                builder: (anchor) => IconButton(
                  icon: Icon(Icons.adaptive.share),
                  tooltip: m.imageActions.share,
                  onPressed: () => shareImage(source, anchor: anchor),
                ),
              ),
          ],
        ),
        body: InteractiveViewer(
          minScale: 0.5,
          maxScale: 4.0,
          clipBehavior: Clip.none,
          child: Center(
            child: Hero(
              tag: heroTag,
              child: local != null
                  ? AvifFileImage(
                      local,
                      fit: BoxFit.contain,
                      errorWidget: broken,
                    )
                  : AvifNetworkImage(
                      imageUrl: imageUrl!,
                      headers: headers,
                      fit: BoxFit.contain,
                      errorWidget: broken,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
