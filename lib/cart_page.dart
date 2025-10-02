import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CartPage extends StatelessWidget {
  final Box cartBox = Hive.box('cartBox');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Your Cart")),
      body: ValueListenableBuilder(
        valueListenable: cartBox.listenable(),
        builder: (context, Box box, _) {
          if (box.isEmpty) {
            return Center(child: Text("Cart is Empty"));
          }
          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (_, index) {
              final key = box.keyAt(index);
              final item = box.get(key);
              return ListTile(
                title: Text(item['name']),
                subtitle: Text("₹${item['price']}"),
                trailing: IconButton(
                  icon: Icon(Icons.remove_circle),
                  onPressed: () {
                    box.delete(key);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
