import 'package:hugeicons/hugeicons.dart';

class CategoryIconHelper {
  static List<List<dynamic>> getIcon(String category) {
    switch (category) {
      case 'All':
        return HugeIcons.strokeRoundedDish01;
      case 'Burger':
        return HugeIcons.strokeRoundedHamburger01;
      case 'Pizza':
        return HugeIcons.strokeRoundedPizza02;
      case 'Drinks':
        return HugeIcons.strokeRoundedDrink;
      case 'Dessert':
        return HugeIcons.strokeRoundedCheeseCake01;
      case 'Appetizer':
        return HugeIcons.strokeRoundedCheese;
      default:
        return HugeIcons.strokeRoundedHugeicons;
    }
  }
}
