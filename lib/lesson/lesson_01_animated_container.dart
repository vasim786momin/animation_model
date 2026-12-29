import 'package:flutter/material.dart';

class AnimatedContainerLesson extends StatefulWidget {
  const AnimatedContainerLesson({super.key});

  @override
  State<AnimatedContainerLesson> createState() => _AnimatedContainerLessonState();
}

class _AnimatedContainerLessonState extends State<AnimatedContainerLesson> {
    
    bool _isBig=false;
    

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('1.Animated Container'),),
        body: Center(
            child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isBig = !_isBig;
                  });
                },
                child: AnimatedContainer(
                    duration: Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    width: _isBig ? 250 :150,
                    height: _isBig ? 250 : 150,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: _isBig ? Colors.red :Colors.green,
                        borderRadius:BorderRadius.circular(_isBig ? 125 : 16)
                    ),

                    child: const Text("Tap me" ,
                    style:  TextStyle(color: Colors.white,fontSize: 20),),

                    ),
            ),
        ),
    );
  }
}