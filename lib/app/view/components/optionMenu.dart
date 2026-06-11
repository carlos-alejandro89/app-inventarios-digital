import 'package:flutter/material.dart';

class OptionMenu extends StatelessWidget {
  const OptionMenu(this.titleMenu, this.descriptionMenu, {Key? key}) : super(key: key);

  final String titleMenu, descriptionMenu;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          color: Color(0xFFE2EEFC),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 30),
            child: Row(
              children: [
                Icon(
                  Icons.checklist_rounded,
                  size: 35,
                  color: Color(0xFF0A3982),
                ),
                SizedBox(width: 30),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titleMenu,
                        style: TextStyle(color: Color(0xFF0A3982), fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(descriptionMenu,
                        style: TextStyle(color: Color(0xFF61615F), fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ))
              ],
            ),
          ),
        ),
      ],
    );
  }
}
