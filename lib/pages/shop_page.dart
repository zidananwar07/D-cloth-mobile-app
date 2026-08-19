import 'package:flutter/material.dart';
import 'product_detail_page.dart';

// ================= HALAMAN SHOP =================
class DaftarProdukPage extends StatefulWidget {
  final String? initialQuery;
  const DaftarProdukPage({super.key, this.initialQuery});

  @override
  State<DaftarProdukPage> createState() => _DaftarProdukPageState();
}

class _DaftarProdukPageState extends State<DaftarProdukPage> {
  String selectedKategori = 'Semua';
  late TextEditingController _searchController;

  final List<Map<String, String>> produklist = [
    {
      'nama': 'Kemeja Flanel Casual',
      'kategori': 'Pria',
      'harga': 'Rp 150.000',
      'gambar': 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=500',
      'deskripsi': 'Kemeja flanel pria casual dengan bahan katun lembut.',
      'rating': '4.8',
    },
    {
      'nama': 'Dress Midi Korean Style',
      'kategori': 'Wanita',
      'harga': 'Rp 185.000',
      'gambar': 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=500',
      'deskripsi': 'Dress wanita gaya korea kekinian yang anggun.',
      'rating': '4.6',
    },
    {
      'nama': 'Hoodie Oversize Polos',
      'kategori': 'Unisex',
      'harga': 'Rp 220.000',
      'gambar': 'https://images.unsplash.com/photo-1556905055-8f358a7a47b2?w=500',
      'deskripsi': 'Hoodie hangat dan nyaman untuk gaya santai sehari-hari.',
      'rating': '4.7',
    },
    {
      'nama': 'Kaos Polos Cotton Combed',
      'kategori': 'Unisex',
      'harga': 'Rp 75.000',
      'gambar': 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=500',
      'deskripsi': 'Kaos polos adem bahan 100% cotton combed.',
      'rating': '4.5',
    },
    {
      'nama': 'Jaket Denim Jeans',
      'kategori': 'Unisex',
      'harga': 'Rp 250.000',
      'gambar': 'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?w=500',
      'deskripsi': 'Jaket jeans tebal dan trendi untuk pria maupun wanita.',
      'rating': '4.9',
    },
    {
      'nama': 'Celana Chinos Panjang',
      'kategori': 'Pria',
      'harga': 'Rp 170.000',
      'gambar': 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=500',
      'deskripsi': 'Celana chinos formal dan casual yang fleksibel.',
      'rating': '4.4',
    },
    {
      'nama': 'Blouse Wanita Elegan',
      'kategori': 'Wanita',
      'harga': 'Rp 130.000',
      'gambar': 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=500',
      'deskripsi': 'Blouse wanita cocok untuk bekerja atau acara semi-formal.',
      'rating': '4.6',
    },
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery ?? '');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Widget kecil untuk menampilkan bintang rating + angka
  Widget _buildRating(double rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star, size: 14, color: Colors.amber),
        const SizedBox(width: 2),
        Text(
          rating.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    String query = _searchController.text.toLowerCase();

    final filteredProduk = produklist.where((item) {
      bool matchKategori = selectedKategori == 'Semua' || item['kategori']!.contains(selectedKategori);
      bool matchQuery = query.isEmpty ||
          item['nama']!.toLowerCase().contains(query) ||
          item['deskripsi']!.toLowerCase().contains(query);
      return matchKategori && matchQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Koleksi D'Cloth"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Cari produk di katalog...',
                prefixIcon: const Icon(Icons.search, color: Colors.teal),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.teal.shade200),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  borderSide: BorderSide(color: Colors.teal, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              ),
            ),
          ),
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: ['Semua', 'Pria', 'Wanita', 'Unisex'].map((kategori) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(kategori),
                    selected: selectedKategori == kategori,
                    selectedColor: Colors.teal,
                    labelStyle: TextStyle(
                      color: selectedKategori == kategori ? Colors.white : Colors.black,
                    ),
                    onSelected: (selected) {
                      setState(() {
                        selectedKategori = kategori;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: filteredProduk.isEmpty
                ? const Center(
                    child: Text('Produk tidak ditemukan', style: TextStyle(color: Colors.grey)),
                  )
                : Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: GridView.builder(
                      itemCount: filteredProduk.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.68,
                      ),
                      itemBuilder: (context, index) {
                        final produk = filteredProduk[index];
                        final double rating = double.tryParse(produk['rating'] ?? '0') ?? 0;
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailProdukPage(produk: produk),
                              ),
                            );
                          },
                          child: Card(
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),
                                    child: Image.network(
                                      produk['gambar']!,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        produk['nama']!,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        produk['kategori']!,
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 12,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      _buildRating(rating),
                                      const SizedBox(height: 6),
                                      Text(
                                        produk['harga']!,
                                        style: const TextStyle(
                                          color: Colors.teal,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}