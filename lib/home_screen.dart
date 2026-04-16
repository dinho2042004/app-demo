import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> products = [
    {"name": "Áo thun", "price": "100k"},
    {"name": "Quần jean", "price": "300k"},
    {"name": "Giày sneaker", "price": "500k"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shop Quần áo"),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),

      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            margin: EdgeInsets.symmetric(vertical: 8),

            child: ListTile(
              leading: Icon(Icons.shopping_bag, color: Colors.purple),

              title: Text(
                products[index]['name']!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text(products[index]['price']!),

              trailing: Icon(Icons.arrow_forward_ios, size: 16),

              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/detail',
                  arguments: products[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
