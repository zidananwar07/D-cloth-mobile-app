import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final ValueNotifier<List<CartItem>> itemsNotifier = ValueNotifier<List<CartItem>>([]);

  void tambahKeKeranjang(Map<String, String> produk, String ukuran) {
    List<CartItem> currentItems = List.from(itemsNotifier.value);
    int index = currentItems.indexWhere(
      (item) => item.produk['nama'] == produk['nama'] && item.ukuran == ukuran,
    );

    if (index >= 0) {
      currentItems[index].jumlah += 1;
    } else {
      currentItems.add(CartItem(produk: produk, ukuran: ukuran));
    }
    itemsNotifier.value = currentItems;
  }

  void hapusDariKeranjang(int index) {
    List<CartItem> currentItems = List.from(itemsNotifier.value);
    currentItems.removeAt(index);
    itemsNotifier.value = currentItems;
  }

  void kosongkanKeranjang() {
    itemsNotifier.value = [];
  }

  int get totalHarga {
    int total = 0;
    for (var item in itemsNotifier.value) {
      String hargaStr = item.produk['harga']!
          .replaceAll('Rp', '')
          .replaceAll('.', '')
          .trim();
      int harga = int.tryParse(hargaStr) ?? 0;
      total += harga * item.jumlah;
    }
    return total;
  }
}

final cartManager = CartManager();
