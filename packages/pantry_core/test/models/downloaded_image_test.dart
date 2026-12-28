import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:pantry_core/models/downloaded_image.dart';

http.Response _response(Map<String, String> headers) =>
    http.Response.bytes(utf8.encode('img'), 200, headers: headers);

void main() {
  group('DownloadedImage.fromResponse', () {
    test('prefers the UTF-8 file name', () {
      final image = DownloadedImage.fromResponse(
        _response({
          'content-type': 'image/jpeg',
          'content-disposition':
              "attachment; filename=\"Caf_.jpg\"; filename*=UTF-8''Caf%C3%A9.jpg",
        }),
        baseName: 'photo-1',
      );
      expect(image.fileName, 'Café.jpg');
      expect(image.mimeType, 'image/jpeg');
    });

    test('falls back to the quoted file name', () {
      final image = DownloadedImage.fromResponse(
        _response({
          'content-type': 'image/png',
          'content-disposition': 'inline; filename="cat.png"',
        }),
        baseName: 'photo-1',
      );
      expect(image.fileName, 'cat.png');
    });

    test('names a preview after the base name and its type', () {
      final image = DownloadedImage.fromResponse(
        _response({'content-type': 'image/webp; charset=binary'}),
        baseName: 'photo-7',
      );
      expect(image.fileName, 'photo-7.webp');
      expect(image.mimeType, 'image/webp');
    });

    test('keeps only the last path segment of the file name', () {
      final image = DownloadedImage.fromResponse(
        _response({
          'content-type': 'image/jpeg',
          'content-disposition': 'attachment; filename="../../evil.jpg"',
        }),
        baseName: 'photo-1',
      );
      expect(image.fileName, 'evil.jpg');
    });
  });
}
