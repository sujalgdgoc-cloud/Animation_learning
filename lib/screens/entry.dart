import 'package:animexample/screens/homepage.dart';
import 'package:flutter/material.dart';

class Entry extends StatefulWidget {
  const Entry({super.key});

  @override
  State<Entry> createState() => _EntryState();
}
bool isClicked = false;
class _EntryState extends State<Entry> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 500),
              curve: Curves.linear,
              margin: EdgeInsets.all(11),
              color: isClicked ? Colors.redAccent : Colors.blue,
              height: MediaQuery.of(context).size.height*0.2,
              width: MediaQuery.of(context).size.width,
              onEnd: () {
                if (isClicked) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => Homepage()),
                  );
                }
              },
            ),
          Center(
            child: ElevatedButton(onPressed: () async {
              setState(() {
                isClicked = !isClicked;
              });
            }, child: Text("Continue", style: TextStyle(color: Colors.black, fontSize: 20),
            ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            ),
          ),
    SizedBox(
      height: 5,
    ),
    ElevatedButton(onPressed: (){
      isClicked = !isClicked;
    }, child: Text("Again", style: TextStyle(color: Colors.black, fontSize: 20),
    ),
    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),)
        ],
      ),
    );
  }
}
