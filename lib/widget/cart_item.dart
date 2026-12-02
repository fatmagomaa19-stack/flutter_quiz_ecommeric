import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_quiz_ecommeric/model/cart_model.dart';
import 'package:flutter_quiz_ecommeric/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class CustomerCartItem extends StatelessWidget {
  final CartItem cart;
  CustomerCartItem({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final providerobj = context.read<CartProvider>();
    return ListTile(
      leading: ClipRRect(
        child: Image.network(
          cart.image,
          width: 70,
          height: 70,
          errorBuilder: (context, error, stackTrace) =>
              Icon(Icons.broken_image, size: 60),
        ),
      ),
      title: Text(
        cart.name,
        style: TextStyle(color: Colors.black, fontWeight: .bold, fontSize: 18),
      ),
      subtitle: Text(
        " \$ ${cart.price}",
        style: TextStyle(color: Colors.blue, fontWeight: .bold),
      ),
      trailing: SizedBox(
        width: 150,
        child: Row(
              mainAxisSize: MainAxisSize.min,

          children: [
            IconButton(
              onPressed: () {
                if (cart.quantity > 1) {
                  providerobj.updatecartpro(cartid: cart.id, quantity: cart.quantity-1);
                }
              },
              icon: Icon(Icons.remove, color: Colors.grey.shade700),
            ),
            SizedBox(width: 2),
            Text(
              "${cart.quantity}",
              style: TextStyle(color: Colors.black, fontWeight: .bold),
            ),
            SizedBox(width: 2),
            IconButton(
              onPressed: () {
                providerobj.updatecartpro(cartid: cart.id, quantity: cart.quantity+1);
              },
              icon: Icon(Icons.add, color: Colors.grey.shade700),
            ),
            SizedBox(width: 3),
            IconButton(
              onPressed: () {
                providerobj.deletecartpro(cartid: cart.id);
              },
              icon: Icon(Icons.delete, color: Colors.red.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
