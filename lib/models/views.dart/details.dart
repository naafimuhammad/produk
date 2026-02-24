import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:naafi_sudah_ketemu_arah/models/api.dart';
import 'edit.dart';

class DetailProduk extends StatefulWidget {
  final Map produk;

  const DetailProduk(this.produk, {Key? key}) : super(key: key);

  @override
  State<DetailProduk> createState() => _DetailProdukState();
}

class _DetailProdukState extends State<DetailProduk> {
  late Map produkData;

  @override
  void initState() {
    super.initState();
    produkData = Map.from(widget.produk);
  }

  // ================= DELETE =================
  void deleteProduk() async {
    final response = await http.post(
      Uri.parse(produk.hapus),
      body: {
        "id": produkData['id'].toString(),
      },
    );

    final data = json.decode(response.body);

    if (data['status'] == 'success') {
      Navigator.pop(context, true);

      Fluttertoast.showToast(
        msg: "Produk berhasil dihapus",
        backgroundColor: Colors.green,
        textColor: Colors.white,
      );
    } else {
      Fluttertoast.showToast(
        msg: "Gagal menghapus produk",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

  void confirmDelete() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: const Text("Yakin ingin menghapus produk ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              deleteProduk();
            },
            child: const Text(
              "Hapus",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  // ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: confirmDelete,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            produkData['gambar'] != null &&
                    produkData['gambar'].toString().isNotEmpty
                ? Image.network(
                    produkData['gambar'],
                    height: 200,
                    fit: BoxFit.cover,
                  )
                : Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(Icons.image_not_supported, size: 50),
                    ),
                  ),
            const SizedBox(height: 16),
            const Text("Kode Produk",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(produkData['kode_produk'] ?? "-"),
            const SizedBox(height: 10),
            const Text("Nama Produk",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(produkData['nama_produk'] ?? "-"),
            const SizedBox(height: 10),
            const Text("Harga",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(produkData['harga']?.toString() ?? "-"),
          ],
        ),
      ),

      // ================= EDIT =================
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.edit),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditProduk(
                id: int.parse(produkData['id'].toString()),
                kodeProduk: produkData['kode_produk'],
                namaProduk: produkData['nama_produk'],
                harga: int.parse(produkData['harga'].toString()),
                gambarUrl: produkData['gambar'],
              ),
            ),
          );

          if (result != null) {
            setState(() {
              produkData = result;
            });

            // 🔥 WAJIB supaya Home ikut update
            Navigator.pop(context, result);
          }
        },
      ),
    );
  }
}