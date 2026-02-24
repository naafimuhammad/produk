import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:naafi_sudah_ketemu_arah/models/api.dart';

class EditProduk extends StatefulWidget {
  final int id;
  final String kodeProduk;
  final String namaProduk;
  final int harga;
  final String? gambarUrl;

  const EditProduk({
    super.key,
    required this.id,
    required this.kodeProduk,
    required this.namaProduk,
    required this.harga,
    this.gambarUrl,
  });

  @override
  State<EditProduk> createState() => _EditProdukState();
}

class _EditProdukState extends State<EditProduk> {
  late TextEditingController kodeController;
  late TextEditingController namaController;
  late TextEditingController hargaController;
  late TextEditingController gambarController;

  @override
  void initState() {
    super.initState();
    kodeController = TextEditingController(text: widget.kodeProduk);
    namaController = TextEditingController(text: widget.namaProduk);
    hargaController = TextEditingController(text: widget.harga.toString());
    gambarController = TextEditingController(text: widget.gambarUrl ?? "");
  }

  Future<void> editProduk() async {
    try {
      var response = await http.post(
        Uri.parse(produk.edit),
        body: {
          "id": widget.id.toString(),
          "kode_produk": kodeController.text,
          "nama_produk": namaController.text,
          "harga": hargaController.text,
          "gambar": gambarController.text,
        },
      );

      final data = json.decode(response.body);

      if (data['status'] == 'success') {
        // 🔥 kirim data baru ke Detail
        Navigator.pop(context, {
          "id": widget.id.toString(),
          "kode_produk": kodeController.text,
          "nama_produk": namaController.text,
          "harga": hargaController.text,
          "gambar": gambarController.text,
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal: ${data['message']}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  Widget buildImage() {
    if (gambarController.text.isNotEmpty) {
      return Image.network(
        gambarController.text,
        height: 150,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 150,
            color: Colors.grey[300],
            child: const Icon(Icons.broken_image, size: 50),
          );
        },
      );
    } else {
      return Container(
        height: 150,
        color: Colors.grey[300],
        child: const Center(
          child: Icon(Icons.image_not_supported, size: 50),
        ),
      );
    }
  }

  @override
  void dispose() {
    kodeController.dispose();
    namaController.dispose();
    hargaController.dispose();
    gambarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Produk"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: kodeController,
              decoration: const InputDecoration(labelText: "Kode Produk"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: "Nama Produk"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Harga"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: gambarController,
              decoration: const InputDecoration(
                labelText: "URL Gambar",
                hintText: "https://example.com/gambar.jpg",
              ),
              onChanged: (_) {
                setState(() {});
              },
            ),
            const SizedBox(height: 20),
            buildImage(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: editProduk,
              child: const Text("Simpan Perubahan"),
            ),
          ],
        ),
      ),
    );
  }
}