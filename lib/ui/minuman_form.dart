import 'package:naafi_sudah_ketemu_arah/ui/minuman_detail.dart';
import 'package:flutter/material.dart';

class MinumanForm extends StatefulWidget {
  const MinumanForm({Key? key}) : super(key: key);

  @override
  _MinumanFormState createState() => _MinumanFormState();
}

class _MinumanFormState extends State<MinumanForm> {
  final _kodeMinumanController = TextEditingController();
  final _namaMinumanController = TextEditingController();
  final _hargaMinumanController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Minuman'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _textboxKodeMinuman(),
            _textboxNamaMinuman(),
            _textboxHargaMinuman(),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  Widget _textboxKodeMinuman() {
    return TextField(
      decoration: const InputDecoration(labelText: "Kode Minuman"),
      controller: _kodeMinumanController,
    );
  }

  Widget _textboxNamaMinuman() {
    return TextField(
      decoration: const InputDecoration(labelText: "Nama Minuman"),
      controller: _namaMinumanController,
    );
  }

  Widget _textboxHargaMinuman() {
    return TextField(
      decoration: const InputDecoration(labelText: "Harga"),
      controller: _hargaMinumanController,
      keyboardType: TextInputType.number,
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MinumanDetail(
              kodeMinuman: _kodeMinumanController.text,
              namaMinuman: _namaMinumanController.text,
              harga: int.parse(_hargaMinumanController.text),
            ),
          ),
        );
      },
      child: const Text('Simpan'),
    );
  }
}
