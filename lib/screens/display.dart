import 'package:flutter/material.dart';

class FullScreen extends StatefulWidget {
  const FullScreen({super.key});

  @override
  State<FullScreen> createState() => _FullScreenState();
}

class _FullScreenState extends State<FullScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            InkWell(
              onTap: (){},
              child: Hero(
                  tag:'background',
                  child: Image.network("https://imgs.search.brave.com/0YFXtWcPVqrNlvTUKlwcaA9cuK2sDlMzYtItj2sVazM/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9tYXJr/ZXRwbGFjZS5jYW52/YS5jb20vTUFEQnZD/OHktOEkvMS90aHVt/Ym5haWxfbGFyZ2Ut/MS9jYW52YS1mdW5u/eS1jYXQtTUFEQnZD/OHktOEkuanBn", width: MediaQuery.of(context).size.width,height: 200,)),
            )
          ],
        ),
    );

  }
}
