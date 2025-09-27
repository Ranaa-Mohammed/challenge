import 'package:flutter/material.dart';

class Challenge3 extends StatefulWidget {
  const Challenge3({super.key});

  @override
  State<Challenge3> createState() => _Challenge3State() ;
}



class _Challenge3State extends State<Challenge3>  with SingleTickerProviderStateMixin{

  late AnimationController _controller;

  late Animation<double> _scale1, _opacity1;
  late Animation<double> _scale2, _opacity2;
  late Animation<double> _scale3, _opacity3;


  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _scale1 = Tween(begin: 0.5, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.0, 0.3, curve: Curves.easeInOut),
      ),
    );
    _opacity1 = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.0, 0.3, curve: Curves.easeIn),
      ),
    );

    _scale2 = Tween(begin: 0.5, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.3, 0.6, curve: Curves.easeInOut),
      ),
    );
    _opacity2 = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.3, 0.6, curve: Curves.easeIn),
      ),
    );

    _scale3 = Tween(begin: 0.5, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.6, 0.9, curve: Curves.easeInOut),
      ),
    );
    _opacity3 = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.6, 0.9, curve: Curves.easeIn),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  Widget buildDot(Animation<double> scale, Animation<double> opacity) {
    return ScaleTransition(
      scale: scale,
      child: FadeTransition(
        opacity: opacity,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 1),
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: Colors.purple,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
              'sequential loading Dots'
          ),
        ),
      ),
   body: Center(
     child: Row(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
         buildDot(_scale1, _opacity1),
        buildDot(_scale2, _opacity2),
        buildDot(_scale3, _opacity3),
      ],
     ),
   ),
    );
  }
}
