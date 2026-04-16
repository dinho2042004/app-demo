import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'detail_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/',

      routes: {'/': (context) => HomeScreen()},

      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final product = settings.arguments as Map<String, String>;

          return MaterialPageRoute(
            builder: (context) =>
                DetailScreen(name: product['name']!, price: product['price']!),
          );
        }
        return null;
      },
    );
  }
}
