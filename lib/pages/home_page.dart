import 'package:e_commerce_mobile_app/pages/favourite.dart';
import 'package:e_commerce_mobile_app/pages/setup_screen.dart';
import 'package:e_commerce_mobile_app/pages/shopping_page.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'my_cart_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  int _currentIndex = 0;

  final List<String> image = [
    'assets/images/6a7ba32baea10f1dcff705927fbe014ee542b68d.png',
    'assets/images/0c2c11d1fa1d2b9b319b79e56b4103ba53c519cc.png',
    'assets/images/acfd47978a0a8bde863f8ff5a78d08e68ed02439.png',
    'assets/images/a7f7fbfd09d31d79089c8f3739f0213e25781ae3.png',
  ];

  final List<String> name = [
    'Redmi Note 4',
    'Apple Watch - series 6',
    'Bulgari Octo Roma',
    'Casio F-91W',
  ];

  final List<String> prices = ['14,990', '32,000', '1,511,100', '4,500'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Container(
              height: 41,
              width: 41,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.5),
                color: Color(0xFFF6F6F6),
              ),
              child: Icon(Icons.search),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Hello Fola',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(
                        Icons.front_hand_outlined,
                        color: Color(0xFF1F41BB),
                        size: 20,
                      ),
                    ],
                  ),
                  Text(
                    'Let’s start shopping!',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      color: Colors.black38,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      height: 130,
                      width: 285,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xFF1F41BB),
                        image: DecorationImage(
                          image: AssetImage(
                            'assets/images/73011387fd3e88580a94baf0f35b71a592986f20.png',
                          ),
                          alignment: Alignment.centerRight,
                        ),
                      ),

                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              '20% OFF DURING THE',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            subtitle: Text(
                              'WEEKEND',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Align(
                              alignment: Alignment.bottomLeft,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                ),
                                child: Text(
                                  "Get Now",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFFF17547),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 20),
                    Container(
                      height: 130,
                      width: 285,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xFF1F41BB),
                        image: DecorationImage(
                          image: AssetImage(
                            'assets/images/73011387fd3e88580a94baf0f35b71a592986f20.png',
                          ),
                          alignment: Alignment.centerRight,
                        ),
                      ),

                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              '20% OFF DURING THE',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            subtitle: Text(
                              'WEEKEND',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Align(
                              alignment: Alignment.bottomLeft,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF50D63B),
                                ),
                                child: Text(
                                  "Get Now",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Top Categories',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                  ),

                  Text(
                    'See All',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Color(0xFF1F41BB),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 33),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 62,
                      width: 64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7.27),
                        color: Color(0xFFF8F8F8),
                      ),
                      child: Icon(Icons.watch),
                    ),
                    SizedBox(width: 12),
                    Container(
                      height: 62,
                      width: 64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7.27),
                        color: Color(0xFFF8F8F8),
                      ),
                      child: Icon(FontAwesomeIcons.shirt),
                    ),
                    SizedBox(width: 12),
                    Container(
                      height: 62,
                      width: 64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7.27),
                        color: Color(0xFFF8F8F8),
                      ),
                      child: Icon(Icons.shopping_bag_rounded),
                    ),
                    SizedBox(width: 12),
                    Container(
                      height: 62,
                      width: 64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7.27),
                        color: Color(0xFFF8F8F8),
                      ),
                      child: Icon(FontAwesomeIcons.shoePrints),
                    ),
                    SizedBox(width: 12),
                    Container(
                      height: 62,
                      width: 64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7.27),
                        color: Color(0xFFF8F8F8),
                      ),
                      child: Icon(FontAwesomeIcons.hatCowboy),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 33),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.builder(
                itemCount: 4,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 174 / 225,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                ),
                itemBuilder: (context, index) => GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ShoppingPage(
                        image: image[index],
                        name: name[index],
                        price: prices[index],
                      ),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFF8F8F8),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              child: Image.asset(
                                image[index],
                                width: double.infinity,
                                height: 140,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                height: 22,
                                width: 22,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF8F8F8),
                                  borderRadius: BorderRadius.circular(11),
                                  border: Border.all(color: Color(0xFFCFCFCF)),
                                ),
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Favourite(),
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.favorite,
                                    size: 12,
                                    color: Color(0xFFCFCFCF),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        Padding(
                          padding: const EdgeInsets.only(left: 10, bottom: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Align(alignment: Alignment.bottomLeft),
                              Text(
                                name[index],
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                prices[index],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Color(0xFF1F41BB),
        unselectedItemColor: Colors.black,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          }

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Favourite()),
            );
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MyCartPage(
                  img: image[index],
                  nm: name[index],
                  prc: prices[index],
                ),
              ),
            );
          }

          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SetupScreen()),
            );
          }
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }
}
