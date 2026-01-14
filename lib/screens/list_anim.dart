import 'package:flutter/material.dart';
class ListAnim extends StatefulWidget {
  const ListAnim({super.key});

  @override
  State<ListAnim> createState() => _ListAnimState();
}

class _ListAnimState extends State<ListAnim>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<Offset> slideAnim;
  late List<Animation<Offset>> animations;
  bool isClicked = false;
  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    animations = List.generate(5,(index) => Tween(begin:Offset(-1, 0),end: Offset.zero).animate(CurvedAnimation(parent: controller, curve: Interval(index*0.2, 1))));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            isClicked = !isClicked;
          });
          isClicked?controller.forward():controller.reverse();
        },
        child: const Icon(Icons.remove_circle_outline_rounded),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(

              itemCount: 5,
              itemBuilder: (context, index) {
                return SlideTransition(
                  position: animations[index],
                  child: ListTile(
                    title: Text('Hello sujal, $index'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
