import 'package:flutter/material.dart';

class HeroText extends StatelessWidget {
  final String textValue;
  const HeroText(this.textValue, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      textValue,
      style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
    );
  }
}
