import 'package:flutter/material.dart';
import 'package:sayer/app/appConfig.dart';
import 'package:sayer/app/models/element.dart';
import 'package:sayer/app/models/mainMenu.dart';
import 'package:sayer/app/view/components/optionMenu.dart';
import 'package:sayer/app/view/splash.dart';
import 'package:sayer/app/view/inventario.dart';
import 'package:sayer/app/view/productos.dart';

class HomeOldPage extends StatefulWidget {
  const HomeOldPage({super.key});

  @override
  State<HomeOldPage> createState() => _HomePageState();
}

class _HomePageState extends State<HomeOldPage> {
  String userFullName = AppConfig().userName;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hola ${userFullName}',
            style: TextStyle(fontFamily: 'GilroyBold', fontSize: 23),
          ),
          const SizedBox(height: 35),
          TextField(
            style: const TextStyle(fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xD2F5F5F5),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
              hintText: 'Buscar',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          SizedBox(height: 25),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20), // Radio del borde
              border: Border.all(
                color: Colors.grey, // Color del borde
                width: 1, // Ancho del borde
              ),
            ),
            child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 25, horizontal: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '¡Bienvenido!',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Color(0xFF0A3982),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Hay diferentes tareas que podemos realizar hoy.',
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 17),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 50,
                    ),
                    Image(
                      image: AssetImage('assets/images/mascota.png'),
                      width: 110,
                      fit: BoxFit.scaleDown,
                    ),
                  ],
                )),
          ),
          const SizedBox(height: 25),
          const Text(
            'Menú Principal',
            style: TextStyle(
              fontFamily: 'GilroyBold',
              fontSize: 18,
              color: const Color(0xFF0A3982),
            ),
          ),
          const Text(
            'Elija la opción deseada',
            style: TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
              child: ListView.separated(
            itemBuilder: (_, index) {
              return GestureDetector(
                onTap: () {
                  Widget destination;
                  switch (index) {
                    case 0:
                      destination = InventarioPage();
                      break;
                    case 1:
                      destination = ProductosPage();
                      break;
                    default:
                      destination = SplashPage();
                  }
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => destination));
                },
                child: OptionMenu(elementMenuList[index].elementName, elementMenuList[index].elementDesc),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(
              height: 1,
            ),
            itemCount: elementMenuList.length,
          ))
        ],
      ),
    )));
  }
}

final elementMenuList = <ElementMenu>[
  ElementMenu(
      elementName: 'Inventarios',
      elementDesc: 'Módulo para revisión y verificación de las existencias de productos',
      icono: (Icons.abc)),
  ElementMenu(
      elementName: 'Productos', elementDesc: 'Registro del código de barras de los productos', icono: (Icons.abc)),
  ElementMenu(elementName: 'Facturación', elementDesc: 'Elabore y visualice facturas', icono: (Icons.abc)),
  // ElementMenu('Politicas de descuento', 'Autorice descuentos de un solo uso',Icon(Icons.abc))
];

final mainM = <Mainmenu>[Mainmenu(elementMenuList), Mainmenu(elementMenuList)];
