import 'package:flutter/material.dart';

// ================= HALAMAN NOTIFIKASI =================
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi Promo'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.local_offer, color: Colors.teal),
            title: Text('Voucher Diskon 50%'),
            subtitle: Text('Gunakan voucher spesialmu untuk pembelian hari ini!'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.card_giftcard, color: Colors.teal),
            title: Text('Cashback Ongkir'),
            subtitle: Text('Nikmati gratis ongkir tanpa minimal belanja.'),
          ),
        ],
      ),
    );
  }
}
