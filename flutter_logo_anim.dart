import 'package:flutter/material.dart';

class MoveFlutterLogo extends StatefulWidget {
  MoveFlutterLogo({super.key});
  
  @override
  State<MoveFlutterLogo> createState() => _MoveFlutterLogoState();
}

class _MoveFlutterLogoState extends State<MoveFlutterLogo> with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Tween<Offset> offsetTween;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this, duration: Duration(seconds: 2))..repeat(reverse: true);
    offsetTween = Tween<Offset>(begin: Offset(0, 0), end: Offset(1, 0));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return FractionalTranslation(
          translation: offsetTween.evaluate(controller),
          child: child,
        );
      },
      child: FlutterLogo(size: 100),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
