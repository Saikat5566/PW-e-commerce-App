import 'package:e_commerce_mobile_app/pages/my_cart_page.dart';
import 'package:flutter/material.dart';
import 'home_page.dart';

class ShoppingPage extends StatefulWidget {
  final String image, name, price;

  ShoppingPage({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  State<ShoppingPage> createState() => _ShoppingPageState();
}

class _ShoppingPageState extends State<ShoppingPage> {
  int selectIndex = 0;
  List<String> sizes = ['35', '36', '37', '38', '39', '40'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFFF8F8F8),
        leading: GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          ),
          child: Icon(Icons.arrow_back, color: Colors.black),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            height: 300,
            decoration: BoxDecoration(
              color: Color(0xFFF8F8F8),
              image: DecorationImage(
                image: AssetImage(widget.image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          SizedBox(height: 10),

          ListTile(
            title: Text(
              widget.name,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: List.generate(
                5,
                (index) => Icon(Icons.star, color: Color(0xFFFCBF0C)),
              ),
            ),
          ),

          SizedBox(height: 5),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'BDT ${widget.price}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
                Text(
                  'Available in Stock',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          ListTile(
            title: Text(
              'About',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            subtitle: Text(
              'The upgraded S6 SiP runs up to 20 percent faster,\nallowing apps to also launch 20 percent faster,\nwhile maintaining the same all-day 18-hour battery\nlife.',
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                sizes.length,
                (index) => GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MyCartPage(img: '', nm: '', prc: ''),
                      ),
                    );
                    setState(() {
                      selectIndex = index;
                    });
                  },
                  child: Container(
                    height: 43,
                    width: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Color(0xFFF8F8F8)),
                      color: selectIndex == index
                          ? Color(0xFF1F41BB)
                          : Colors.transparent,
                    ),
                    child: Center(
                      child: Text(
                        sizes[index],
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: selectIndex == index
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 20),

          Container(
            width: 330,
            height: 51,
            child: ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MyCartPage(
                    img: widget.image,
                    nm: widget.name,
                    prc: widget.price,
                  ),
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1F41BB),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                'Add to cart',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
