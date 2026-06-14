import 'package:flutter/material.dart';
import 'package:new_test1/models/shoe.dart';

class Cart extends ChangeNotifier {
  // list of shoe for sale
  List<Shoe> shoeShop = [
    Shoe(
      name: 'ِAir Deldon',
      price: '79.9',
      description: 'Greatness starts with a single step.',
      imagePath: "assets/images/nike-air-deldon.jpg",
    ),
    Shoe(
      name: 'Zoom Freak',
      price: '99.9',
      description: 'The forward-thinking design of his latest signture shoe',
      imagePath: "assets/images/airjordan.jpg",
    ),
    Shoe(
      name: 'ِNike Elevate',
      price: '108.9',
      description: 'Don\'t watch the clock. Make every second count.',
      imagePath: "assets/images/nike-elevate.jpg",
    ),
    Shoe(
      name: 'ِNike Air Zoom',
      price: '120.9',
      description: 'Success is built one mile, one rep, one step at a time.',
      imagePath: "assets/images/nikeairzoom.jpg",
    ),
  ];

  // list of items in user cart
  List<Shoe> userCart = [];

  // get list of items in user cart
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  // add items to cart
  void addItemToCart(Shoe shoe) {
    final index = userCart.indexWhere(
      (item) => item.name == shoe.name,
    );

    if (index != -1) {
      userCart[index].quantity++;
    } else {
      shoe.quantity = 1;
      userCart.add(shoe);
    }

    notifyListeners();
  }

  // remove from cart
  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
