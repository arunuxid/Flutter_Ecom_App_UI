import 'package:flutter/foundation.dart';

import 'shoe.dart';

class Cart extends ChangeNotifier {

  // List of shoes for sale
  List<Shoe> shoeShop = [

    Shoe(
      name: 'Zoom Freak', 
      price: '236', 
      imagePath: 'lib/images/ZoomFreak.png', 
      description: 'The forward-thinking design of his latest signature shoe.'
    ),

    Shoe(
      name: 'Air Jordans', 
      price: '220', 
      imagePath: 'lib/images/AirJordan.png', 
      description: 'You\'ve got the hops and the speed-lace up in shoes that enhance speed.'
    ),

    Shoe(
      name: 'KD Treys', 
      price: '240', 
      imagePath: 'lib/images/KDTREY.png', 
      description: 'A secure midfoot strap is suited for scoring binges and defensive'
    ),

    Shoe(
      name: 'Kyrie 6', 
      price: '190', 
      imagePath: 'lib/images/Kyrie.png', 
      description: 'Bouncy cushioning is paired with soft yet supportive foam for'
    ),
  ];

  // List of items in user cart
  List<Shoe> userCart = [];

  // get list of shoes for sale
  List<Shoe> getShoeList(){
    return shoeShop;
  }

  // get cart
  List<Shoe> getUserCart(){
    return userCart;
  }

  //add items to cart
  void addItemsToCart(Shoe shoe){
    userCart.add(shoe);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(Shoe shoe){
    userCart.remove(shoe);
    notifyListeners();
  }

}