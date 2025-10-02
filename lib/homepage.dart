import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:test_ap/cart_page.dart';
import 'package:test_ap/product_detail_page.dart';
import 'package:test_ap/product_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Box cartBox = Hive.box('cartBox');

  int getCartCount() => cartBox.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.purple[100],
      appBar: AppBar(
        title: Text("Products"),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                      context, MaterialPageRoute(builder: (_) => CartPage()));
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: ValueListenableBuilder(
                  valueListenable: cartBox.listenable(),
                  builder: (context, Box box, _) {
                    return CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Text(
                        box.length.toString(),
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    );
                  },
                ),
              )
            ],
          )
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: products.length,
        itemBuilder: (_, index) {
          final product = products[index];
          return Container(
            margin: EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade800),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              // splashColor: Colors.purple,
              dense: true,
              selectedTileColor: Colors.red,
              title: Text(product.name,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              subtitle:
                  Text("₹${product.price}", style: TextStyle(fontSize: 16)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailPage(product: product),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
