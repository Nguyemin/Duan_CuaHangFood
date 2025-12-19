import 'package:cuahang_food/models/food.dart';

class CartItem {
  Food food;
  List<Addon> selectedcAddons;
  int quantity;

  CartItem({
    required this.food,
    required this.selectedcAddons,
    this.quantity =1,
  });

  double get totalPrice{
    double addonsPrice = 
      selectedcAddons.fold(0, (sum, addon)=>sum +addon.price);
    return (food.price + addonsPrice) * quantity;
  }
}