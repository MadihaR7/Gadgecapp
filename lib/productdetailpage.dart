import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'gadgets.dart';

class ProductDetailPage extends StatelessWidget {
  final Gadget gadget;

  ProductDetailPage({required this.gadget});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(gadget.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(gadget.imageUrl),
            SizedBox(height: 16),
            Text(gadget.name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('\$${gadget.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 20)),
            SizedBox(height: 16),
            Text(gadget.description),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // Add to Cart functionality (not implemented yet)
              },
              child: Text('Add to Cart'),
            ),
          ],
        ),
      ),
    );
  }
}
