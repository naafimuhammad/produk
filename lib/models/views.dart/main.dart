import 'package:naafi_sudah_ketemu_arah/models/views.dart/home.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

@override
  Widget build(BuildContext context){
  return const MaterialApp(
    title: "Aplikasi Produk",
    home: Home(),
  );
  }
}