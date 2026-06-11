import 'package:flutter/material.dart';
import 'package:sayer/app/models/element.dart';

class MenuItemWidget extends StatelessWidget {
  MenuItemWidget({required this.elemento});

  ElementMenu elemento;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          color: Color(0xFF0183BF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          child: Padding(
            child:  Icon(color: Colors.white, size: 35, (elemento.icono)),
            padding:const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
          ),
        ),
        Text(
          elemento.elementName,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        const SizedBox(
          height: 20,
        )
      ],
    );
  }
}

// menuitems[i].elementName,
