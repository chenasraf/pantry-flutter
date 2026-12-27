import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:pantry/main.dart' show appVersion;
import 'package:pantry_core/services/api_client.dart';
import 'package:pantry_core/services/http_pool.dart';

/// A resolved product for a barcode (EAN/UPC). Mirrors the server's
/// `PantryBarcode` shape — the shared cache and the Open Facts resolve path
/// both produce one of these.
class BarcodeResult {
  final String ean;
  final String name;
  final String provider;
  final String? brand;
  final String? category;
  final String? imageUrl;

  const BarcodeResult({
    required this.ean,
    required this.name,
    required this.provider,
    this.brand,
    this.category,
    this.imageUrl,
  });

  factory BarcodeResult.fromJson(Map<String, dynamic> json) => BarcodeResult(
    ean: json['ean'] as String,
    name: json['name'] as String,
    provider: json['provider'] as String? ?? 'openfoodfacts',
    brand: json['brand'] as String?,
    category: json['category'] as String?,
    imageUrl: json['imageUrl'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'ean': ean,
    'name': name,
    'provider': provider,
    'brand': ?brand,
    'category': ?category,
    'imageUrl': ?imageUrl,
  };
}

/// One of the Open Facts product databases. They share one API and response
/// shape, and differ only in which products they list.
enum BarcodeProvider {
  openFoodFacts('openfoodfacts', 'Open Food Facts', 'world.openfoodfacts.org'),
  openBeautyFacts(
    'openbeautyfacts',
    'Open Beauty Facts',
    'world.openbeautyfacts.org',
  ),
  openProductsFacts(
    'openproductsfacts',
    'Open Products Facts',
    'world.openproductsfacts.org',
  );

  /// The `provider` value stored with a result in the shared cache.
  final String id;

  /// The database's own name. Not translated: it's a proper noun, and the
  /// attribution has to name it as the database does.
  final String displayName;

  final String host;

  const BarcodeProvider(this.id, this.displayName, this.host);

  Uri get homepage => Uri.https(host, '/');

  Uri productUri(String code) => Uri.https(host, '/api/v2/product/$code.json');
}

/// Barcode lookup pipeline. A scan is never an API call — only a *cache miss*
/// is. The shared server-side cache is checked first ([lookup]); on a miss the
/// client resolves the product from its own IP against the Open Facts
/// databases ([resolveExternally]) and writes the result back ([save]) so the
/// whole house gets it for free next time.
class BarcodeService {
  BarcodeService._() : _client = null;

  @visibleForTesting
  BarcodeService.forTesting({http.Client? client}) : _client = client;

  /// Client for the Open Facts requests; null uses `package:http`'s default.
  final http.Client? _client;

  static final BarcodeService _instance = BarcodeService._();
  static BarcodeService? _override;
  static BarcodeService get instance => _override ?? _instance;

  /// Stands in for the lookup pipeline in widget tests, which have neither a
  /// server nor Open Food Facts to reach. Null restores the real one.
  @visibleForTesting
  static set debugOverride(BarcodeService? service) => _override = service;

  static const _timeout = Duration(seconds: 10);

  /// Descriptive User-Agent — Open Food Facts requires one and throttles
  /// anonymous/blank agents harder.
  String get _userAgent => 'Pantry/$appVersion (contact@casraf.dev)';

  /// Whether [ean] is a plausible barcode. The server accepts 6–14 digits.
  static bool isValidEan(String ean) =>
      RegExp(r'^\d{6,14}$').hasMatch(ean.trim());

  /// `GET /barcode/{ean}` — cache-only lookup, never makes an external call.
  /// Returns null on a cache miss (404); rethrows any other error.
  Future<BarcodeResult?> lookup(String ean) async {
    try {
      return await ApiClient.instance.get<Map<String, dynamic>, BarcodeResult>(
        '/barcode/$ean',
        fromJson: (data) => BarcodeResult.fromJson(data),
      );
    } on ApiException catch (e) {
      if (e.statusCode == 404) return null;
      rethrow;
    }
  }

  /// `POST /barcode` — write a client-resolved result back to the shared
  /// cache. Best-effort: swallow errors at the call site.
  Future<BarcodeResult> save(BarcodeResult r) async {
    return ApiClient.instance.post<Map<String, dynamic>, BarcodeResult>(
      '/barcode',
      body: r.toJson(),
      fromJson: (data) => BarcodeResult.fromJson(data),
    );
  }

