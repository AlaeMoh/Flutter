import 'package:flutter/material.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 244, 244, 68),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: CustomSearchHintDelegate(hintText: "Search menu..."),
              );
            },
          ),
        ],
      ),
      body: const Center(
        child: Text("Search for your coffee"),
      ),
    );
  }
}

class CustomSearchHintDelegate extends SearchDelegate<String> {
  final List<Map<String, String>> coffeeMenu = [
    {"name": "coffee & cookie", "image": "assets/images/1.jpg"},
    {"name": "coffee & honey cake", "image": "assets/images/2.jpg"},
    {"name": "coffee & croissant", "image": "assets/images/3.jpg"},
    {"name": "coffee & cheese cake", "image": "assets/images/4.jpg"},
  ];

  CustomSearchHintDelegate({required String hintText})
      : super(searchFieldLabel: hintText);

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, ""),
    );
  }

  @override 
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = "";
        },
      ),
    ];
  }

  @override 
  Widget buildSuggestions(BuildContext context) {
    final suggestions = coffeeMenu.where((item) {
      return item["name"]!
          .toLowerCase()
          .contains(query.toLowerCase());
    }).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final item = suggestions[index];

        return ListTile(
          leading: Image.asset(
            item["image"]!,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
          title: Text(item["name"]!),
          onTap: () {
            close(context, item["name"]!);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ItemDetailsPage(
                  itemName: item["name"]!,
                  image: item["image"]!,
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override 
  Widget buildResults(BuildContext context) {
    return Center(
      child: Text(
        query,
        style: const TextStyle(fontSize: 24),
      ),
    );
  }
}

class ItemDetailsPage extends StatelessWidget {
  final String itemName;
  final String image;

  const ItemDetailsPage({
    super.key,
    required this.itemName,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(itemName),
        centerTitle: true,
        backgroundColor: Colors.amber[400], 
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Container(
              padding: const EdgeInsets.all(30),
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                mainAxisSize: MainAxisSize.min, 
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      image,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    itemName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Premium Selection",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
          
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}