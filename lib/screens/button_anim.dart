import 'package:animexample/screens/plusating.dart';
import 'package:flutter/material.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: (){
              setState(() {
                isExpanded = !isExpanded;
              });

            },
            child: Center(
              child: AnimatedContainer(
                duration: Duration(milliseconds: 500),
                width: isExpanded?200:80,
                height: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(isExpanded?21:11),
                  color: isExpanded?Colors.green:Colors.blue
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(isExpanded?Icons.check:Icons.shopping_cart, color: Colors.white,),
                    if(isExpanded)
                    Text("Added to cart", style: TextStyle(color: Colors.white),)
                  ],
                ),
              ),
            ),
          ),
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => Circle()));
          }, child: Text("Next page"))
        ],
      ),
    );
  }
}
