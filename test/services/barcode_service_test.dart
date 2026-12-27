import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pantry/services/barcode_service.dart';

void main() {
  group('BarcodeService.isValidEan', () {
    test('accepts 6–14 digit codes', () {
      expect(BarcodeService.isValidEan('123456'), isTrue); // 6
      expect(BarcodeService.isValidEan('4001724819103'), isTrue); // EAN-13
      expect(BarcodeService.isValidEan('01234567890123'), isTrue); // 14
    });

    test('trims surrounding whitespace', () {
      expect(BarcodeService.isValidEan('  4001724819103  '), isTrue);
    });

    test('rejects too-short, too-long, and non-digit input', () {
      expect(BarcodeService.isValidEan('12345'), isFalse); // 5
      expect(BarcodeService.isValidEan('012345678901234'), isFalse); // 15
      expect(BarcodeService.isValidEan('40017a4819103'), isFalse);
      expect(BarcodeService.isValidEan(''), isFalse);
    });
  });

  group('BarcodeService.resultFromOffProduct', () {
    test('prefers the plain product name', () {
      final r = BarcodeService.resultFromOffProduct('4001724819103', {
        'lang': 'de',
        'product_name': 'Coca-Cola Zero',
        'product_name_de': 'Zero Cola',
        'brands': 'Coca-Cola, The Coca-Cola Company',
        'categories': 'Beverages, Sodas',
        'image_url': 'https://example.test/img.jpg',
      })!;

      expect(r.name, 'Coca-Cola Zero');
      expect(r.brand, 'Coca-Cola');
      expect(r.category, 'Beverages');
      expect(r.imageUrl, 'https://example.test/img.jpg');
      expect(r.provider, 'openfoodfacts');
    });

    test('uses the language-suffixed name when the plain one is empty', () {
      final r = BarcodeService.resultFromOffProduct('12345678', {
        'lang': 'de',
        'product_name': '  ',
        'product_name_de': 'Apple juice',
        'product_name_en': 'Orange juice',
      })!;

      expect(r.name, 'Apple juice');
    });

    test('falls back to the English name when the lang one is empty', () {
      final r = BarcodeService.resultFromOffProduct('12345678', {
        'lang': 'de',
        'product_name': '',
        'product_name_en': 'Apple juice',
        'generic_name': 'Juice',
      })!;

      expect(r.name, 'Apple juice');
    });

    test('uses the first category when the product is unnamed', () {
      final r = BarcodeService.resultFromOffProduct('4063367386923', {
        'lang': 'de',
        'product_name': '',
        'product_name_de': '',
        'generic_name': '',
        'generic_name_de': '',
        'brands': 'Acme, Acme Foods',
        'categories': 'Iced teas, Sweetened beverages',
      })!;

      expect(r.name, 'Iced teas');
      expect(r.brand, 'Acme');
      expect(r.category, 'Iced teas');
    });

    test('uses the first brand when unnamed and uncategorized', () {
      final r = BarcodeService.resultFromOffProduct('12345678', {
        'product_name': '',
        'brands': 'Acme, Acme Foods',
      })!;

      expect(r.name, 'Acme');
      expect(r.category, isNull);
    });

    test('returns null when there is nothing to name the product', () {
      final r = BarcodeService.resultFromOffProduct('12345678', {
        'product_name': '',
        'image_url': 'https://example.test/img.jpg',
      });

      expect(r, isNull);
    });
  });

  group('BarcodeResult.fromJson', () {
    test('reads all PantryBarcode keys', () {
      final r = BarcodeResult.fromJson({
        'ean': '4001724819103',
        'name': 'Coca-Cola Zero',
        'brand': 'Coca-Cola',
        'category': 'Beverages',
        'imageUrl': 'https://example.test/img.jpg',
        'provider': 'openfoodfacts',
      });

      expect(r.ean, '4001724819103');
      expect(r.name, 'Coca-Cola Zero');
      expect(r.brand, 'Coca-Cola');
      expect(r.category, 'Beverages');
      expect(r.imageUrl, 'https://example.test/img.jpg');
      expect(r.provider, 'openfoodfacts');
    });

    test('tolerates null optional fields and defaults the provider', () {
      final r = BarcodeResult.fromJson({'ean': '12345678', 'name': 'Generic'});

      expect(r.brand, isNull);
      expect(r.category, isNull);
      expect(r.imageUrl, isNull);
      expect(r.provider, 'openfoodfacts');
    });

    test('toJson omits null optional fields', () {
      const r = BarcodeResult(
        ean: '12345678',
        name: 'Generic',
        provider: 'openfoodfacts',
      );

      final json = r.toJson();
      expect(json.containsKey('brand'), isFalse);
      expect(json.containsKey('category'), isFalse);
      expect(json.containsKey('imageUrl'), isFalse);
      expect(json['ean'], '12345678');
      expect(json['name'], 'Generic');
    });
  });

  group('BarcodeService.codeVariants', () {
    test('a 12-digit UPC-A code also tries its EAN-13 form', () {
      expect(BarcodeService.codeVariants('012345678905'), [
        '012345678905',
        '0012345678905',
      ]);
    });

    test('a 13-digit code with a leading zero also tries its UPC-A form', () {
      expect(BarcodeService.codeVariants('0012345678905'), [
        '0012345678905',
        '012345678905',
      ]);
    });

    test('other codes are tried as they are', () {
      expect(BarcodeService.codeVariants('4001724819103'), ['4001724819103']);
      expect(BarcodeService.codeVariants('12345678'), ['12345678']);
    });
  });

  group('BarcodeService.resolveExternally', () {
    /// Serves [products] (keyed by `host/code`) and records every request.
    (BarcodeService, List<String>) serviceWith(
      Map<String, Map<String, dynamic>> products, {
      Set<String> failing = const {},
    }) {
      final requests = <String>[];
      final client = MockClient((request) async {
        final code = request.url.pathSegments.last.replaceAll('.json', '');
        final key = '${request.url.host}/$code';
        requests.add(key);
        if (failing.contains(request.url.host)) {
          throw http.ClientException('offline', request.url);
        }
        final product = products[key];
        return http.Response(
          jsonEncode(
            product == null ? {'status': 0} : {'status': 1, 'product': product},
          ),
          200,
        );
      });
      return (BarcodeService.forTesting(client: client), requests);
    }

    const off = 'world.openfoodfacts.org';
    const obf = 'world.openbeautyfacts.org';
    const opf = 'world.openproductsfacts.org';

    test('stops at Open Food Facts when it knows the product', () async {
      final (svc, requests) = serviceWith({
        '$off/4001724819103': {'product_name': 'Cola'},
      });

      final r = (await svc.resolveExternally('4001724819103'))!;

      expect(r.name, 'Cola');
      expect(r.provider, 'openfoodfacts');
      expect(requests, ['$off/4001724819103']);
    });

    test('falls back to Open Beauty Facts and credits it', () async {
      final (svc, requests) = serviceWith({
        '$obf/3600523614455': {'product_name': 'Shampoo'},
      });

      final r = (await svc.resolveExternally('3600523614455'))!;

      expect(r.name, 'Shampoo');
      expect(r.provider, 'openbeautyfacts');
      expect(requests, ['$off/3600523614455', '$obf/3600523614455']);
    });

    test('falls back to Open Products Facts last', () async {
      final (svc, _) = serviceWith({
        '$opf/5000000000001': {'product_name': 'Dish soap'},
      });

      final r = (await svc.resolveExternally('5000000000001'))!;

      expect(r.provider, 'openproductsfacts');
    });

    test('a failing database is skipped, not fatal', () async {
      final (svc, _) = serviceWith(
        {
          '$obf/3600523614455': {'product_name': 'Shampoo'},
        },
        failing: {off},
      );

      final r = (await svc.resolveExternally('3600523614455'))!;

      expect(r.provider, 'openbeautyfacts');
    });

    test('tries the UPC-A variant on a database before the next one', () async {
      final (svc, requests) = serviceWith({
        '$off/0012345678905': {'product_name': 'Peanut butter'},
      });

      final r = (await svc.resolveExternally('012345678905'))!;

      expect(r.name, 'Peanut butter');
      expect(requests, ['$off/012345678905', '$off/0012345678905']);
    });

    test('keeps the scanned code when found under its variant', () async {
      final (svc, _) = serviceWith({
        '$obf/012345678905': {'product_name': 'Lotion'},
      });

      final r = (await svc.resolveExternally('0012345678905'))!;

      expect(r.ean, '0012345678905');
      expect(r.toJson()['ean'], '0012345678905');
      expect(r.provider, 'openbeautyfacts');
    });

    test('an unknown code asks each database for each variant once', () async {
      final (svc, requests) = serviceWith({});

      expect(await svc.resolveExternally('012345678905'), isNull);
      expect(requests, [
        '$off/012345678905',
        '$off/0012345678905',
        '$obf/012345678905',
        '$obf/0012345678905',
        '$opf/012345678905',
        '$opf/0012345678905',
      ]);
    });
  });
}
