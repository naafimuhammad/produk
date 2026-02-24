import 'package:flutter/material.dart';

class MinumanDetail extends StatefulWidget {
  final String? kodeMinuman;
  final String? namaMinuman;
  final int? harga;

  const MinumanDetail({
    Key? key,
    this.kodeMinuman,
    this.namaMinuman,
    this.harga,
  }) : super(key: key);

  @override
  _MinumanDetailState createState() => _MinumanDetailState();
}

class _MinumanDetailState extends State<MinumanDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Minuman'),
      ),
      body: Column(
        children: [
          Text("Kode Minuman : ${widget.kodeMinuman}"),
          Text("Nama Minuman : ${widget.namaMinuman}"),
          Text("Harga : ${widget.harga}"),
        ],
      ),
    );
  }
}
