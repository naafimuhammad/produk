import 'package:naafi_sudah_ketemu_arah/ui/minuman_detail.dart';
import 'package:naafi_sudah_ketemu_arah/ui/minuman_form.dart';
import 'package:flutter/material.dart';

class MinumanPage extends StatefulWidget {
  const MinumanPage({Key? key}) : super(key: key);

  @override
  _MinumanPageState createState() => _MinumanPageState();
}

class _MinumanPageState extends State<MinumanPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Minuman'),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MinumanForm(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: const [
          ItemMinuman(
            kodeMinuman: "M001",
            namaMinuman: "Es Teh",
            harga: 3000,
          ),
          ItemMinuman(
            kodeMinuman: "M002",
            namaMinuman: "Susu",
            harga: 5000,
          ),
          ItemMinuman(
            kodeMinuman: "M003",
            namaMinuman: "Kopi",
            harga: 6000,
          ),
        ],
      ),
    );
  }
}

class ItemMinuman extends StatelessWidget {
  final String? kodeMinuman;
  final String? namaMinuman;
  final int? harga;

  const ItemMinuman({
    Key? key,
    this.kodeMinuman,
    this.namaMinuman,
    this.harga,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text(namaMinuman.toString()),
          subtitle: Text(harga.toString()),
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MinumanDetail(
              kodeMinuman: kodeMinuman,
              namaMinuman: namaMinuman,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
}
