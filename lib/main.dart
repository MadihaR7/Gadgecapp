import 'package:flutter/material.dart';
import 'package:gadget/productdetailpage.dart';
import 'package:gadget/ui/home.dart';
import 'package:gadget/ui/homeone.dart';
import 'package:gadget/ui/login.dart';
import 'package:gadget/ui/view.dart';
import 'package:provider/provider.dart';
import 'cartview.dart';
import 'gadgetdata.dart';
import 'model/cart.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gadgec',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Login(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/cart': (context) => CartPage(),
      },
    );
  }
}

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gadget Shop'),
      ),
      body: ListView.builder(
        itemCount: gadgets.length,
        itemBuilder: (context, index) {
          final gadget = gadgets[index];
          return ListTile(
            leading: Image.network(gadget.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
            title: Text(gadget.name),
            subtitle: Text('\$${gadget.price.toStringAsFixed(2)}'),
            onTap: () {
              // Navigate to Product Detail Page
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailPage(gadget: gadget),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

