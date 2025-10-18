import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gadget/ui/productdetail.dart';

class MobileScreen extends StatelessWidget {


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
      'name': '   POCO \n   POCO C55 (Forest Green)',
      'surname': '    6 GB RAM',
      'image': 'https://th.bing.com/th/id/OIP.AxgiVu-G9D6-DHLLLJmpMAHaHa?rs=1&pid=ImgDetMain',
      'prevpr': '13999',
      'price': '                         \₹7499',
      'perc':'   -45%  ',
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
      'name': '   POCO \n   POCO C55 (Forest Green)',
      'surname': '    6 GB RAM',
      'image': 'https://th.bing.com/th/id/OIP.AxgiVu-G9D6-DHLLLJmpMAHaHa?rs=1&pid=ImgDetMain',
      'prevpr': '13999',
      'price': '                         \₹7499',
      'perc':'   -45%  ',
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
      'name': '   POCO \n   POCO C55 (Forest Green)',
      'surname': '    6 GB RAM',
      'image': 'https://th.bing.com/th/id/OIP.AxgiVu-G9D6-DHLLLJmpMAHaHa?rs=1&pid=ImgDetMain',
      'prevpr': '13999',
      'price': '                         \₹7499',
      'perc':'   -45%  ',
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
      'name': '   POCO \n   POCO C55 (Forest Green)',
      'surname': '    6 GB RAM',
      'image': 'https://th.bing.com/th/id/OIP.AxgiVu-G9D6-DHLLLJmpMAHaHa?rs=1&pid=ImgDetMain',
      'prevpr': '13999',
      'price': '                         \₹7499',
      'perc':'   -45%  ',
      'rating': '4.5'
    }
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(

        ),
        body:SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Laptops',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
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
                                    style: TextStyle(fontSize: 12,color: Colors.green,fontWeight: FontWeight.w600),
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
              SizedBox(height: 50,)
            ],
          ),
        )
    );
  }
}

class LaptopScreen extends StatelessWidget {

  final List<Map<String, String>> topProducts = [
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
      'name': 'Lenovo \nLenovo Legion 5 Pro',
      'surname': '16 inch',
      'image': 'https://m.media-amazon.com/images/I/81NP9-dkh0L._AC_SS230_.jpg',
      'prevpr': '251000',
      'price': '                       \₹129990',
      'perc':'-48%  ',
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
      'name': 'Lenovo \nLenovo Legion 5 Pro',
      'surname': '16 inch',
      'image': 'https://m.media-amazon.com/images/I/81NP9-dkh0L._AC_SS230_.jpg',
      'prevpr': '251000',
      'price': '                       \₹129990',
      'perc':'-48%  ',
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
      body:SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Laptops',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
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
                                  style: TextStyle(fontSize: 12,color: Colors.green,fontWeight: FontWeight.w600),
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
            SizedBox(height: 50,)
          ],
        ),
      )
    );
  }
}


