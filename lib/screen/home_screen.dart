import 'package:flutter/material.dart';
import 'package:flutter_quiz_ecommeric/provider/product_provider.dart';
import 'package:flutter_quiz_ecommeric/screen/cart_screen.dart';
import 'package:flutter_quiz_ecommeric/widget/product_item.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        title: Text(
          "Home Page",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Icon(Icons.shopping_cart, color: Colors.white, size: 60),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          final data = value.product?.productitem;
          if (data == null) {
            value.getproductpro();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                return CustomProductItem(item: data[index]);
              },
              itemCount: data.length,
            );
          }
        },
      ),
    );
  }
}
