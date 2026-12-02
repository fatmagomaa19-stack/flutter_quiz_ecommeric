import 'package:flutter/foundation.dart';
import 'package:flutter_quiz_ecommeric/model/cart_model.dart';
import 'package:flutter_quiz_ecommeric/service/cart_service.dart';

class CartProvider extends ChangeNotifier {
  CartsModel? cart;
  Future<void> getcartpro() async {
    cart = await CartService.getcart();
    notifyListeners();
  }

  Future<void> addcartpro({
    required int ProductId,
    required int quantity,
  }) async {
    await CartService.addtocart(ProductId: ProductId, quantity: quantity);
    await getcartpro();
  }

  Future<void> updatecartpro({
    required int cartid,
    required int quantity,
  }) async {
    await CartService.Updatetocart(cartid: cartid, quantity: quantity);
    await getcartpro();
  }

  Future<void> deletecartpro({required int cartid}) async {
    await CartService.deletetocart(cartid: cartid);
    await getcartpro();
  }
}
