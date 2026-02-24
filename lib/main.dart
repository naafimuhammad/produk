import 'package:naafi_sudah_ketemu_arah/ui/minuman_page.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

@override
  Widget build(BuildContext context){
  return const MaterialApp(
    title: "Aplikasi Minuman segar",
    home: MinumanPage(),
  );
  }
}