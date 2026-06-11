import 'package:flutter/material.dart';
import 'package:sayer/app/models/element.dart';
import 'package:sayer/app/view/components/menuItemWidget.dart';
import 'package:sayer/app/view/inventario.dart';
import 'package:sayer/app/view/productos.dart';
import 'package:sayer/app/view/splash.dart';

class MenuItem extends StatelessWidget {
  MenuItem({required this.menuitems});
  var menuitems = <ElementMenu>[];
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(menuitems.length, (i) {
        return Column(children: [
          GestureDetector(
            onTap: () {
              Widget destination;
              switch (i) {
                case 0:
                  destination = const InventarioPage();
                  break;
                case 1:
                  destination = ProductosPage();
                  break;
                default:
                  destination = SplashPage();
              }
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => destination));
            },
            child: MenuItemWidget(
              elemento: menuitems[i],
            ),
          ),
        ]);
      }),
    );
  }
}
