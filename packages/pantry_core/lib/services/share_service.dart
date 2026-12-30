import 'package:pantry_core/models/share.dart';
import 'package:pantry_core/services/api_client.dart';

/// Who a list, note, photo or photo folder is shared with. Both calls need
/// the server, so there is nothing to cache or queue.
class ShareService {
  ShareService._();
  static final ShareService instance = ShareService._();

  String _path(int houseId, ShareEntity entity, int entityId) =>
      '/houses/$houseId/shares/${entity.path}/$entityId';

  Future<List<ItemShare>> getShares(
    int houseId,
    ShareEntity entity,
    int entityId,
  ) => ApiClient.instance.get<List<dynamic>, List<ItemShare>>(
    _path(houseId, entity, entityId),
    fromJson: (data) => [
      for (final row in data) ItemShare.fromJson(row as Map<String, dynamic>),
    ],
  );

  /// Replaces every share on the item with [shares].
  Future<void> setShares(
    int houseId,
    ShareEntity entity,
    int entityId,
    List<ItemShare> shares,
  ) => ApiClient.instance.put<Object?, void>(
    _path(houseId, entity, entityId),
    body: {
      'shares': [for (final s in shares) s.toJson()],
    },
    fromJson: (_) {},
  );
}
