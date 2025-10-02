import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:test_ap/product_model.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  Box cartBox = Hive.box('cartBox');

  bool isInCart(int id) => cartBox.containsKey(id);

  void toggleCart(Product product) {
    if (isInCart(product.id)) {
      cartBox.delete(product.id);
    } else {
      cartBox.put(product.id, {
        'name': product.name,
        'price': product.price,
      });
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Container(
          padding: EdgeInsets.only(left: 10, right: 10),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                ListTile(
                  // minLeadingWidth: 20,
                  // dense: true
                  contentPadding: EdgeInsets.symmetric(horizontal: 0.0),

                  leading: CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(product.image),
                  ),
                  title: Text(product.name,
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w500)),
                  subtitle:
                      Text("₹${product.price}", style: TextStyle(fontSize: 18)),
                  trailing: IconButton(
                    icon: Icon(isInCart(product.id)
                        ? Icons.remove_shopping_cart_outlined
                        : Icons.add_shopping_cart),
                    onPressed: () {
                      toggleCart(product);
                      // Navigator.push(
                      //     context, MaterialPageRoute(builder: (_) => CartPage()));
                    },
                  ),
                ),

                // Padding(
                //   padding: const EdgeInsets.only(left: 90.0),
                //   child: Text("₹${product.price}", style: TextStyle(fontSize: 18)),
                // ),
                SizedBox(height: 20),
                // SizedBox(
                //   width: double.infinity,
                //   child: ElevatedButton(
                //     onPressed: () => toggleCart(product),
                //     child: Text(isInCart(product.id)
                //         ? "Remove from Cart"
                //         : "Add to Cart"),
                //   ),
                // ),
              ])),
    );
  }
}
