import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:gadget/ui/productdetail.dart';
import 'package:gadget/ui/view.dart';
import 'package:provider/provider.dart';

import '../categories.dart';
import '../model/cart.dart';


class HomeOne extends StatefulWidget {
  @override
  State<HomeOne> createState() => _HomeOneState();
}

class _HomeOneState extends State<HomeOne> {
  // Carousel Slider images
  final List<String> imageList = [
    'https://thumbs.dreamstime.com/z/big-sale-electronics-store-vector-flat-concept-group-different-home-technics-label-price-tag-illustrations-blue-84914865.jpg',
    'https://static.vecteezy.com/system/resources/previews/004/564/892/non_2x/gadget-shop-horizontal-banner-vector.jpg',
    'https://static.vecteezy.com/system/resources/previews/001/925/571/original/online-shopping-store-on-website-and-mobile-phone-design-smart-business-marketing-concept-horizontal-view-illustration-vector.jpg',
  ];

  int _currentIndex = 0;

  // Categories list
  final List<Map<String, String>> categories = [
    {
      'name': 'Laptops',
      'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcRVR3y6k9e2e3q0czCpt0TpSBYhxg5qp0jY4k004SRLSwGKwGL0'
    },
    {
      'name': 'Mobile',
      'image': 'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcT0puileawVIiJ7H6FJ7LnEdwsOTWTxTD7s-B4Eu3cRXpcZ-wQ9'
    },
    {
      'name': 'Headphones',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbNR8hx_EsvTDo_xs1MbVcCeuIOcxQWJ_3Xd_BrMG8jfHbss29'
    },
    {
      'name': 'Consoles',
      'image': 'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcTlZBR_im7S14GbA5apwmszW7idc5UXN-h_zMytt3Q51h4bdOLJ'
    },
    {
      'name': 'Smartwatches',
      'image': 'https://th.bing.com/th/id/OIP.e9GMiEwOZA2neV4JBfJjwQHaHa?w=169&h=180&c=7&r=0&o=5&dpr=1.5&pid=1.7'
    },
    {
      'name': 'Tablets',
      'image': 'https://th.bing.com/th/id/OIP.y4TeQ2WQxHW0floNHllDoQHaHa?w=168&h=180&c=7&r=0&o=5&dpr=1.5&pid=1.7'
    },
  ];


  void _navigateToCategory(String categoryName) {
    switch (categoryName) {
      case 'Mobile':
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => MobileScreen()));
        break;
      case 'Laptops':
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => LaptopScreen()));
        break;
      default:
        print('Category not found!');
    }
  }

  // Top Products list
  final List<Map<String, String>> topProducts = [
    {
      'name': '   POCO \n   POCO C55 (Forest Green)',
      'surname': '    6 GB RAM',
      'image': 'https://th.bing.com/th/id/OIP.AxgiVu-G9D6-DHLLLJmpMAHaHa?rs=1&pid=ImgDetMain',
      'prevpr': '13999',
      'price': '                         \₹7499',
      'perc': '   -45%  ',
      'rating': '4.5',

    },
    {
      'name': 'Truke \nTruke Air Buds Lite',
      'surname': '48 hrs Play time',
      'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcTb1SA1Gz5G7ZIXUb_KsPQk0koYJfITvF6kIYC7enkiMEGnuDDA',
      'prevpr': '2999',
      'price': '                               \₹899',
      'perc': '-70%  ',
      'rating': '4.5'
    },
    {
      'name': '   Seagate \n   Seagate One Touch',
      'surname': '    6 GB RAM',
      'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcQh-9LekQi6vqOsss5j5VR7vRkpCRda7luiAB2w1KdSaLr2g_XK',
      'prevpr': '8999',
      'price': '                         \₹6199',
      'perc': '   -31%  ',
      'rating': '4.5'
    },
    {
      'name': 'Lenovo \nLenovo Legion 5 Pro',
      'surname': '16 inch',
      'image': 'https://m.media-amazon.com/images/I/81NP9-dkh0L._AC_SS230_.jpg',
      'prevpr': '251000',
      'price': '                       \₹129990',
      'perc': '-48%  ',
      'rating': '4.5'
    },
  ];

  @override
  Widget build(BuildContext context) {
    var cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        // leading: Icon(Icons.arrow_upward,color: Colors.redAccent,size: 30,),
        title: Text('Gadgec', style: TextStyle(
            color: Colors.redAccent, fontWeight: FontWeight.w800)),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
              ),
              if (cartProvider.cartItemCount > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: BoxConstraints(
                      minWidth: 20,
                      minHeight: 20,
                    ),
                    child: Text(
                      cartProvider.cartItemCount.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: 10),
          CircleAvatar(
            backgroundImage: NetworkImage(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTD_Al1zljX0UnrusVZOZ0SYGF9Aa1tEw3tAWVgR8EBsRyy4DLU'),
          ),
          SizedBox(width: 10)
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search product that you wish to buy',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            // Carousel Slider with Indicator
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    CarouselSlider.builder(
                      itemCount: imageList.length,
                      itemBuilder: (context, index, realIndex) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            imageList[index],
                            width: double.infinity,
                            height: 160,
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                      options: CarouselOptions(
                        autoPlay: true,
                        enlargeCenterPage: true,
                        aspectRatio: 2.0,
                        viewportFraction: 1.0,
                        onPageChanged: (index, reason) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 10),
                    // Indicator below the carousel
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(imageList.length, (index) {
                        return AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          margin: EdgeInsets.symmetric(horizontal: 3),
                          height: 10,
                          width: _currentIndex == index ? 20 : 10,
                          decoration: BoxDecoration(
                            color: _currentIndex == index
                                ? Colors.black
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),

            // Categories Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Categories',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () =>
                        _navigateToCategory(categories[index]['name']!),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Container(
                            height: 65,
                            width: 65,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(
                                    categories[index]['image']!),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(categories[index]['name']!),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Top Products Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Top Products',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              height: 520,
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                // Prevents scrolling inside GridView
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20.0,
                  mainAxisSpacing: 70.0,
                ),
                itemCount: topProducts.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      // Navigate to the product detail page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ProductDetailScreen(
                                product: topProducts[index],
                              ),
                        ),
                      );
                    },
                    child: Container(
                      height: 500,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                              height: 56,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(
                                      topProducts[index]['image']!),
                                  fit: BoxFit.contain,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),

                          SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(child: SizedBox(width: 160)),
                              Container(
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  alignment: Alignment.center,
                                  width: 50,
                                  height: 25,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        "  4.3",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      Icon(
                                        Icons.star,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Text(
                            topProducts[index]['name']!,
                            style: TextStyle(fontWeight: FontWeight.bold),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4),
                          Text(
                            topProducts[index]['surname']!,
                            style: TextStyle(fontSize: 10),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  topProducts[index]['perc']!,
                                  style: TextStyle(fontSize: 12,
                                      color: Colors.green,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  topProducts[index]['prevpr']!,
                                  style: TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      fontSize: 12),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  topProducts[index]['price']!,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),



            Center(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(4),
                ),
                width: 100,
                height: 35,
                child: Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => ViewProducts(),
                        ),
                      );
                    },
                    child: Text(
                      "View more",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 60,)
          ],
        ),
      ),
    );
  }
}