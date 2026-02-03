import 'package:ecommerce_app/model/product.dart';
import 'package:ecommerce_app/model/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyProductTile extends StatelessWidget {

  final Product product;
  const MyProductTile({super.key, required this.product});
  
  void addToCart(BuildContext context){
    showDialog(context: context, builder: (context) => AlertDialog(
      content: Text("add this item to your cart?"),
      actions: [
        MaterialButton(
          onPressed:() => Navigator.pop(context), 
          child: Text("Cancel"),
        ),
        MaterialButton(onPressed: () {
          Navigator.pop(context);
          context.read<Shop>().addToCart(product);
          },
          child: Text("Yes"),
        )
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: 300,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(10)
      ),
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(12)
              ),
              width: double.infinity,
              child: Image.asset(product.imagePath)
              ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(product.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
              SizedBox(height: 5),
              Text(product.description, style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),),
            ]
          ),
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(product.price.toStringAsFixed(2)),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(context).colorScheme.secondary
                ),
                child: IconButton(onPressed: () => addToCart(context) , icon: Icon(Icons.add))
              )
            ],
          )
        ],
      ),
    );
  }
}