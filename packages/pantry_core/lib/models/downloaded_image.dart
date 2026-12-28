import 'dart:typed_data';

import 'package:http/http.dart' as http;

/// An image's bytes as fetched from the server, ready to save or share.
class DownloadedImage {
  final Uint8List bytes;
  final String fileName;
  final String mimeType;

  const DownloadedImage({
    required this.bytes,
    required this.fileName,
    required this.mimeType,
  });

  /// Names the file after the response's `Content-Disposition`, or [baseName]
  /// with an extension matching its content type when the server gives none.
  factory DownloadedImage.fromResponse(
    http.Response response, {
    required String baseName,
  }) {
    final mimeType =
        response.headers['content-type']?.split(';').first.trim() ??
        'image/jpeg';
    final disposition = response.headers['content-disposition'];
    final named = disposition == null ? null : fileNameFrom(disposition);
    return DownloadedImage(
      bytes: response.bodyBytes,
      fileName: named ?? '$baseName.${extensionFor(mimeType)}',
      mimeType: mimeType,
    );
  }

  static String? fileNameFrom(String disposition) {
    final extended = RegExp(
      r"filename\*\s*=\s*UTF-8''([^;]+)",
      caseSensitive: false,
    ).firstMatch(disposition);
    String? name;
    if (extended != null) {
      try {
        name = Uri.decodeComponent(extended.group(1)!.trim());
      } on ArgumentError {
        name = null;
      }
    }
    name ??= RegExp(
      r'filename\s*=\s*"([^"]*)"',
      caseSensitive: false,
    ).firstMatch(disposition)?.group(1);
    if (name == null) return null;
    // The name lands on disk, so it may not climb out of the chosen folder.
    final safe = name.split(RegExp(r'[/\\]')).last.trim();
    return safe.isEmpty ? null : safe;
  }

  static String extensionFor(String mimeType) => switch (mimeType) {
    'image/png' => 'png',
    'image/gif' => 'gif',
    'image/webp' => 'webp',
    'image/avif' => 'avif',
    'image/heic' => 'heic',
    'image/heif' => 'heif',
    _ => 'jpg',
  };
}
