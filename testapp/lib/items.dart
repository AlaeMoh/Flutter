import 'package:flutter/material.dart';

class ItemsPage extends StatelessWidget {
  final String itemName;

  const ItemsPage({super.key, required this.itemName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(itemName),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          itemName,
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}