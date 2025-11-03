import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  final String title;
  final Color color;

  CustomTitle({super.key,
  required this.title,
  required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(
        title,
        style: TextStyle(
          fontSize: 24, 
          fontWeight: FontWeight.bold
        ),
      ),
      decoration: BoxDecoration(
        color: color,
      ),
    );
  }
}
