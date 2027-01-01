import 'package:flutter/material.dart';

class AnimationControllerLesson extends StatefulWidget {
  const AnimationControllerLesson({super.key});

  @override
  State<AnimationControllerLesson> createState() => _AnimationControllerLessonState();
}

class _AnimationControllerLessonState extends State<AnimationControllerLesson> with SingleTickerProviderStateMixin {

  late final AnimationController _controller;

@override
  void initState() {
    super.initState();
    _controller=AnimationController(
      vsync: this,
      duration:const Duration(seconds: 2)
      );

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
        title: Text('09.Animated Controller')
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: _controller, 
          builder: (context, child) {
            return Transform.rotate(
              angle: _controller.value * 2 ,
              child: child,
              );
              
          },
          child: FlutterLogo(size: 150,),
          ),
      ),

      bottomNavigationBar:SafeArea(
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          children: [
            _button("Forward", _controller.forward),
            _button("Reverse", _controller.reverse),
            _button('Repeat', _controller.repeat),
            _button('Stop', _controller.stop)

          ],
        )
        )
    );
  }
}

Widget _button(String text, VoidCallback onPressed ){
  return ElevatedButton(onPressed: onPressed, child: Text(text));
}