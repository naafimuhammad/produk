class ProdukModel {
  final String kodeProduk;
  final String namaProduk;
  final int harga;
  final String? gambar;
  final int id;

  ProdukModel({
    required this.id,
    required this.kodeProduk,
    required this.namaProduk,
    required this.harga,
    this.gambar,
  });

  factory ProdukModel.fromJson(Map<String, dynamic> json) {
    return ProdukModel(
      id: int.parse(json['id'].toString()),
      kodeProduk: json['kode_produk'] ?? '',
      namaProduk: json['nama_produk'] ?? '',
      harga: int.parse(json['harga'].toString()),
      gambar: json['gambar'], // field gambar sesuai database
    );
  }

  static List<ProdukModel> fromJsonList(List list) {
    return list.map((json) => ProdukModel.fromJson(json)).toList();
  }

  // ✅ Tambahkan method toMap
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'kode_produk': kodeProduk,
      'nama_produk': namaProduk,
      'harga': harga,
      'gambar': gambar,
    };
  }
}