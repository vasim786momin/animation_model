import 'package:flutter/material.dart';

class ScaleRotationLesson extends StatefulWidget {
  const ScaleRotationLesson({super.key});

  @override
  State<ScaleRotationLesson> createState() => _ScaleRotationLessonState();
}

class _ScaleRotationLessonState extends State<ScaleRotationLesson> {

  bool _active=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('5.Scale Rotation'),),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              _active=!_active;
            });
            
          },
          child: AnimatedRotation(
            turns: _active ? 1 :0,
             duration: const Duration(milliseconds: 600),
            
            
             
          child: AnimatedScale(
            scale: _active ? 1.5 :1.0,
             duration: const Duration(milliseconds: 600),
             curve: Curves.easeOutBack,
             child: Icon(Icons.star,size: 100,
             color: _active ?Colors.amber :Colors.grey,),
             )
             ,),
        ),
        
        ),
    );

  }
}