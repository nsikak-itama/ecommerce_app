import 'package:ecommerce_app/model/product.dart';
import 'package:ecommerce_app/model/shop.dart';
import 'package:flutter/material.dart';

class MyCartTile extends StatelessWidget {

  final Product product;
  final void Function()? onTap;
  const MyCartTile({super.key,required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.background,
        borderRadius: BorderRadius.circular(10)
      ),
      child: ListTile(
        leading: ClipRRect(child: Image.asset(product.imagePath),),
        title: Text(product.name,style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name),
            Text(product.price.toStringAsPrecision(2),),
          ],
        ),
        trailing: IconButton(onPressed: onTap, icon: Icon(Icons.remove)),
      ),
      // child: 
      // Padding(
      //   padding: const EdgeInsets.all(8.0),
      //   child: Row(
      //     children: [
      //       Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           Text(product.name),
      //           Text(product.description),
      //           Text(product.price.toStringAsFixed(2))
      //         ],
      //       ),

      //       IconButton(onPressed: onTap, icon: Icon(Icons.remove))
      //     ],
      //   ),
      // ),
    );
  }
}