import 'package:flutter/material.dart';

class TransitionAnimationLesson extends StatefulWidget {
  const TransitionAnimationLesson({super.key});

  @override
  State<TransitionAnimationLesson> createState() => _TransitionAnimationLessonState();
}

class _TransitionAnimationLessonState extends State<TransitionAnimationLesson>with SingleTickerProviderStateMixin {
   
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller=AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this)..repeat(reverse: true);
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('11.Transition Animation'),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ScaleTransition(
            scale: Tween(begin: 0.8,end: 1.2).animate(_controller),
            child: Icon(Icons.heart_broken,color: Colors.red,size: 70,),
            ),

            FadeTransition(opacity: _controller,
            child: Icon(Icons.notification_add,color: Colors.yellow,size: 70,),),

            RotationTransition(
              turns: _controller,
              child: Icon(Icons.settings,color: Colors.blueGrey,size: 70,),
              )
              
        ],
      ),
    );
  }
}