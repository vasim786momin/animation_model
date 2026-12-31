import 'package:flutter/material.dart';

class TweenAnimationLesson extends StatefulWidget {
  const new({super.key});

  @override
  State<TweenAnimationLesson> createState() => __TweenAnimationLessonStateState();
}

class __TweenAnimationLessonStateState extends State<TweenAnimationLesson> {

  double _progress=0.25;

  void _next(){
    setState(() {
      _progress= _progress >= 1 ? 0 : _progress+0.25;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('7.Tween Animation'),),
      floatingActionButton: FloatingActionButton(
        onPressed: _next,
        child: Icon(Icons.add),
        ),
        body: Center(
          child: TweenAnimationBuilder(
            tween: Tween(begin: 0,end: _progress),
             duration: const Duration(milliseconds: 800),
              builder: (context,value,child){
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                    width: 180,
                    height: 180,
                    child: CircularProgressIndicator(
                      value: value.toDouble(),
                      strokeWidth: 14,
                      backgroundColor: Colors.black12,
                    ),
                  ),
                  Text('${(value*100).round()}%',
                  style: TextStyle(fontSize: 36),)
                  ],
                );
              }
              ),
        ),
    );
  }
}