import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'package:flutter_quiz_ecommeric/model/product_model.dart';
import 'package:flutter_quiz_ecommeric/provider/cart_provider.dart';

import 'package:provider/provider.dart';

class CustomProductItem extends StatelessWidget {
  final Products item;

  CustomProductItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final Providerobj = context.read<CartProvider>();
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: .circular(20)),
      child: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .center,
        children: [
          ClipRRect(
            child: Image.network(
              item.imageUrl,
              width: 100,
              height: 100,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image, size: 70),
            ),
          ),
          SizedBox(height: 6),
          Text(
            item.name,
            style: TextStyle(
              color: Colors.black,
              fontWeight: .bold,
              fontSize: 22,
            ),
            textAlign: .center,
          ),
          SizedBox(height: 6),
          Text(
            item.des,
            maxLines: 2,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          SizedBox(height: 22),
          Row(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              Text(
                "\$ ${item.price}",
                style: TextStyle(color: Colors.blue, fontWeight: .bold),
              ),
              SizedBox(width: 5),
              ElevatedButton(
                onPressed: () {
                  Providerobj.addcartpro(ProductId: item.id, quantity: 1);
                },
                child: Row(
                  mainAxisSize: .min,
                  crossAxisAlignment: .center,
                  mainAxisAlignment: .center,
                  children: [
                    Icon(Icons.add_shopping_cart, color: Colors.white),
                    Text(
                      "Add",
                      style: TextStyle(color: Colors.white, fontWeight: .bold),
                    ),
                  ],
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  shape: RoundedRectangleBorder(borderRadius: .circular(10)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
