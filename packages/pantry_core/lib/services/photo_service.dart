import 'package:pantry_core/models/downloaded_image.dart';
import 'package:pantry_core/models/file_attach.dart';
import 'package:pantry_core/models/photo.dart';
import 'package:pantry_core/services/api_client.dart';
import 'package:pantry_core/services/cache_store.dart';
import 'package:pantry_core/services/server_version_service.dart';

class PhotoService {
  PhotoService._();
  static final PhotoService instance = PhotoService._();

  final cache = CacheStore('photo_cache.json');

  static const _photosKey = 'photos';
  static const _foldersKey = 'folders';
  static const _houseIdKey = 'houseId';
  static const _sortByKey = 'sortBy';
  static const _foldersFirstKey = 'foldersFirst';

  /// Transient (in-memory) request to open a photo's detail once the board is
  /// loaded — set by a photo deep link, consumed by the photo board view.
  int? pendingOpenPhotoId;

  // -- Cache accessors --

  List<Photo>? getCachedPhotos(int houseId) {
    if (cache.get<int>(_houseIdKey) != houseId) return null;
    return cache.getList(_photosKey, Photo.fromJson);
  }

  void cachePhotos(int houseId, List<Photo> photos) {
    cache.set(_houseIdKey, houseId);
    cache.setList(_photosKey, photos, (p) => p.toJson());
  }

  List<PhotoFolder>? getCachedFolders(int houseId) {
    if (cache.get<int>(_houseIdKey) != houseId) return null;
    return cache.getList(_foldersKey, PhotoFolder.fromJson);
  }

  void cacheFolders(int houseId, List<PhotoFolder> folders) {
    cache.set(_houseIdKey, houseId);
    cache.setList(_foldersKey, folders, (f) => f.toJson());
  }

  String cachedSortBy(int houseId) =>
      cache.get<String>('$_sortByKey:$houseId') ??
      cache.get<String>(_sortByKey) ??
      'custom';
  void setCachedSortBy(int houseId, String value) =>
      cache.set('$_sortByKey:$houseId', value);

  bool cachedFoldersFirst(int houseId) =>
      cache.get<bool>('$_foldersFirstKey:$houseId') ??
      cache.get<bool>(_foldersFirstKey) ??
      true;
  void setCachedFoldersFirst(int houseId, bool value) =>
      cache.set('$_foldersFirstKey:$houseId', value);

  // -- Photos --

  Future<List<Photo>> getPhotos(int houseId, {String sortBy = 'custom'}) {
    return ApiClient.instance.getAll(
      '/houses/$houseId/photos',
      query: {'sortBy': sortBy},
      fromJson: Photo.fromJson,
      idOf: (p) => p.id,
    );
  }

  Future<Photo> uploadPhoto(
    int houseId, {
    required List<int> bytes,
    required String fileName,
    required String mimeType,
    int? folderId,
    String? caption,
  }) async {
    final fields = <String, String>{};
    if (folderId != null) fields['folderId'] = '$folderId';
    if (caption != null && caption.isNotEmpty) fields['caption'] = caption;

    return ApiClient.instance.uploadMultipart<Map<String, dynamic>, Photo>(
      '/houses/$houseId/photos',
      bytes: bytes,
      fileName: fileName,
      mimeType: mimeType,
      fieldName: 'image',
      fields: fields.isNotEmpty ? fields : null,
      fromJson: (data) => Photo.fromJson(data),
    );
  }

  /// Add one of the caller's own Nextcloud files to the board.
  Future<Photo> attachPhotoFromFile(
    int houseId, {
    required int fileId,
    required FileAttachMode mode,
    int? folderId,
  }) async {
    return ApiClient.instance.post<Map<String, dynamic>, Photo>(
      '/houses/$houseId/photos/files',
      body: {'fileId': fileId, 'mode': mode.name, 'folderId': ?folderId},
      fromJson: (data) => Photo.fromJson(data),
    );
  }

  Future<Photo> updatePhoto(
    int houseId,
    int photoId, {
    String? caption,
    int? folderId,
    bool moveToRoot = false,
  }) async {
    return ApiClient.instance.patch<Map<String, dynamic>, Photo>(
      '/houses/$houseId/photos/$photoId',
      body: {
        'caption': ?caption,
        if (moveToRoot) 'folderId': 0,
        if (!moveToRoot && folderId != null) 'folderId': folderId,
      },
      fromJson: (data) => Photo.fromJson(data),
    );
  }

  Future<void> deletePhoto(int houseId, int photoId) async {
    await ApiClient.instance.delete('/houses/$houseId/photos/$photoId');
  }

