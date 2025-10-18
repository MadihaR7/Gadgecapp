import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:gadget/cartview.dart';
import 'package:provider/provider.dart';

import '../model/cart.dart';

class ProductDetailScreen extends StatelessWidget {
  final Map<String, String> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // Create a list of images by repeating the image three times
    List<String> images = List.generate(3, (index) => product['image'] ?? '');

    // ValueNotifier to track current carousel index
    ValueNotifier<int> currentIndexNotifier = ValueNotifier<int>(0);

    var cartProvider = Provider.of<CartProvider>(context);


    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Carousel Slider
          AnimatedContainer(
            duration: Duration(seconds: 1), // Customize the animation duration as needed
            width: double.infinity,
            height: 200,
            child: CarouselSlider(
              options: CarouselOptions(
                enlargeCenterPage: true,
                autoPlay: false,
                aspectRatio: 16 / 9,
                enlargeStrategy: CenterPageEnlargeStrategy.height,
                scrollPhysics: BouncingScrollPhysics(),
                onPageChanged: (index, reason) {
                  // Update the current index when the page changes
                  currentIndexNotifier.value = index;
                },
              ),
              items: images.map((imageUrl) {
                return Builder(
                  builder: (BuildContext context) {
                    return Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                    );
                  },
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 10),

          // Indicator (Dots)
          ValueListenableBuilder<int>(
            valueListenable: currentIndexNotifier,
            builder: (context, currentIndex, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  images.length, // The number of images (dots)
                      (index) {
                        return AnimatedContainer(
                          duration: Duration(milliseconds: 900),
                          margin: EdgeInsets.symmetric(horizontal: 3),
                          height: 10,
                          width: currentIndex == index ? 20 : 10,
                          decoration: BoxDecoration(
                            color: currentIndex == index ? Colors.black : Colors.grey,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        );
                      }),
              );
            },
          ),

          SizedBox(height: 10),

          Text(
            product['name'] ?? 'No name',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            product['surname'] ?? 'No description',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 10,),
          Text(
            "   (32 GB/1 TB SSD/Windows 11 Home/8 GB Graphics/"
                "\n   NVIDIA GeForce RTX 3070) 16ACH6H Gaming Laptop\n"
                "   (16 Inch, Storm Grey (Top), Black (Bottom), 2.45 Kg,\n"
                "    With MS Office)",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w300,
            ),
          ),
          SizedBox(height: 10),
          Text("   Gadgec Saver Price",
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.green
            ),),
          Row(
            children: [

              // The price on the left
              Text(
                '${product['price']}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Spacer will push the next widget to the right
              Spacer(),

              Text(
                '${product['perc']}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green
                ),
              ),
              // The previous price on the right
              Text(
                '${product['prevpr']}',
                style: TextStyle(
                  fontSize: 16,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              Spacer(),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              SizedBox(width: 20),
              Container(
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(4),
                ),
                width: 60,
                height: 30,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,  // Center the content horizontally
                  children: [
                    Text(
                      product['rating'] ?? 'No rating',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                    SizedBox(width: 4),  // Add a small space between the text and the icon
                    Icon(
                      Icons.star,
                      color: Colors.white,
                      size: 16,
                    ),
                  ],
                ),
              ),
              Text("  Ratings"),
              Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8), // Rounded corners
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),

                ),
                onPressed: () {
                  // Add the item to the cart
                  cartProvider.addToCart(CartItem(
                    name: product['name'] ?? 'No name',
                    image: product['image'] ?? '',
                    surname: product['surname'] ?? '',
                    price: double.tryParse(product['price'] ?? '0.0') ?? 0.0,
                  ));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${product['name']} added to cart!')),
                  );
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => CartPage(),
                    ),
                  );
                },
                child: Text('Add to Cart',style: TextStyle(color: Colors.white),),
              ),
            ],
          ),
          SizedBox(height: 160,),
          Center(
            child: Container(
                decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(4)
                ),
                width: 380,
                height: 40,
                child: Center(child: TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Your order will be confirmed shortly!')),
                      );
                    },
                    child: Center(
                      child: Text("Buy Now",
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,color: Colors.white),),
                    ),
                     ))
            ),
          ),
        ],

      ),
    );
  }
}
