import 'package:ecommerce_app/components/my_button.dart';
import 'package:ecommerce_app/pages/shop_page.dart';
import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag, size: 72, color: Theme.of(context).colorScheme.inversePrimary,),
            SizedBox(height: 25),
            Text("Minimal shop", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
            Text("Premium quality products"),
            SizedBox(height: 10),
            MyButton(onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => ShopPage()));
            }, child: Icon(Icons.arrow_forward))
          ],
        ),
      ),
    );
  }
}