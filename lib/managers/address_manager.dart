import 'package:flutter/material.dart';

// Global Address Manager agar alamat terpilih sinkron ke Checkout
class AddressManager {
  static final AddressManager _instance = AddressManager._internal();
  factory AddressManager() => _instance;
  AddressManager._internal();

  final ValueNotifier<List<Map<String, String>>> alamatNotifier =
      ValueNotifier<List<Map<String, String>>>([
    {
      'label': 'Rumah Utama',
      'detail': 'Padang',
      'penerima': 'Nama Pengguna (08123456789)'
    }
  ]);

  final ValueNotifier<int> selectedIndexNotifier = ValueNotifier<int>(0);

  void tambahAlamat(String label, String detail, String penerima) {
    List<Map<String, String>> current = List.from(alamatNotifier.value);
    current.add({'label': label, 'detail': detail, 'penerima': penerima});
    alamatNotifier.value = current;
    // Otomatis pilih alamat yang baru ditambahkan
    selectedIndexNotifier.value = current.length - 1;
  }

  void pilihAlamat(int index) {
    selectedIndexNotifier.value = index;
  }

  Map<String, String> get alamatAktif {
    var list = alamatNotifier.value;
    int idx = selectedIndexNotifier.value;
    if (list.isNotEmpty && idx < list.length) {
      return list[idx];
    }
    return {
      'label': 'Alamat Utama',
      'detail': 'Belum ada alamat',
      'penerima': '-'
    };
  }
}

final addressManager = AddressManager();
