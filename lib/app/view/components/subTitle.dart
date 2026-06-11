import 'package:flutter/material.dart';

class SubTitleText extends StatelessWidget {
  const SubTitleText(this.titleText, {Key? key}) : super(key: key);
  //  const OptionMenu(this.titleMenu,this.descriptionMenu,{Key? key}):super(key:key);

  final String titleText;
  @override
  Widget build(BuildContext context) {
    return Text(
      titleText,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: Color(0xFF0A3982),
      ),
    );
  }
}
