import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'model/cart.dart';

class CartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Your Cart',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: cartProvider.cartItems.isEmpty
          ? Center(child: Text('Your cart is empty'))
          : ListView.builder(
        itemCount: cartProvider.cartItems.length,
        itemBuilder: (context, index) {
          final cartItem = cartProvider.cartItems[index];

          return Card(
            child: ListTile(
              leading: Image.network(cartItem.image, width: 50, height: 50),
              title: Text(cartItem.name),
              // subtitle: Text('\₹${cartItem.price.toStringAsFixed(1)}'),
              trailing: IconButton(
                icon: Icon(Icons.remove_shopping_cart),
                onPressed: () {
                  // Call the removeFromCart function when the remove button is pressed
                  cartProvider.removeFromCart(cartItem);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
