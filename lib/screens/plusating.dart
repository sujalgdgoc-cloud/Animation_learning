import 'package:flutter/material.dart';

import 'loginanim.dart';

class Circle extends StatelessWidget {
  const Circle({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Center(
            child: TweenAnimationBuilder(
              tween: Tween(begin: 0.0, end: 200.0),
              duration: Duration(milliseconds: 1000),
              builder: (context, size, widget)
               {
                 return Container(
                     height: size,
                     width: size,
                     decoration: BoxDecoration(
                         shape: BoxShape.circle,
                         color: Colors.blueAccent,
                         boxShadow: [BoxShadow(
                             blurRadius: size,
                             spreadRadius: size/2,
                           color: Colors.blue
                         )]
                     ),
                 );

              }
            ),
          ),
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
          }, child: Text("Next Page"))
        ],
      ),
    );
  }
}
