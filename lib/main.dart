import 'package:animation_model/lesson/lesson_01_animated_container.dart';
import 'package:animation_model/lesson/lesson_02_curve.dart';
import 'package:animation_model/lesson/lesson_03_opacity.dart';
import 'package:animation_model/lesson/lesson_04_animated_align.dart';
import 'package:animation_model/lesson/lesson_05_scale_rotation.dart';
import 'package:animation_model/lesson/lesson_06_animated_switcher.dart';
import 'package:animation_model/lesson/lesson_07_tween_animation.dart';
import 'package:animation_model/lesson/lesson_08_page_transition.dart';
import 'package:animation_model/lesson/lesson_09_animation_controller.dart';
import 'package:animation_model/lesson/lesson_10_staggered_animation.dart';
import 'package:animation_model/lesson/lesson_11_transition_animation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  TransitionAnimationLesson()
    );
  }


}
