import 'package:flutter_test/flutter_test.dart';
import 'package:kasirmadura/data/models/transaksi.dart';

void main() {
  group('Frontend Transaksi Test (TC-29 s.d. TC-31)', () {
    // ==========================
    // TC-29: Buat transaksi (frontend)
    // ==========================
    test('TC-29 Membuat transaksi dengan item', () {
      final items = [
        ItemTransaksi(
          produkId: 1,
          namaProduk: 'Indomie',
          jumlah: 2,
          harga: 3000,
        ),
        ItemTransaksi(
          produkId: 2,
          namaProduk: 'Teh Botol',
          jumlah: 1,
          harga: 4000,
        ),
      ];

      final totalBayar =
      items.fold(0.0, (sum, item) => sum + (item.harga! * item.jumlah));

      final pembayaran = 15000.0;
      final kembalian = pembayaran - totalBayar;

      final transaksi = Transaksi(
        pembayaran: pembayaran,
        totalBayar: totalBayar,
        kembalian: kembalian,
        items: items,
      );

      expect(transaksi.items.length, 2);
      expect(transaksi.totalBayar, 10000);
      expect(transaksi.kembalian, 5000);
    });

    // ==========================
    // TC-30: Hitung total harga (frontend)
    // ==========================
    test('TC-30 Perhitungan total transaksi benar', () {
      final items = [
        ItemTransaksi(produkId: 1, jumlah: 3, harga: 2000),
        ItemTransaksi(produkId: 2, jumlah: 2, harga: 5000),
      ];

      final totalBayar =
      items.fold(0.0, (sum, item) => sum + (item.harga! * item.jumlah));

      expect(totalBayar, 16000);
    });

    // ==========================
    // TC-31: Ambil semua transaksi (frontend)
    // ==========================
    test('TC-31 Menampilkan daftar transaksi', () {
      final transaksiList = [
        Transaksi(
          id: 1,
          pembayaran: 20000,
          totalBayar: 15000,
          kembalian: 5000,
          tanggal: '2025-01-01',
          items: [
            ItemTransaksi(produkId: 1, jumlah: 5, harga: 3000),
          ],
        ),
        Transaksi(
          id: 2,
          pembayaran: 10000,
