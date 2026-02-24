import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FormProduk extends StatefulWidget {
  const FormProduk({super.key});

  @override
  State<FormProduk> createState() => _FormProdukState();
}

class _FormProdukState extends State<FormProduk> {
  final _formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();
  final kodeController = TextEditingController();
  final hargaController = TextEditingController();
  final stokController = TextEditingController();
  final tanggalController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: SingleChildScrollView(
        child: Column(
          children: [
            txtNamaProduk(),
            txtKodeProduk(),
            txtHarga(),
            txtStok(),
            txtTanggal(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Produk berhasil disimpan'),
                    ),
                  );
                }
              },
              child: const Text('SIMPAN'),
            ),
          ],
        ),
      ),
    );
  }

  Widget txtNamaProduk() {
    return TextFormField(
      controller: namaController,
      decoration: const InputDecoration(
        labelText: 'Nama Produk',
        prefixIcon: Icon(Icons.inventory),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return 'Nama produk wajib diisi';
        }
        return null;
      },
    );
  }

  Widget txtKodeProduk() {
    return TextFormField(
      controller: kodeController,
      decoration: const InputDecoration(
        labelText: 'Kode Produk',
        prefixIcon: Icon(Icons.qr_code),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return 'Kode produk wajib diisi';
        }
        return null;
      },
    );
  }

  Widget txtHarga() {
    return TextFormField(
      controller: hargaController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Harga',
        prefixIcon: Icon(Icons.attach_money),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return 'Harga wajib diisi';
        }
        return null;
      },
    );
  }

  Widget txtStok() {
    return TextFormField(
      controller: stokController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Stok',
        prefixIcon: Icon(Icons.storage),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return 'Stok wajib diisi';
        }
        return null;
      },
    );
  }

  Widget txtTanggal() {
    return TextFormField(
      controller: tanggalController,
      readOnly: true,
      decoration: const InputDecoration(
        labelText: 'Tanggal Masuk',
        prefixIcon: Icon(Icons.date_range),
      ),
      onTap: () async {
        DateTime? date = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime(2100),
        );
        if (date != null) {
          tanggalController.text =
              DateFormat('yyyy-MM-dd').format(date);
        }
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Tanggal wajib diisi';
        }
        return null;
      },
    );
  }
}
