import 'package:ecommerce_app/components/my_button.dart';
import 'package:ecommerce_app/components/my_cart_tile.dart';
import 'package:ecommerce_app/model/product.dart';
import 'package:ecommerce_app/model/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

void  paymentFunction(BuildContext context){
  showDialog(context: context, builder: (context) => AlertDialog(
    content: Text("Payment in progress"),
  ));
}

class _CartPageState extends State<CartPage> {

  @override
  Widget build(BuildContext context) {
  final cart = context.watch<Shop>().cart;
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Cart"))
      ),

      body: 
      Column(
        children: [
          Expanded(
            
            child:  cart.isEmpty? Center(child: Text("Cart is empty")) : ListView.builder(
            itemCount: cart.length,
            itemBuilder: (context, index){
              final item = cart[index];
              return 
              // Container(
              //   child: Row(
              //     children: [
              //       Text(item.name)
              //     ],
              //   ),
              // ); 
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: MyCartTile(product: item, onTap: () => context.read<Shop>().removeFromCart(item),),
              );
            }
            )
            ),
            MyButton(onTap: () => paymentFunction(context), child: Text("Pay now")),
        ],
      ),
    );
  }
}