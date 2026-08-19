import 'package:flutter/material.dart';

// ================= HALAMAN RIWAYAT PESANAN =================
class RiwayatPesananPage extends StatelessWidget {
  const RiwayatPesananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Pesanan'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.check_circle, color: Colors.teal, size: 36),
            title: Text('Kemeja Flanel Casual'),
            subtitle: Text('Status: Selesai\nTotal: Rp 150.000'),
            isThreeLine: true,
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.local_shipping, color: Colors.blue, size: 36),
            title: Text('Dress Midi Korean Style'),
            subtitle: Text('Status: Dalam Pengiriman\nTotal: Rp 185.000'),
            isThreeLine: true,
          ),
        ],
      ),
    );
  }
}