  /// Resolve [ean] from the device's own IP against the Open Facts databases,
  /// in [BarcodeProvider] order, stopping at the first that knows it. Returns
  /// null when none does or on any network error — never throws for "not
  /// found", so a rate limit only ever delays enrichment.
  ///
  /// The result keeps the scanned [ean] even when it was found under its
  /// UPC-A/EAN-13 variant, so a later scan of the same label finds the item.
  Future<BarcodeResult?> resolveExternally(String ean) async {
    final codes = codeVariants(ean);
    for (final provider in BarcodeProvider.values) {
      for (final code in codes) {
        final product = await _fetchProduct(provider, code);
        if (product == null) continue;
        final result = resultFromOffProduct(ean, product, provider: provider);
        if (result != null) return result;
      }
    }
    return null;
  }

  /// The codes to try for [ean]: itself, then its other form when it can be
  /// read as UPC-A. A UPC-A code is the same product as the EAN-13 made by
  /// prefixing a `0`, and the databases list some products under only one of
  /// the two.
  @visibleForTesting
  static List<String> codeVariants(String ean) {
    if (ean.length == 12) return [ean, '0$ean'];
    if (ean.length == 13 && ean.startsWith('0')) return [ean, ean.substring(1)];
    return [ean];
  }

  /// The `product` object for [code] on [provider], or null when it isn't
  /// listed there or the request fails in any way.
  Future<Map<String, dynamic>?> _fetchProduct(
    BarcodeProvider provider,
    String code,
  ) async {
    try {
      final uri = provider.productUri(code);
      final headers = {'User-Agent': _userAgent};
      final client = _client;
      final response =
          await (client != null
                  ? client.get(uri, headers: headers)
                  : http.get(uri, headers: headers))
              .timeout(_timeout);
      if (response.statusCode != 200) return null;
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (json['status'] != 1) return null;
      return json['product'] as Map<String, dynamic>?;
    } catch (_) {
      // Network error, timeout, malformed JSON — treat as "not listed here"
      // and move on to the next code or database.
      return null;
    }
  }

  /// Map an Open Facts `product` object to a [BarcodeResult]. Mirrors the
  /// server's and web app's `pickName`, so all clients name a product alike.
  ///
  /// The databases have products whose name fields are all blank, or set only
  /// under a language-suffixed key — those fall back to the first category,
  /// then the first brand, rather than reading as "not found". Null only when
  /// there is nothing at all to call the product.
  static BarcodeResult? resultFromOffProduct(
    String ean,
    Map<String, dynamic> product, {
    BarcodeProvider provider = BarcodeProvider.openFoodFacts,
  }) {
    final brand = _firstCsv(product['brands']);
    final category = _firstCsv(product['categories']);
    final name = _pickName(product) ?? category ?? brand;
    if (name == null) return null;

    return BarcodeResult(
      ean: ean,
      name: name,
      provider: provider.id,
      brand: brand,
      category: category,
      imageUrl: _firstNonEmpty([product['image_url']]),
    );
  }

  static String? _pickName(Map<String, dynamic> product) {
    final lang = product['lang'];
    final suffixes = [
      '',
      if (lang is String && lang.trim().isNotEmpty) '_${lang.trim()}',
      '_en',
    ];
    return _firstNonEmpty([
      for (final s in suffixes) product['product_name$s'],
      for (final s in suffixes) product['generic_name$s'],
      product['abbreviated_product_name'],
    ]);
  }

  /// Download the product image bytes for a resolved result, best-effort.
  /// Returns null on any error so a missing/broken image just skips the
  /// attach step rather than failing the whole add.
  Future<List<int>?> downloadImage(String url) async {
    try {
      final response = await HttpPool.shared.client
          .get(Uri.parse(url))
          .timeout(_timeout);
      if (response.statusCode != 200) return null;
      return response.bodyBytes;
    } catch (_) {
      return null;
    }
  }

  /// First non-blank string in [values], trimmed; null if none.
  static String? _firstNonEmpty(List<Object?> values) {
    for (final v in values) {
      if (v is String) {
        final trimmed = v.trim();
        if (trimmed.isNotEmpty) return trimmed;
      }
    }
    return null;
  }

  /// Open Food Facts joins brands/categories as a comma-separated string;
  /// keep the first entry.
  static String? _firstCsv(Object? value) {
    if (value is! String) return null;
    final first = value.split(',').first.trim();
    return first.isEmpty ? null : first;
  }
}
