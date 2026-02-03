import 'package:ecommerce_app/model/product.dart';
import 'package:flutter/widgets.dart';

class Shop extends ChangeNotifier{
  final List<Product> _shop = [
    Product(
      "Glasses", 
      39.99, 
      "Stylish non-prescription glasses with clear lenses, crafted to elevate your look while offering lightweight, all-day wear",
      "lib/images/glasses.jpg"
      ),

      Product(
      "Cotton hoodie", 
      49.99, 
      "A soft, breathable cotton hoodie designed for everyday comfort, featuring a relaxed fit and cozy feel perfect for all seasons.", 
      "lib/images/hoodie.jpg"
      ),

      Product(
      "touch screen wrist watch", 
      50.00, 
      "A sleek touch-screen wrist watch that blends modern design with smart functionality, keeping you connected on the go", 
      "lib/images/watch.jpg"
      ),

      Product(
      "Suede shoe", 
      99.99, 
      "A classic laced suede shoe with a smooth finish, combining timeless style and durable comfort for both casual and smart outfits", 
      "lib/images/shoe5.jpg"
      )
  ];


  List<Product> _cart = [];

  List<Product> get shop => _shop; 

   List<Product> get cart => _cart;

   void addToCart(Product item){
    _cart.add(item);
    notifyListeners();
   }

   void removeFromCart(Product item){
    _cart.remove(item);
    notifyListeners();
   }
}