import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class BaseUrl {
  static String tambahProduk = "http://localhost/o3/create.php";
}

class CreateProduk extends StatefulWidget {
  const CreateProduk({Key? key}) : super(key: key);

  @override
  _CreateProdukState createState() => _CreateProdukState();
}

class _CreateProdukState extends State<CreateProduk> {
  final formKey = GlobalKey<FormState>();

  TextEditingController kodeProdukController = TextEditingController();
  TextEditingController namaProdukController = TextEditingController();
  TextEditingController hargaController = TextEditingController();
  TextEditingController gambarController = TextEditingController();

  Future<bool> createProduk() async {
    try {
      final response = await http.post(
        Uri.parse(BaseUrl.tambahProduk),
        body: {
          'kode_produk': kodeProdukController.text,
          'nama_produk': namaProdukController.text,
          'harga': hargaController.text,
          'gambar': gambarController.text,
        },
      );

      print("Response server: ${response.body}");

      final data = json.decode(response.body);

      if (data['status'] == 'success') {
        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal: ${data['message'] ?? ''}")),
        );
        return false;
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
      return false;
    }
  }

  void _onConfirm() async {
    if (formKey.currentState!.validate()) {
      bool success = await createProduk();
      if (success) {
        Navigator.pop(context, true); // kembali ke Home dan refresh
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Produk")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: kodeProdukController,
                decoration: const InputDecoration(
                    labelText: "Kode Produk", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Kode kosong" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: namaProdukController,
                decoration: const InputDecoration(
                    labelText: "Nama Produk", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Nama kosong" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: hargaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: "Harga", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Harga kosong" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: gambarController,
                decoration: const InputDecoration(
                    labelText: "Link Gambar", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Gambar kosong" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _onConfirm,
                child: const Text("Simpan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}