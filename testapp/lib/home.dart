import 'package:flutter/material.dart';
import 'package:testapp/favourite.dart';
import 'package:testapp/order.dart';
import 'package:testapp/profile.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> favorites = [];

  Widget buildCard(
    BuildContext context,
    String image,
    String title,
    String subtitle,
  ) {
    bool isSaved = favorites.contains(title);

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: Image.asset(image, width: 80, height: 60, fit: BoxFit.cover),
          ),
          Text(
            title,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
          Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey)),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 228, 228, 21),
                  minimumSize: Size(80, 30),
                  padding: EdgeInsets.symmetric(horizontal: 10),
                ),
                onPressed: () => Navigator.pushNamed(context, "/order"),
                child: Text("order now", style: TextStyle(fontSize: 10)),
              ),
              IconButton(
                icon: Icon(
                  isSaved ? Icons.favorite : Icons.favorite_border,
                  color: isSaved ? Colors.red : Colors.grey,
                  size: 20,
                ),
                onPressed: () {
                  setState(() {
                    if (isSaved) {
                      favorites.remove(title);
                    } else {
                      favorites.add(title);
                    }
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cilantro",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 244, 244, 68),
      ),
      body: Column(
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/hero3.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Product Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                physics: const BouncingScrollPhysics(),
                children: [
                  buildCard(
                    context,
                    'assets/images/1.jpg',
                    'Coffee & cookie',
                    'newoffer',
                  ),
                  buildCard(
                    context,
                    'assets/images/2.jpg',
                    'Coffee & honey cake',
                    'newoffer',
                  ),
                  buildCard(
                    context,
                    'assets/images/3.jpg',
                    'Coffee & croissant',
                    'newoffer',
                  ),
                  buildCard(
                    context,
                    'assets/images/4.jpg',
                    'Coffee & cheesecake',
                    'newoffer',
                  ),
                ],
              ),
            ),
          ),
          // Bottom Navigation
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: Icon(Icons.home, color: Colors.yellow[700]),
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(Icons.shopping_cart, color: Colors.grey),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            OrderPage(),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.person, color: Colors.grey),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfilePage()),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.favorite, color: Colors.grey),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            FavoritesPage(favoriteItems: favorites),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
