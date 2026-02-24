import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:naafi_sudah_ketemu_arah/models/mproduk.dart';
import 'package:naafi_sudah_ketemu_arah/models/api.dart';
import 'create.dart';
import 'details.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Home> {
  List<ProdukModel> listProduk = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getProduk();
  }

  // ================= GET DATA =================
  Future<void> getProduk() async {
    final response = await http.get(Uri.parse(produk.data));

    if (response.statusCode == 200) {
      final items = json.decode(response.body) as List;
      setState(() {
        listProduk = ProdukModel.fromJsonList(items);
        isLoading = false;
      });
    } else {
      throw Exception("Gagal load data produk");
    }
  }

  // ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List Data Produk"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : listProduk.isEmpty
              ? const Center(child: Text("Data produk kosong"))
              : ListView.builder(
                  itemCount: listProduk.length,
                  itemBuilder: (context, index) {
                    final data = listProduk[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        leading: data.gambar != null &&
                                data.gambar!.isNotEmpty
                            ? Image.network(
                                data.gambar!,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                width: 50,
                                height: 50,
                                color: Colors.grey[300],
                                child: const Icon(
                                    Icons.image_not_supported),
                              ),
                        title: Text(
                          data.namaProduk,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          "Kode: ${data.kodeProduk}\nHarga: Rp ${data.harga}",
                        ),
                        trailing:
                            const Icon(Icons.arrow_forward_ios),

                        // ================= DETAIL =================
                        onTap: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailProduk({
                                'id': data.id,
                                'kode_produk': data.kodeProduk,
                                'nama_produk': data.namaProduk,
                                'harga': data.harga,
                                'gambar': data.gambar ?? '',
                              }),
                            ),
                          );

                          // 🔥 UPDATE TANPA REFRESH API
                          if (result != null) {
                            setState(() {
                              listProduk[index] = ProdukModel(
                                id: int.parse(result['id'].toString()),
                                kodeProduk: result['kode_produk'],
                                namaProduk: result['nama_produk'],
                                harga: int.parse(result['harga'].toString()),
                                gambar: result['gambar'],
                              );
                            });
                          }
                        },
                      ),
                    );
                  },
                ),

      // ================= TAMBAH =================
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrange,
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CreateProduk(),
            ),
          );

          // kalau tambah, reload sekali saja
          if (result != null) {
            getProduk();
          }
        },
      ),
    );
  }
}