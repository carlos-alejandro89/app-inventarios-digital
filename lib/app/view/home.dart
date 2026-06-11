import 'package:flutter/material.dart';
import 'package:sayer/app/appConfig.dart';
import 'package:sayer/app/models/element.dart';
import 'package:sayer/app/models/mainMenu.dart';
import 'package:sayer/app/view/components/base64Image.dart';
import 'package:sayer/app/view/components/menuItem.dart';
import 'package:sayer/app/view/components/titleText.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

final elementMenuList = <ElementMenu>[
  ElementMenu(
      elementName: 'Inventarios',
      elementDesc: 'Módulo para revisión y verificación de las existencias de productos',
      icono: (Icons.verified_user)),
  ElementMenu(
      elementName: 'Productos',
      elementDesc: 'Registro del código de barras de los productos',
      icono: (Icons.archive_rounded)),
  ElementMenu(elementName: 'Facturación', elementDesc: 'Elabore y visualice facturas', icono: (Icons.qr_code)),
  //ElementMenu('Politicas de descuento','Autorice descuentos de un solo uso')
];

final mainM = <Mainmenu>[Mainmenu(elementMenuList)];

class _HomePageState extends State<HomePage> {
  String userFullName = AppConfig().userName;

  final List<String> imagenes = [
    '',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Image(image: AssetImage('assets/images/logo_sayer_menu.png'), width: 85, fit: BoxFit.contain),
          backgroundColor: Color(0xFF0050e5c),
          foregroundColor: Colors.white,
        ),
        body: SafeArea(
            child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Color(0xFF0050e5c),
                    borderRadius:
                        const BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30))),
                child: Padding(
                    padding: EdgeInsets.only(left: 20, right: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hola, ${userFullName}',
                          style: TextStyle(
                              fontFamily: 'GilroyBold', color: Colors.white, fontSize: 17, fontWeight: FontWeight.w400),
                          textAlign: TextAlign.start,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        TextField(
                          decoration: InputDecoration(
                              hintText: 'Buscar',
                              prefixIcon: Icon(Icons.search),
                              fillColor: Colors.white,
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                              )),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Column(
                            children: List.generate(mainM.length, (index) {
                          List<ElementMenu> l = mainM[index].elements.toList();
                          return MenuItem(menuitems: l);
                        })),
                        SizedBox(
                          height: 30,
                        ),
                      ],
                    )),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TitleText('Promociones'),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                  height: 135, // Define una altura específica
                  child: Padding(
                    padding: EdgeInsets.only(left: 20, right: 20),
                    child: PageView.builder(
                      itemCount: imagenes.length,
                      itemBuilder: (context, index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(25),
                          child: Base64Image(base64String:imagenes[index],width: 100,),
                        );
                      },
                    ),
                  )),
            ],
          ),
        )));
  }
}
