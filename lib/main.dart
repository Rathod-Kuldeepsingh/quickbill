import 'package:flutter/material.dart';
import 'package:quickbill/Home/Input.dart';
import 'package:quickbill/Home/homescreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // any async setup here
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}

