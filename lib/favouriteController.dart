import 'package:get/get.dart';

class FavouriteController extends GetxController {
  RxList<String> fruits = [
    'Apple',
    'Banana',
    'Orange',
    'Mango',
    'Grapes',
    'Pineapple',
    'Strawberry',
    'Watermelon',
    'Papaya',
    'Peach'
  ].obs;
  RxList emptyList = [].obs;
  void toggleFavourite(String fruit) {
    if (emptyList.contains(fruit)) {
      emptyList.remove(fruit);
    } else {
      emptyList.add(fruit);
    }
  }
}
