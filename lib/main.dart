import 'package:flutter/material.dart';
import 'package:mess_meal/messHomePage.dart';

void main() {
  runApp(const MessManagementApp());
}

class MessManagementApp extends StatelessWidget {
  const MessManagementApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
      home: const MessHomePage(),
    );
  }
}
