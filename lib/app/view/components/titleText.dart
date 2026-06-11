import 'package:flutter/material.dart';

class TitleText extends StatelessWidget {
  const TitleText(this.titleText, {Key? key}) : super(key: key);
  //  const OptionMenu(this.titleMenu,this.descriptionMenu,{Key? key}):super(key:key);

  final String titleText;
  @override
  Widget build(BuildContext context) {
    return Text(
      titleText,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: 'GilroyBold',
        fontSize: 20,
        color: Color(0xFF0A3982),
      ),
    );
  }
}
