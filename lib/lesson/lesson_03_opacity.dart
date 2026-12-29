import 'package:flutter/material.dart';

class AnimatedOpacityLesson extends StatefulWidget {
  const AnimatedOpacityLesson({super.key});

  @override
  State<AnimatedOpacityLesson> createState() => __AnimatedOpacityLessonStateState();
}

class __AnimatedOpacityLessonStateState extends State<AnimatedOpacityLesson> {

  bool _visible=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animated Opacity'),),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedOpacity(
              opacity: _visible? 1.0 : 0.0,
               duration: const Duration(milliseconds: 500),
               child: FlutterLogo(
                size: 150,
               ),),
               SizedBox(height: 20,),

               ElevatedButton(
                onPressed: () {
                  setState(() {
                    _visible= !_visible;
                  });
                },
                 child: Text(_visible ? 'Hide':'show'))
          ],
        ),
      ),
    );
  }
}