  Future<List<Photo>> getDeletedPhotos(int houseId) {
    return ApiClient.instance.getAll(
      '/houses/$houseId/photos/trash',
      fromJson: Photo.fromJson,
      idOf: (p) => p.id,
    );
  }

  Future<Photo> restorePhoto(int houseId, int photoId) async {
    return ApiClient.instance.post<Map<String, dynamic>, Photo>(
      '/houses/$houseId/photos/$photoId/restore',
      fromJson: (data) => Photo.fromJson(data),
    );
  }

  Future<void> permanentlyDeletePhoto(int houseId, int photoId) async {
    await ApiClient.instance.delete(
      '/houses/$houseId/photos/$photoId/permanent',
    );
  }

  Future<void> emptyPhotosTrash(int houseId) async {
    await ApiClient.instance.delete('/houses/$houseId/photos/trash');
  }

  Future<void> reorderPhotos(
    int houseId,
    List<({int id, int sortOrder})> order,
  ) async {
    await ApiClient.instance.post<Map<String, dynamic>, void>(
      '/houses/$houseId/photos/reorder',
      body: {
        'items': order
            .map((e) => {'id': e.id, 'sortOrder': e.sortOrder})
            .toList(),
      },
      fromJson: (_) {},
    );
  }

  Uri photoPreviewUri(int houseId, int photoId, {int size = 300}) {
    return ApiClient.instance.buildUri(
      '/houses/$houseId/photos/$photoId/preview',
      {'size': '$size'},
    );
  }

  /// The photo's original file, or its largest preview on servers that only
  /// serve previews.
  Future<DownloadedImage> downloadPhoto(int houseId, int photoId) async {
    final response = ServerFeature.imageDownload
        ? await ApiClient.instance.download(
            '/houses/$houseId/photos/$photoId/download',
          )
        : await ApiClient.instance.download(
            '/houses/$houseId/photos/$photoId/preview',
            query: {'size': '2048'},
          );
    return DownloadedImage.fromResponse(response, baseName: 'photo-$photoId');
  }

  // -- Folders --

  Future<List<PhotoFolder>> getFolders(
    int houseId, {
    String sortBy = 'custom',
  }) async {
    return ApiClient.instance.getAll(
      '/houses/$houseId/photos/folders',
      query: {'sortBy': sortBy},
      fromJson: PhotoFolder.fromJson,
      idOf: (f) => f.id,
    );
  }

  Future<PhotoFolder> createFolder(int houseId, {required String name}) async {
    return ApiClient.instance.post<Map<String, dynamic>, PhotoFolder>(
      '/houses/$houseId/photos/folders',
      body: {'name': name},
      fromJson: (data) => PhotoFolder.fromJson(data),
    );
  }

  Future<PhotoFolder> updateFolder(
    int houseId,
    int folderId, {
    String? name,
  }) async {
    return ApiClient.instance.patch<Map<String, dynamic>, PhotoFolder>(
      '/houses/$houseId/photos/folders/$folderId',
      body: {'name': ?name},
      fromJson: (data) => PhotoFolder.fromJson(data),
    );
  }

  Future<void> deleteFolder(
    int houseId,
    int folderId, {
    bool deleteContents = false,
  }) async {
    final path = deleteContents
        ? '/houses/$houseId/photos/folders/$folderId?deleteContents=true'
        : '/houses/$houseId/photos/folders/$folderId';
    await ApiClient.instance.delete(path);
  }

  Future<void> reorderFolders(
    int houseId,
    List<({int id, int sortOrder})> order,
  ) async {
    await ApiClient.instance.post<Map<String, dynamic>, void>(
      '/houses/$houseId/photos/folders/reorder',
      body: {
        'items': order
            .map((e) => {'id': e.id, 'sortOrder': e.sortOrder})
            .toList(),
      },
      fromJson: (_) {},
    );
  }

  // -- House Prefs --

  Future<Map<String, dynamic>> getHousePrefs(int houseId) async {
    return ApiClient.instance.get<Map<String, dynamic>, Map<String, dynamic>>(
      '/houses/$houseId/prefs',
      fromJson: (data) => data,
    );
  }

  Future<void> setHousePrefs(
    int houseId, {
    String? photoSort,
    bool? photoFoldersFirst,
  }) async {
    await ApiClient.instance.put<Map<String, dynamic>, void>(
      '/houses/$houseId/prefs',
      body: {'photoSort': ?photoSort, 'photoFoldersFirst': ?photoFoldersFirst},
      fromJson: (_) {},
    );
  }
}
