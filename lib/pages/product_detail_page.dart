import 'package:flutter/material.dart';
import '../managers/cart_manager.dart';
import '../models/cart_item.dart';
import 'checkout_page.dart';

// ================= HALAMAN DETAIL PRODUK =================
class DetailProdukPage extends StatefulWidget {
  final Map<String, String> produk;

  const DetailProdukPage({super.key, required this.produk});

  @override
  State<DetailProdukPage> createState() => _DetailProdukPageState();
}

class _DetailProdukPageState extends State<DetailProdukPage> {
  String selectedSize = 'M';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.produk['nama']!),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.produk['gambar']!,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.produk['nama']!,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.produk['harga']!,
                    style: const TextStyle(fontSize: 20, color: Colors.teal, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  const Text('Pilih Ukuran:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Row(
                    children: ['S', 'M', 'L', 'XL'].map((size) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: ChoiceChip(
                          label: Text(size),
                          selected: selectedSize == size,
                          selectedColor: Colors.teal,
                          labelStyle: TextStyle(
                            color: selectedSize == size ? Colors.white : Colors.black,
                          ),
                          onSelected: (selected) {
                            setState(() {
                              selectedSize = size;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  const Text('Deskripsi Produk:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    widget.produk['deskripsi'] ?? 'Tidak ada deskripsi.',
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.teal,
                  side: const BorderSide(color: Colors.teal),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                icon: const Icon(Icons.shopping_cart_outlined),
                label: const Text('+ Keranjang'),
                onPressed: () {
                  cartManager.tambahKeKeranjang(widget.produk, selectedSize);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${widget.produk['nama']} masuk keranjang!')),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CheckoutPage(
                        itemsToBuy: [CartItem(produk: widget.produk, ukuran: selectedSize, jumlah: 1)],
                      ),
                    ),
                  );
                },
                child: const Text('Beli Sekarang'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
