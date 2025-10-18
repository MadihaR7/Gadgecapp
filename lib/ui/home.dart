import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';


class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Carousel Slider images
  final List<String> imageList = [
    'https://thumbs.dreamstime.com/z/big-sale-electronics-store-vector-flat-concept-group-different-home-technics-label-price-tag-illustrations-blue-84914865.jpg',
    'https://static.vecteezy.com/system/resources/previews/004/564/892/non_2x/gadget-shop-horizontal-banner-vector.jpg',
    'https://static.vecteezy.com/system/resources/previews/001/925/571/original/online-shopping-store-on-website-and-mobile-phone-design-smart-business-marketing-concept-horizontal-view-illustration-vector.jpg',
  ];

  // Categories list
  final List<Map<String, String>> categories = [
    {'name': 'Laptops', 'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcRVR3y6k9e2e3q0czCpt0TpSBYhxg5qp0jY4k004SRLSwGKwGL0'},
    {'name': 'Mobile', 'image': 'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcT0puileawVIiJ7H6FJ7LnEdwsOTWTxTD7s-B4Eu3cRXpcZ-wQ9'},
    {'name': 'Headphones', 'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbNR8hx_EsvTDo_xs1MbVcCeuIOcxQWJ_3Xd_BrMG8jfHbss29'},
    {'name': 'Consoles', 'image': 'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcTlZBR_im7S14GbA5apwmszW7idc5UXN-h_zMytt3Q51h4bdOLJ'},
    {'name': 'Smartwatches', 'image': 'https://th.bing.com/th/id/OIP.e9GMiEwOZA2neV4JBfJjwQHaHa?w=169&h=180&c=7&r=0&o=5&dpr=1.5&pid=1.7'},
    {'name': 'Tablets', 'image': 'https://th.bing.com/th/id/OIP.y4TeQ2WQxHW0floNHllDoQHaHa?w=168&h=180&c=7&r=0&o=5&dpr=1.5&pid=1.7'},
  ];

  // Top Products list
  final List<Map<String, String>> topProducts = [
    {'name': 'POCO \nPOCO C55 (Forest Green)', 'surname': '6 GB RAM','image': 'https://th.bing.com/th/id/OIP.AxgiVu-G9D6-DHLLLJmpMAHaHa?rs=1&pid=ImgDetMain','price': '-45%       \₹7499', 'rating': '4.5'},
    {'name': 'Truke \nTruke Air Buds Lite','surname': '48 hrs Play time', 'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcTb1SA1Gz5G7ZIXUb_KsPQk0koYJfITvF6kIYC7enkiMEGnuDDA','price': '-70%        \₹899', 'rating': '4.5'},
    {'name': 'Seagate \nSeagate One Touch','surname': '6 GB RAM', 'image': 'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcQh-9LekQi6vqOsss5j5VR7vRkpCRda7luiAB2w1KdSaLr2g_XK','price': '-31%        \₹6199', 'rating': '4.5'},
    {'name': 'Lenovo \nLenovo Legion 5 Pro','surname': '16 inch', 'image': 'https://m.media-amazon.com/images/I/81NP9-dkh0L._AC_SS230_.jpg','price': '-48%        \₹129990', 'rating': '4.5'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Image(image: NetworkImage('https://th.bing.com/th/id/OIP.pI8LaS3m4DVGZXJ8eIXKIQAAAA?pid=ImgDet&w=30&h=30&c=7&dpr=1.5')),
        title: Text('Gadgec',style: TextStyle(color: Colors.redAccent,fontWeight: FontWeight.w800),),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {},
          ),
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
                  border: OutlineInputBorder(

                  ),
                ),
              ),
            ),
            // Carousel Slider with Indicator
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10), // Curved edges
              ),
              clipBehavior: Clip.antiAlias, // Ensures the content inside is clipped to the rounded shape
              child: CarouselSlider.builder(
                itemCount: imageList.length,
                itemBuilder: (context, index, realIndex) {
                  return Image.network(
                    imageList[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  );
                },
                options: CarouselOptions(
                  autoPlay: true,
                  enlargeCenterPage: true,
                  aspectRatio: 2.0,
                  viewportFraction: 1.0,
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
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(categories[index]['image']!),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(categories[index]['name']!),
                      ],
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
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: topProducts.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    // Product Image
                    Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(topProducts[index]['image']!),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    SizedBox(height: 8,),



                    Container(
                      decoration: BoxDecoration(
                          color: Colors.green,
                        borderRadius: BorderRadius.circular(4)
                      ),
                      alignment: Alignment.bottomRight,
                      width: 50,
                      height: 25,
                      child: Center(
                        child: Row(
                          children: [
                            Text("  4.3",style: TextStyle(color: Colors.white),),
                            Icon(Icons.star,color: Colors.white,size: 16,)
                          ],
                        ),
                      ),
                    ),

                    // Product Name
                    Text(topProducts[index]['name']!),
                    SizedBox(height: 4),

                    Row(
                      children: [
                        SizedBox(width: 60,),
                        Text(topProducts[index]['surname']!,style: TextStyle(fontSize: 10),),
                      ],
                    ),

                    SizedBox(height: 8),
                    // Price
                    Text(
                      topProducts[index]['price']!,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ],
                );
              },
            ),

            SizedBox(height: 38,),

            Center(
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(4)
                ),
                width: 100,
                height: 35,
                child: Center(child: TextButton(
                    onPressed: () {  },
                    child: Text("View more",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w200,color: Colors.white),)))
              ),
            ),
          ],
        ),

      ),

    );
  }
}