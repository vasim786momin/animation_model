import 'package:flutter/material.dart';

class StaggeredAnimation extends StatefulWidget {
  const StaggeredAnimation({super.key});

  @override
  State<StaggeredAnimation> createState() => _StaggeredAnimationState();
}

class _StaggeredAnimationState extends State<StaggeredAnimation> with SingleTickerProviderStateMixin {

  static const item=[
    'Dashboard',
    'Home',
    'My order',
    'Profile',
    'Settings'
  ];

  late final AnimationController _controller;

  @override
  void initState() {
     super.initState();
     _controller=AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500)
      )..forward();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('10.Staggered Animation'),),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _controller.forward(from: 0),
        child: Icon(Icons.replay),
        ),
      body: ListView.builder(
        itemCount: item.length,
        itemBuilder: (context, index) {
          final start =index * 0.1;
          final animation=_controller.drive(
            CurveTween(curve: Interval(start, start+0.5))
            );
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: animation.drive(
                  Tween(begin: const Offset(0, 0.5),end: Offset.zero)
                ),
                child: Card(
                  child: ListTile(
                    title: Text(item[index]),
                  ),
                ),
                )
              );
        },
        )
    );
  }
}