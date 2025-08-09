// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:quickbill/Home/Input.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 120),
            SizedBox(
              height: 200,
              width: 250,
              child: Lottie.asset(
                'assets/invoice.json',
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'QuickBill',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            // 🧾 Create Invoice Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Card(
                color: Colors.grey.shade100,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                child: ListTile(
                  minTileHeight: 80,
                  leading: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Image.asset('assets/p1.png',),
                  ),
                  subtitle: Text("Generate Invoice",
                  textAlign: TextAlign.center,),
                  title: const Text("Create New Invoice",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  ),),
                  trailing: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Image.asset('assets/arrow.jpg',),
                  ),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => InvoiceForm()));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
