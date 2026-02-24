import 'package:flutter/material.dart';

void main(){
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 255, 0, 0),
          title: Text('Firt Project'),
        ),
        backgroundColor: const Color.fromARGB(255, 1, 1, 1),
        body: Center(
          child: Text(
            "jurdun 1 kali di bandingin sama jurdun 9 kali, #KingMM93",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
            ),
          ),
        ),
      ),
    ),
  );
}