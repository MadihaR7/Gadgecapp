import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gadget/ui/productdetail.dart';

import '../categories.dart';

class ViewProducts extends StatefulWidget {
  ViewProducts({super.key});

  @override
  State<ViewProducts> createState() => _ViewProductsState();
}

class _ViewProductsState extends State<ViewProducts> {
  final List<Map<String, String>> categories = [
    {'name': 'All', 'image': 'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcTu8EsaG8cHbVBHow5KqnTz9BVrFcJH78yg73fN4UX7BjTC73Fs'},
    {'name': 'Laptops', 'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcRVR3y6k9e2e3q0czCpt0TpSBYhxg5qp0jY4k004SRLSwGKwGL0'},
    {'name': 'Mobile', 'image': 'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcT0puileawVIiJ7H6FJ7LnEdwsOTWTxTD7s-B4Eu3cRXpcZ-wQ9'},
    {'name': 'Headphones', 'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbNR8hx_EsvTDo_xs1MbVcCeuIOcxQWJ_3Xd_BrMG8jfHbss29'},
    {'name': 'Consoles', 'image': 'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcTlZBR_im7S14GbA5apwmszW7idc5UXN-h_zMytt3Q51h4bdOLJ'},
    {'name': 'Smartwatches', 'image': 'https://th.bing.com/th/id/OIP.e9GMiEwOZA2neV4JBfJjwQHaHa?w=169&h=180&c=7&r=0&o=5&dpr=1.5&pid=1.7'},
    {'name': 'Tablets', 'image': 'https://th.bing.com/th/id/OIP.y4TeQ2WQxHW0floNHllDoQHaHa?w=168&h=180&c=7&r=0&o=5&dpr=1.5&pid=1.7'},
  ];

  // Method to navigate based on category name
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
    // Add similar cases for other categories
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
      'perc':'   -45%  ',
      'rating': '4.5'
    },
    {
      'name': 'Truke \nTruke Air Buds Lite',
      'surname': '48 hrs Play time',
      'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcTb1SA1Gz5G7ZIXUb_KsPQk0koYJfITvF6kIYC7enkiMEGnuDDA',
      'prevpr': '2999',
      'price': '                               \₹899',
      'perc':'-70%  ',
      'rating': '4.5'
    },
    {
      'name': '   Seagate \n   Seagate One Touch',
      'surname': '    6 GB RAM',
      'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcQh-9LekQi6vqOsss5j5VR7vRkpCRda7luiAB2w1KdSaLr2g_XK',
      'prevpr': '8999',
      'price': '                         \₹6199',
      'perc':'   -31%  ',
      'rating': '4.5'
    },
    {
      'name': 'Lenovo \nLenovo Legion 5 Pro',
      'surname': '16 inch',
      'image': 'https://m.media-amazon.com/images/I/81NP9-dkh0L._AC_SS230_.jpg',
      'prevpr': '251000',
      'price': '                       \₹129990',
      'perc':'-48%  ',
      'rating': '4.5'
    },
    {
      'name': '   POCO \n   POCO C55 (Forest Green)',
      'surname': '    6 GB RAM',
      'image': 'https://th.bing.com/th/id/OIP.AxgiVu-G9D6-DHLLLJmpMAHaHa?rs=1&pid=ImgDetMain',
      'prevpr': '13999',
      'price': '                         \₹7499',
      'perc':'   -45%  ',
      'rating': '4.5'
    },
    {
      'name': 'Truke \nTruke Air Buds Lite',
      'surname': '48 hrs Play time',
      'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcTb1SA1Gz5G7ZIXUb_KsPQk0koYJfITvF6kIYC7enkiMEGnuDDA',
      'prevpr': '2999',
      'price': '                               \₹899',
      'perc':'-70%  ',
      'rating': '4.5'
    },
    {
      'name': '   Seagate \n   Seagate One Touch',
      'surname': '    6 GB RAM',
      'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcQh-9LekQi6vqOsss5j5VR7vRkpCRda7luiAB2w1KdSaLr2g_XK',
      'prevpr': '8999',
      'price': '                         \₹6199',
      'perc':'   -31%  ',
      'rating': '4.5'
    },
    {
      'name': 'Lenovo \nLenovo Legion 5 Pro',
      'surname': '16 inch',
      'image': 'https://m.media-amazon.com/images/I/81NP9-dkh0L._AC_SS230_.jpg',
      'prevpr': '251000',
      'price': '                       \₹129990',
      'perc':'-48%  ',
      'rating': '4.5'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Top Products',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
            Container(
              height: 150,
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
            SizedBox(height: 10,),
            Container(
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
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
                            builder: (context) => ProductDetailScreen(
                              product: topProducts[index],
                            ),
                          ),
                        );
                      },
                  child:  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                              height: 120,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(topProducts[index]['image']!),
                                  fit: BoxFit.contain,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                        ),

                        SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(child: SizedBox(width: 160,)),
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
                                style: TextStyle(fontSize: 12),
                              ),
                            ),

                            Expanded(
                              child: Text(
                                  topProducts[index]['prevpr']!,
                                  style: TextStyle(decoration: TextDecoration.lineThrough,fontSize: 12)
                              ),
                            ),

                            Expanded(
                              child: Text(
                                topProducts[index]['price']!,
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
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
            SizedBox(height: 40,)
          ],
        ),
      ),
    );
  }
}
