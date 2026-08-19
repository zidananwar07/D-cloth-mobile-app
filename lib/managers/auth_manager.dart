import 'package:flutter/material.dart';

// Manager sederhana untuk status login (belum terhubung ke backend/API)
class AuthManager {
  static final AuthManager _instance = AuthManager._internal();
  factory AuthManager() => _instance;
  AuthManager._internal();

  final ValueNotifier<bool> isLoggedInNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<String> namaPenggunaNotifier = ValueNotifier<String>('Nama Pengguna');
  final ValueNotifier<String> emailPenggunaNotifier = ValueNotifier<String>('pengguna@email.com');

  void login(String email) {
    emailPenggunaNotifier.value = email;
    isLoggedInNotifier.value = true;
  }

  void register(String nama, String email) {
    namaPenggunaNotifier.value = nama;
    emailPenggunaNotifier.value = email;
    isLoggedInNotifier.value = true;
  }

  void logout() {
    isLoggedInNotifier.value = false;
  }
}

final authManager = AuthManager();
