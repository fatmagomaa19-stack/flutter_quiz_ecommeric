import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_quiz_ecommeric/provider/cart_provider.dart';
import 'package:flutter_quiz_ecommeric/widget/cart_item.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        title: Text(
          " Your Cart",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
        leading: Icon(Icons.arrow_back),
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final data = value.cart?.carts;
          if (data == null) {
            value.getcartpro();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.separated(
              itemBuilder: (context, index) {
                return CustomerCartItem(cart: data[index]);
              },
              separatorBuilder: (context, index) => SizedBox(height: 11),
              itemCount: data.length,
            );
          }
        },
      ),
    );
  }
}
