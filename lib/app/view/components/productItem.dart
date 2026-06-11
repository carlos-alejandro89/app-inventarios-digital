import 'package:flutter/material.dart';
import 'package:sayer/app/view/components/subTitle.dart';
import 'package:sayer/app/view/components/titleText.dart';
import 'package:sayer/app/view/components/base64Image.dart';

class Productitem extends StatelessWidget {
  const Productitem(
      {required this.codigo,
      required this.producto,
      required this.linea,
      required this.presentacion,
      required this.productImage,
      Key? key})
      : super(key: key);
  final String productImage;
  final String codigo;
  final String producto;
  final String linea;
  final String presentacion;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
          width: double.infinity,
          child: Card(
              color: Colors.white,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                  child: Expanded(
                      child: Row(
                    children: [
                     /* Image(
                        image: AssetImage('assets/images/MAGICOLOR.png'),
                        fit: BoxFit.contain,
                        width: 70,
                      ),*/
                      Base64Image(base64String:productImage,width: 70,),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TitleText(codigo),
                          SubTitleText(producto),
                          SubTitleText(presentacion),
                          SubTitleText(linea)
                        ],
                      ))
                    ],
                  ))))),
    );
  }
}
