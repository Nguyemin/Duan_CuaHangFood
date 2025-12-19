//food item
class Food {
  final String name;            //cheese burger
  final String description;     //a burger full of chesse
  final String imagePath;       //lib/images/chesse_burge.png
  final double price;           //4.99
  final FoodCategory category;  //burger
  List<Addon> availableAddons;  //[extre chesse, sauce, extra patty]

  Food({
    required this.name,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.category,
    required this.availableAddons,
  });
}

//food categories
enum FoodCategory{
  burgers,
  salads,
  sides,
  desserts,
  drink,
}
//food addons
class Addon{
  String name;
  double price;

  Addon({
    required this.name,
    required this.price,
  });
}