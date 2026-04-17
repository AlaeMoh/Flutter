import 'package:flutter/material.dart';
import 'package:testapp/favourite.dart';
import 'package:testapp/order.dart';
import 'package:testapp/home.dart';
import 'package:testapp/profile.dart';
void main() {
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/",
      debugShowCheckedModeBanner: false,
      routes: {
        "/": (context) => HomePage(),
        "/profile": (context) => ProfilePage(),
        "/order": (context) => OrderPage(),
        "/favourite": (context) => FavoritesPage(favoriteItems: []),
  
      },
    );
  }
}




