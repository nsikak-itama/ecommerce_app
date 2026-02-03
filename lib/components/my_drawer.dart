import 'package:ecommerce_app/components/my_list_tile.dart';
import 'package:ecommerce_app/pages/cart_page.dart';
import 'package:ecommerce_app/pages/intro_page.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              DrawerHeader(child: Icon(Icons.shopping_bag,
              size: 72,
              color: Colors.black,
              )
              ), 
              MyListTile(text: "Shop", icon: Icons.home, onTap: () {},),
              MyListTile(text: "cart", icon: Icons.shopping_cart, onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => CartPage()));
                } ),
          MyListTile(text: "settings", icon: Icons.settings, onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => IntroPage()));})
            ],   
          ),

              MyListTile(text: "Exit", icon: Icons.logout, onTap: (){})
        ],
      ),
    );
  }
}