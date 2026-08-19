class CartItem {
  final Map<String, String> produk;
  final String ukuran;
  int jumlah;

  CartItem({required this.produk, required this.ukuran, this.jumlah = 1});
}
