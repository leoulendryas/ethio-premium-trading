import 'package:flutter_test/flutter_test.dart';
import 'package:ethio_premium_trading/services/product_repository.dart';

void main() {
  group('ProductRepository Catalog Verification', () {
    test('Categories match real product lines', () {
      final categoryIds = ProductRepository.categories.map((c) => c.id).toSet();
      expect(categoryIds, containsAll(['roofing', 'structural-steel', 'rebar', 'cement']));
      expect(categoryIds.contains('sand'), isFalse);
      expect(categoryIds.contains('gravel'), isFalse);
    });

    test('EGA roofing sheets have accurate prices per meter', () {
      final ega28 = ProductRepository.getProductById('p-roof-ega-28')!;
      final ega30 = ProductRepository.getProductById('p-roof-ega-30')!;
      final ega32 = ProductRepository.getProductById('p-roof-ega-32')!;
      final ega35 = ProductRepository.getProductById('p-roof-ega-35')!;

      expect(ega28.priceEtb, equals(1100.0));
      expect(ega30.priceEtb, equals(850.0));
      expect(ega32.priceEtb, equals(720.0));
      expect(ega35.priceEtb, equals(600.0));

      expect(ega28.unitEn, equals('Meter'));
    });

    test('CIS corrugated iron sheets have accurate brand pricing', () {
      // 28 Gauge
      expect(ProductRepository.getProductById('p-cis-28-adama')!.priceEtb, equals(1850.0));
      expect(ProductRepository.getProductById('p-cis-28-arti')!.priceEtb, equals(1880.0));
      expect(ProductRepository.getProductById('p-cis-28-kaliti')!.priceEtb, equals(1800.0));

      // 30 Gauge
      expect(ProductRepository.getProductById('p-cis-30-adama')!.priceEtb, equals(1550.0));
      expect(ProductRepository.getProductById('p-cis-30-arti')!.priceEtb, equals(1480.0));
      expect(ProductRepository.getProductById('p-cis-30-kaliti')!.priceEtb, equals(1450.0));

      // 32 Gauge
      expect(ProductRepository.getProductById('p-cis-32-adama')!.priceEtb, equals(1250.0));
      expect(ProductRepository.getProductById('p-cis-32-arti')!.priceEtb, equals(1230.0));
      expect(ProductRepository.getProductById('p-cis-32-kaliti')!.priceEtb, equals(1200.0));

      // 35 Gauge
      expect(ProductRepository.getProductById('p-cis-35-feres')!.priceEtb, equals(800.0));
      expect(ProductRepository.getProductById('p-cis-35-tila')!.priceEtb, equals(650.0));
      expect(ProductRepository.getProductById('p-cis-35-kaliti')!.priceEtb, equals(700.0));
      expect(ProductRepository.getProductById('p-cis-35-peacock')!.priceEtb, equals(750.0));
    });

    test('Pre-coated CIS sheets have accurate prices per piece', () {
      expect(ProductRepository.getProductById('p-precis-28')!.priceEtb, equals(2200.0));
      expect(ProductRepository.getProductById('p-precis-30')!.priceEtb, equals(1600.0));
      expect(ProductRepository.getProductById('p-precis-32')!.priceEtb, equals(1320.0));
      expect(ProductRepository.getProductById('p-precis-35')!.priceEtb, equals(900.0));
    });

    test('Roofing tiles have accurate price per m²', () {
      final tile = ProductRepository.getProductById('p-tiles-28')!;
      expect(tile.priceEtb, equals(1350.0));
      expect(tile.unitEn, equals('m²'));
    });

    test('Structural steel tubolare profiles exist', () {
      final tubo80 = ProductRepository.getProductById('p-steel-tubo-80x80');
      final tubo60 = ProductRepository.getProductById('p-steel-tubo-60x60');
      final tubo70 = ProductRepository.getProductById('p-steel-tubo-70x50');
      final tubo40 = ProductRepository.getProductById('p-steel-tubo-40x40');

      expect(tubo80, isNotNull);
      expect(tubo60, isNotNull);
      expect(tubo70, isNotNull);
      expect(tubo40, isNotNull);

      expect(tubo80!.specs['Available Thicknesses'], contains('80*80*3mm'));
      expect(tubo60!.specs['Available Thicknesses'], contains('60*60*1mm'));
      expect(tubo70!.specs['Available Thicknesses'], contains('70*50*1mm'));
      expect(tubo40!.specs['Available Thicknesses'], contains('40*40*1mm'));
    });

    test('Rebar diameters #8 to #24 exist with top manufacturer brands', () {
      final rebarSizes = ['p-rebar-8', 'p-rebar-10', 'p-rebar-12', 'p-rebar-16', 'p-rebar-20', 'p-rebar-24'];
      for (final id in rebarSizes) {
        final rebar = ProductRepository.getProductById(id);
        expect(rebar, isNotNull);
        expect(rebar!.specs['Available Brands'], contains('Abyssinia'));
        expect(rebar.specs['Available Brands'], contains('Habesha'));
        expect(rebar.specs['Available Brands'], contains('AMG'));
        expect(rebar.specs['Available Brands'], contains('Turk'));
      }
    });

    test('Cement products include all 6 required brands', () {
      final cementBrands = [
        'p-cement-dangote',
        'p-cement-mugher',
        'p-cement-national',
        'p-cement-habesha',
        'p-cement-ethio',
        'p-cement-lemi',
      ];
      for (final id in cementBrands) {
        final cement = ProductRepository.getProductById(id);
        expect(cement, isNotNull);
        expect(cement!.categoryId, equals('cement'));
      }
    });
  });
}
