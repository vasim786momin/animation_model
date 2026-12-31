import 'package:flutter/material.dart';

class AnimatedSwitcherLesson extends StatefulWidget {
  const AnimatedSwitcherLesson({super.key});

  @override
  State<AnimatedSwitcherLesson> createState() => _AnimatedSwitcherLessonState();
}

class _AnimatedSwitcherLessonState extends State<AnimatedSwitcherLesson> {
  
  int _count=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('06.Animated Switcher'),),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() {
          _count++;
        }),
        child: Icon(Icons.add),
        
        ),
        body: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),

            transitionBuilder: (child, animation) {
              return ScaleTransition(scale: animation,child: child,);
              
            },
            child: Text('$_count',
            key: ValueKey(_count),
            style: TextStyle(fontSize: 80,fontWeight: FontWeight.bold),
            ),
            ),
        ),
    );
  }
}