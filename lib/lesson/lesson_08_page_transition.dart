import 'package:flutter/material.dart';

class PageTransitionLesson extends StatefulWidget {
  const PageTransitionLesson({super.key});

  @override
  State<PageTransitionLesson> createState() => _PageTransitionLessonState();
}

class _PageTransitionLessonState extends State<PageTransitionLesson> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('10.Page Transition Animation'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, slideRoute(const _NextPage()));
          },
           child: const Text('open next page')
           ),
      ),
    );
  }
}


Route<void>slideRoute(Widget page){
  return PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 500),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final offset=animation.drive(
         Tween(
          begin: const Offset(0, 1),
          end: Offset.zero
         ).chain(CurveTween(curve: Curves.easeOut))
        );
        return SlideTransition(position: offset,child: child,);
    },

    );
}


class _NextPage extends StatelessWidget {
  const _NextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      appBar: AppBar(
        title: const Text('Next page'),
      ),
      body: Center(
        child: Text('Hello',
        style: TextStyle(fontSize: 40,color: Colors.white),),
      ),
    );
  }
}