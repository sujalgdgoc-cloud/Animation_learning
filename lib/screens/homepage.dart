import 'package:animexample/screens/button_anim.dart';
import 'package:animexample/screens/display.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            InkWell(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => FullScreen()));
        },
              child: Center(
                child: Hero(
                  tag:'background',
                    child: Image.network("https://imgs.search.brave.com/0YFXtWcPVqrNlvTUKlwcaA9cuK2sDlMzYtItj2sVazM/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9tYXJr/ZXRwbGFjZS5jYW52/YS5jb20vTUFEQnZD/OHktOEkvMS90aHVt/Ym5haWxfbGFyZ2Ut/MS9jYW52YS1mdW5u/eS1jYXQtTUFEQnZD/OHktOEkuanBn", width: 150,height: 100,)),
              ),
            ),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => Cart()));
            }, child: Text("Next page"))
          ],
        ),
    );
  }
}
