import 'package:flutter/material.dart';
import '../managers/address_manager.dart';

// ================= HALAMAN ALAMAT PENGIRIMAN (INTERAKTIF & BISA GANTI) =================
class AlamatPengirimanPage extends StatelessWidget {
  const AlamatPengirimanPage({super.key});

  void _tampilkanFormTambahAlamat(BuildContext context) {
    final TextEditingController labelController = TextEditingController();
    final TextEditingController detailController = TextEditingController();
    final TextEditingController penerimaController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Alamat Baru'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: labelController,
                  decoration: const InputDecoration(labelText: 'Label Alamat (Contoh: Kantor / Rumah Orang Tua)'),
                ),
                TextField(
                  controller: penerimaController,
                  decoration: const InputDecoration(labelText: 'Nama & No. HP Penerima'),
                ),
                TextField(
                  controller: detailController,
                  decoration: const InputDecoration(labelText: 'Detail Alamat Lengkap (Jalan, Kota, Kecamatan)'),
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
              onPressed: () {
                if (labelController.text.isNotEmpty && detailController.text.isNotEmpty) {
                  addressManager.tambahAlamat(
                    labelController.text,
                    detailController.text,
                    penerimaController.text.isEmpty ? 'Penerima' : penerimaController.text,
                  );
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Alamat baru berhasil disimpan dan dipilih!')),
                  );
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alamat Pengiriman'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _tampilkanFormTambahAlamat(context),
            tooltip: 'Tambah Alamat',
          ),
        ],
      ),
      body: ValueListenableBuilder<List<Map<String, String>>>(
        valueListenable: addressManager.alamatNotifier,
        builder: (context, daftarAlamat, _) {
          return ValueListenableBuilder<int>(
            valueListenable: addressManager.selectedIndexNotifier,
            builder: (context, selectedIndex, _) {
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: daftarAlamat.length,
                itemBuilder: (context, index) {
                  final item = daftarAlamat[index];
                  bool isSelected = index == selectedIndex;

                  return Card(
                    elevation: isSelected ? 3 : 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                        color: isSelected ? Colors.teal : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Icon(
                        Icons.location_on,
                        color: isSelected ? Colors.teal : Colors.grey,
                        size: 30,
                      ),
                      title: Text(
                        '${item['label']} ${isSelected ? "(Utama)" : ""}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.teal : Colors.black,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text('Penerima: ${item['penerima']}'),
                          const SizedBox(height: 2),
                          Text(item['detail']!, style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                      trailing: isSelected
                          ? const Chip(
                              label: Text('Dipakai', style: TextStyle(color: Colors.white, fontSize: 11)),
                              backgroundColor: Colors.teal,
                            )
                          : TextButton(
                              onPressed: () {
                                addressManager.pilihAlamat(index);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Alamat utama diubah ke "${item['label']}"')),
                                );
                              },
                              child: const Text('Pilih', style: TextStyle(color: Colors.teal)),
                            ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        onPressed: () => _tampilkanFormTambahAlamat(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
