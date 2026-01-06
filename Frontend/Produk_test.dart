import 'package:flutter_test/flutter_test.dart';
import 'package:kasirmadura/data/models/product.dart';

void main() {
  group('Frontend Product Test (TC-24 s.d. TC-27)', () {
    // ==========================
    // TC-24: Get / tampilkan produk (frontend)
    // ==========================
    test('TC-24 Menampilkan daftar produk', () {
      final List<Product> products = [
        Product(
          id: 1,
          nama: 'Indomie',
          hargaJual: 3000,
          stok: 10,
          satuan: 'pcs',
          imageName: '',
        ),
        Product(
          id: 2,
          nama: 'Teh Botol',
          hargaJual: 4000,
          stok: 5,
          satuan: 'botol',
          imageName: '',
        ),
      ];

      expect(products.length, 2);
      expect(products.first.nama, 'Indomie');
    });

    // ==========================
    // TC-25: Tambah produk (frontend)
    // ==========================
    test('TC-25 Menambah produk ke list', () {
      final List<Product> products = [];

      products.add(Product(
        id: 3,
        nama: 'Aqua',
        hargaJual: 5000,
        stok: 20,
        satuan: 'botol',
        imageName: '',
      ));

      expect(products.length, 1);
      expect(products.first.nama, 'Aqua');
    });

    // ==========================
    // TC-26: Update produk (frontend)
    // ==========================
    test('TC-26 Update data produk', () {
      final product = Product(
        id: 1,
        nama: 'Indomie',
        hargaJual: 3000,
        stok: 10,
        satuan: 'pcs',
        imageName: '',
      );

      final updatedProduct = Product(
        id: product.id,
        nama: product.nama,
        hargaJual: product.hargaJual,
        stok: 20, // update stok
        satuan: product.satuan,
        imageName: product.imageName,
      );

      expect(updatedProduct.stok, 20);
    });

    // ==========================
    // TC-27: Delete produk (frontend)
    // ==========================
    test('TC-27 Hapus produk dari list', () {
      final List<Product> products = [
        Product(
          id: 1,
          nama: 'Indomie',
          hargaJual: 3000,
          stok: 10,
          satuan: 'pcs',
          imageName: '',
        ),
      ];

      products.removeAt(0);

      expect(products.isEmpty, true);
    });

    // ==========================
    // Tambahan: Test parsing JSON (bonus unit test)
    // ==========================
    test('Product.fromJson parses data correctly', () {
      final json = {
        'id': 1,
        'nama': 'Indomie',
        'hargaJual': 3000,
        'stok': 10,
        'satuan': 'pcs',
        'imageName': null,
      };

      final product = Product.fromJson(json);

      expect(product.imageName, '');
      expect(product.hargaJual, 3000.0);
    });
  });
}
