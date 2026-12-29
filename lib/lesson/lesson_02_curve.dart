import 'package:flutter/material.dart';

class CurveLesson extends StatefulWidget {
  const new({super.key});

  @override
  State<CurveLesson> createState() => _CurveLessonState();
}

class _CurveLessonState extends State<CurveLesson> {

bool _moved=false;

static const _curves={

  'linear':Curves.linear,
  'easeIn':Curves.easeIn,
  'easeOut':Curves.easeOut,
  'easeInOut':Curves.easeInOut,
  'bounceOut':Curves.bounceOut,
  'elasticOut':Curves.elasticOut
};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('2.Curves'),),

      floatingActionButton: FloatingActionButton(
        onPressed:  () {
          setState(() {
             _moved = ! _moved;
          });
         
        },
        child: const Icon(Icons.play_arrow),

        ),

        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            for(final entry in _curves.entries)...[
              Text(entry.key ,style: const TextStyle(fontSize: 16),),
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                alignment: _moved ? Alignment.centerRight : Alignment.centerLeft,
              curve:entry.value,
              height: 50,
              child: CircleAvatar(radius: 16,),

              )
            ]
          ],
        ),

    );
  }
}