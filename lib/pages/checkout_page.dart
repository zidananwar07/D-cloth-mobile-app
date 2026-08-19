import 'package:flutter/material.dart';
import '../managers/cart_manager.dart';
import '../managers/address_manager.dart';
import '../models/cart_item.dart';
import 'address_page.dart';

// ================= HALAMAN CHECKOUT =================
class CheckoutPage extends StatefulWidget {
  final List<CartItem> itemsToBuy;
  const CheckoutPage({super.key, required this.itemsToBuy});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String selectedPayment = 'Transfer Bank';
  final List<String> paymentMethods = ['Transfer Bank', 'E-Wallet (OVO/Gopay/DANA)', 'COD (Bayar di Tempat)'];

  @override
  Widget build(BuildContext context) {
    int subtotal = 0;
    for (var item in widget.itemsToBuy) {
      String hargaStr = item.produk['harga']!
          .replaceAll('Rp', '')
          .replaceAll('.', '')
          .trim();
      subtotal += (int.tryParse(hargaStr) ?? 0) * item.jumlah;
    }
    int ongkir = 15000;
    int totalPembayaran = subtotal + ongkir;

    String formatRupiah(int val) {
      return 'Rp ${val.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout Pembayaran'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Alamat Pengiriman', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AlamatPengirimanPage()),
                    );
                  },
                  child: const Text('Ubah / Ganti', style: TextStyle(color: Colors.teal)),
                ),
              ],
            ),
            const SizedBox(height: 4),
            // Widget Dinamis Alamat Aktif
            ValueListenableBuilder<List<Map<String, String>>>(
              valueListenable: addressManager.alamatNotifier,
              builder: (context, daftarAlamat, _) {
                return ValueListenableBuilder<int>(
                  valueListenable: addressManager.selectedIndexNotifier,
                  builder: (context, selectedIdx, _) {
                    var alamat = addressManager.alamatAktif;
                    return Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: [
                            const Icon(Icons.location_on, color: Colors.teal),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('${alamat['label']} - ${alamat['penerima']}',
                                      style: const TextStyle(fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4),
                                  Text(alamat['detail']!,
                                      style: const TextStyle(color: Colors.grey, fontSize: 13)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 20),
            const Text('Ringkasan Produk', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.itemsToBuy.length,
              itemBuilder: (context, index) {
                final item = widget.itemsToBuy[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(item.produk['nama']!),
                  subtitle: Text('Ukuran: ${item.ukuran} | x${item.jumlah}'),
                  trailing: Text(item.produk['harga']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                );
              },
            ),
            const Divider(height: 30),
            const Text('Metode Pembayaran', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            ...paymentMethods.map((method) {
              return RadioListTile<String>(
                title: Text(method),
                value: method,
                groupValue: selectedPayment,
                activeColor: Colors.teal,
                onChanged: (value) {
                  setState(() {
                    selectedPayment = value!;
                  });
                },
              );
            }),
            const Divider(height: 30),
            const Text('Rincian Biaya', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Subtotal Produk'),
                Text(formatRupiah(subtotal)),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Biaya Pengiriman'),
                Text(formatRupiah(ongkir)),
              ],
            ),
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total Pembayaran', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(formatRupiah(totalPembayaran), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.teal)),
              ],
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  cartManager.kosongkanKeranjang();
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                      title: const Icon(Icons.check_circle, color: Colors.teal, size: 60),
                      content: const Text(
                        'Pesanan Berhasil Dibuat!\nTerima kasih telah berbelanja di Daannn Store.',
                        textAlign: TextAlign.center,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.popUntil(context, (route) => route.isFirst);
                          },
                          child: const Text('Kembali ke Beranda', style: TextStyle(color: Colors.teal)),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('Konfirmasi Pesanan', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
