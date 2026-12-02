class CartsModel {
  final List<CartItem> carts;

  CartsModel({required this.carts});
  factory CartsModel.fromJson(Map json) {
    final templist = json["data"].map<CartItem>((cart) {
      return CartItem(
        id: cart["id"],
        ProductId: cart["productId"],
        name: cart["productName"],
        price: cart["price"],
        quantity: cart["quantity"],
        image: cart["image"],
      );
    }).toList();
    return CartsModel(carts: templist);
  }
}

class CartItem {
  final int id;
  final int ProductId;
  final String name;
  final num price;
  final num quantity;
  final String image;

  CartItem({
    required this.id,
    required this.ProductId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
  });
}

// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by gestures library ══════════════════════════════════
// Null check operator used on a null value
// ════════════════════════════════════════════════════════════════════════════════

// ════════ Exception caught by scheduler library ═════════════════════════════════
// 'package:flutter/src/rendering/object.dart': Failed assertion: line 5724 pos 14: '!semantics.parentDataDirty': is not true.
// ════════════════════════════════════════════════════════════════════════════════
