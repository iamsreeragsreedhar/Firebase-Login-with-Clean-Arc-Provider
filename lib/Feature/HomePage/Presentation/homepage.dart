import 'package:fire_bse/Feature/auth/Presenation/Screens/provider/Loginprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
     final provider = context.watch<Loginprovider>();
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {
            provider.googleSignOut();
          }, icon: Icon(Icons.output_rounded)),
        ],
      ),

      body: Center(child: Text("This is a home page ")),
    );
  }
}
