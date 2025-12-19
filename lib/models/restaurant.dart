import 'package:collection/collection.dart';
import 'package:cuahang_food/models/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'food.dart';

class Restaurant extends ChangeNotifier {
  final List<Food> _menu = [
    // Burgers (5 món)
    Food(
      name: "Classic Cheeseburger",
      description:
          "Juicy beef patty, melted cheese, lettuce, tomato, pickles, and soft buns.",
      imagePath: "lib/images/burgers/burger1.png",
      price: 4.99,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Extra cheese", price: 0.99),
        Addon(name: "Bacon", price: 1.49),
        Addon(name: "Avocado", price: 1.99),
      ],
    ),
    Food(
      name: "BBQ Bacon Burger",
      description:
          "Smoky BBQ sauce, crispy bacon, cheddar cheese, and grilled beef patty.",
      imagePath: "lib/images/burgers/burger2.png",
      price: 5.99,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Onion rings", price: 1.49),
        Addon(name: "Extra BBQ sauce", price: 0.79),
        Addon(name: "Extra BBQ ", price: 0.9),
      ],
    ),
    Food(
      name: "Veggie Burger",
      description:
          "Grilled plant-based patty, lettuce, tomato, cucumber, and vegan mayo.",
      imagePath: "lib/images/burgers/burger3.png",
      price: 5.49,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Vegan cheese", price: 0.99),
        Addon(name: "Avocado", price: 1.49),
        Addon(name: "Vegan ", price: 0.9),
      ],
    ),
    Food(
      name: "Mushroom Swiss Burger",
      description:
          "Beef patty topped with sautéed mushrooms and melted Swiss cheese.",
      imagePath: "lib/images/burgers/burger4.png",
      price: 6.49,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Extra mushrooms", price: 0.99),
        Addon(name: "Garlic aioli", price: 0.79),
        Addon(name: "Mushrooms", price: 0.59),
      ],
    ),
    Food(
      name: "Spicy Jalapeño Burger",
      description:
          "Grilled beef patty, pepper jack cheese, jalapeños, and spicy chipotle sauce.",
      imagePath: "lib/images/burgers/burger5.png",
      price: 6.99,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Extra jalapeños", price: 0.79),
        Addon(name: "Hot sauce", price: 0.49),
        Addon(name: "Jalapeños", price: 0.79),
      ],
    ),

    // Salads (5 món)
    Food(
      name: "Caesar Salad",
      description:
          "Romaine lettuce, Parmesan, crunchy croutons, creamy Caesar dressing.",
      imagePath: "lib/images/salads/salad1.png",
      price: 3.99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Grilled Chicken", price: 1.99),
        Addon(name: "Anchovies", price: 1.49),
        Addon(name: "Extra Parmesan", price: 0.99),
      ],
    ),
    Food(
      name: "Greek Salad",
      description:
          "Fresh cucumbers, tomatoes, olives, feta cheese, and olive oil dressing.",
      imagePath: "lib/images/salads/salad2.png",
      price: 4.49,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Grilled Shrimp", price: 2.49),
        Addon(name: "Extra Feta", price: 1.29),
        Addon(name: "Grilled", price: 2.00),
      ],
    ),
    Food(
      name: "Garden Salad",
      description:
          "Mixed greens, cucumbers, carrots, cherry tomatoes, and light vinaigrette.",
      imagePath: "lib/images/salads/salad3.png",
      price: 3.49,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Boiled egg", price: 0.99),
        Addon(name: "Avocado", price: 1.49),
        Addon(name: "Boiled", price: 0.19),
      ],
    ),
    Food(
      name: "Caprese Salad",
      description:
          "Fresh mozzarella, tomatoes, basil leaves, drizzled with balsamic glaze.",
      imagePath: "lib/images/salads/salad4.png",
      price: 4.99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Extra mozzarella", price: 1.49),
        Addon(name: "Pesto drizzle", price: 0.99),
        Addon(name: "Mozzarella", price: 1.4),
      ],
    ),
    Food(
      name: "Asian Chicken Salad",
      description:
          "Grilled chicken, cabbage, carrots, sesame seeds, and ginger-soy dressing.",
      imagePath: "lib/images/salads/salad5.png",
      price: 5.49,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Extra chicken", price: 1.99),
        Addon(name: "Cashew nuts", price: 1.29),
        Addon(name: "Cashew", price: 1.2),
      ],
    ),

    // Sides (5 món)
    Food(
      name: "French Fries",
      description: "Golden crispy fries with a pinch of sea salt.",
      imagePath: "lib/images/sides/side1.png",
      price: 1.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Cheese sauce", price: 0.99),
        Addon(name: "Chili topping", price: 1.49),
        Addon(name: "Cheese", price: 0.19),
      ],
    ),
    Food(
      name: "Onion Rings",
      description: "Crispy battered onion rings served hot.",
      imagePath: "lib/images/sides/side2.png",
      price: 2.49,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "BBQ dip", price: 0.79),
        Addon(name: "Garlic mayo", price: 0.79),
        Addon(name: "Garlic", price: 0.79),
      ],
    ),
    Food(
      name: "Mozzarella Sticks",
      description: "Fried mozzarella sticks with marinara sauce.",
      imagePath: "lib/images/sides/side3.png",
      price: 2.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Extra marinara", price: 0.79),
        Addon(name: "Marinara", price: 0.9),
        Addon(name: "Extra topping", price: 1.79),
      ],
    ),
    Food(
      name: "Sweet Potato Fries",
      description: "Crispy sweet potato fries with honey mustard dip.",
      imagePath: "lib/images/sides/side4.png",
      price: 2.49,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Spicy mayo", price: 0.79),
        Addon(name: "Extra", price: 0.79),
        Addon(name: "Marinara", price: 0.79),
      ],
    ),
    Food(
      name: "Garlic Bread",
      description: "Toasted bread with garlic butter and herbs.",
      imagePath: "lib/images/sides/side5.png",
      price: 1.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Cheese topping", price: 0.99),
        Addon(name: "Topping", price: 0.9),
        Addon(name: "Cheese topping2", price: 1.99),
      ],
    ),

    // Desserts (5 món)
    Food(
      name: "Chocolate Brownie",
      description: "Rich chocolate brownie with a fudgy center.",
      imagePath: "lib/images/desserts/dessert1.png",
      price: 2.99,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Vanilla ice cream", price: 1.49),
        Addon(name: "Whipped cream", price: 0.99),
        Addon(name: "Vanilla ice", price: 1.4),
      ],
    ),
    Food(
      name: "Cheesecake",
      description:
          "Creamy New York-style cheesecake with a graham cracker crust.",
      imagePath: "lib/images/desserts/dessert2.png",
      price: 3.49,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Strawberry topping", price: 0.99),
        Addon(name: "Blueberry topping", price: 0.99),
        Addon(name: "Topping", price: 0.99),
      ],
    ),
    Food(
      name: "Ice Cream Sundae",
      description:
          "Vanilla ice cream with chocolate syrup, nuts, and a cherry.",
      imagePath: "lib/images/desserts/dessert3.png",
      price: 2.49,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Extra syrup", price: 0.79),
        Addon(name: "Sprinkles", price: 0.49),
        Addon(name: "Syrup", price: 0.79),
      ],
    ),
    Food(
      name: "Apple Pie",
      description: "Classic apple pie with cinnamon filling.",
      imagePath: "lib/images/desserts/dessert4.png",
      price: 2.99,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Extra", price: 0.79),
        Addon(name: "Sprinkles", price: 0.49),
        Addon(name: "Syrup", price: 0.79),
      ],
    ),
    Food(
      name: "Ice Cream Sundae",
      description:
          "Vanilla ice cream with chocolate syrup, nuts, and a cherry.",
      imagePath: "lib/images/desserts/dessert5.png",
      price: 2.49,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Extra syrup", price: 0.79),
        Addon(name: "Sprinkles", price: 0.49),
        Addon(name: "Sprinkles topping", price: 1.49),
      ],
    ),

    // Drinks (5 món)
    Food(
      name: "Coca-Cola",
      description: "Refreshing classic soft drink.",
      imagePath: "lib/images/drink/drink1.png",
      price: 1.49,
      category: FoodCategory.drink,
      availableAddons: [
        Addon(name: "Mint ", price: 0.49),
        Addon(name: "Lemon", price: 0.29),
      ],
    ),
    Food(
      name: "Fresh Lemonade",
      description: "Homemade lemonade with a tangy twist.",
      imagePath: "lib/images/drink/drink2.png",
      price: 1.99,
      category: FoodCategory.drink,
      availableAddons: [
        Addon(name: "Mint leaves", price: 0.49),
        Addon(name: "Extra lemon", price: 0.29),
      ],
    ),
    Food(
      name: "Iced Tea",
      description: "Chilled black tea with lemon.",
      imagePath: "lib/images/drink/drink3.png",
      price: 1.79,
      category: FoodCategory.drink,
      availableAddons: [
        Addon(name: "Peach flavor", price: 0.49),
        Addon(name: "Extra ice", price: 0.29),
      ],
    ),
    Food(
      name: "Milkshake",
      description:
          "Creamy milkshake available in chocolate, vanilla, or strawberry.",
      imagePath: "lib/images/drink/drink4.png",
      price: 2.49,
      category: FoodCategory.drink,
      availableAddons: [
        Addon(name: "Whipped cream", price: 0.79),
        Addon(name: "Extra syrup", price: 0.79),
      ],
    ),
    Food(
      name: "Espresso",
      description: "Strong and aromatic Italian coffee shot.",
      imagePath: "lib/images/drink/drink5.png",
      price: 1.99,
      category: FoodCategory.drink,
      availableAddons: [
        Addon(name: "Extra shot", price: 0.99),
        Addon(name: "Milk foam", price: 0.79),
      ],
    ),
  ];

  /*
    G E T T E R S
  */
  List<Food> get menu => _menu;
  List<CartItem> get cart => _cart;


  /*
    O P E A T I O N S
  */

  //user cart
  final List<CartItem> _cart = [];

  //add to cart
  void addToCart(Food food, List<Addon> selectecAddons){
    //see if there is a cart
    CartItem? cartItem = _cart.firstWhereOrNull((item) {
      //check if the food items
      bool isSameFood = item.food == food;

      //check if the list of selected
      bool isSameAddons =
        ListEquality().equals(item.selectedcAddons, selectecAddons);
      return isSameFood && isSameAddons;
    });
    //if item already exitis
    if (cartItem != null){
      cartItem.quantity++;
    }
    //other 
    else{
      _cart.add(
        CartItem(
          food: food, 
          selectedcAddons: selectecAddons,
        ),
      );
    }
    notifyListeners();
  }

  //remove from cart
  void removeFromCart(CartItem cartItem){
    int cartIndex = _cart.indexOf(cartItem);

    if (cartIndex !=-1){
      if (_cart[cartIndex].quantity >1){
        _cart[cartIndex].quantity--;
      }else{
        _cart.removeAt(cartIndex);
      }
    }
    notifyListeners();
  }

  //get total price of cart
  double getTotalPrice(){
    double total = 0.0;

    for(CartItem cartItem in _cart){
      double itemTotal = cartItem.food.price;

      for (Addon addon in cartItem.selectedcAddons){
        itemTotal +=addon.price;
      }
      total +=itemTotal * cartItem.quantity;
    }
    return total;
  }

  //get total number of items in cart
  int getTotalItemCount(){
    int totalItemCount = 0;

    for (CartItem cartItem in _cart){
      totalItemCount +=cartItem.quantity;
    }
    return totalItemCount;
  }

  //clear cart
  void clearCart(){
    _cart.clear();
    notifyListeners();
  }

  /*
    H E L P E R S
  */

  //generate a receipt
  String displayCartReceipt(){
    final receipt = StringBuffer();
    receipt.writeln("Here's your receipt.");
    receipt.writeln();

    //format the date to include up to seconds only
    String formattedDate = 
        DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
      
    receipt.writeln(formattedDate);
    receipt.writeln();
    receipt.writeln("----------------");

    for (final cartItem in _cart){
      receipt.writeln(
        "${cartItem.quantity}x ${cartItem.food.name} - ${_formatPrice(cartItem.food.price)}");
      if(cartItem.selectedcAddons.isNotEmpty){
        receipt
          .writeln("   Add-ons: ${_formatAddons(cartItem.selectedcAddons)}");
      }
      receipt.writeln();
    }
    receipt.writeln("-----------------");
    receipt.writeln();
    receipt.writeln("Total Items: ${getTotalItemCount()}");
    receipt.writeln("Total Price: ${_formatPrice(getTotalPrice())}");
    
    return receipt.toString();
  }

  //format double value into money
  String _formatPrice(double price){
    return "\$${price.toStringAsFixed(2)}";
  }

  //format list of addons into a string summary
  String _formatAddons(List<Addon> addons){
    return addons
    .map((addon)=>"${addon.name}(${_formatPrice(addon.price)})")
    .join(", ");
  }
}
