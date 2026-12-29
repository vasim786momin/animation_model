import 'package:flutter/material.dart';

class AnimatedAlignLesson extends StatefulWidget {
  const AnimatedAlignLesson({super.key});

  @override
  State<AnimatedAlignLesson> createState() => _AnimatedAlignLessonState();
}

class _AnimatedAlignLessonState extends State<AnimatedAlignLesson> {
  int index=0;
  static const postitions=[

    Alignment.topLeft,
    Alignment.topRight,
    Alignment.bottomRight,
    Alignment.bottomLeft
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('4.Animated Align(tap anywhere)'),),

      body:GestureDetector(
        onTap: () {
          setState(() {
            index= (index+1 )% postitions.length;
          });
        },
        child: Container(
          color: Colors.deepPurple.shade50,
          padding: const EdgeInsets.all(20),
          child: AnimatedAlign(alignment: postitions[index], duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOut,
          child: CircleAvatar(radius: 30,child: Icon(Icons.sports_soccer),),),
          
        ),
      ) ,
    );
  }
}