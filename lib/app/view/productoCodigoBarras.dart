import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:barcode_widget/barcode_widget.dart';
import 'dart:convert';

import 'components/subTitle.dart';
import 'components/titleText.dart';
import 'package:sayer/app/models/productosInfo.dart';

class Productocodigobarras extends StatefulWidget {
  Productocodigobarras({required this.producto, Key? key}) : super(key: key);

  Productosinfo producto;
  @override
  State<Productocodigobarras> createState() => _ProductocodigobarrasState();
}

class _ProductocodigobarrasState extends State<Productocodigobarras> {
  final _txtCodigoBarras = TextEditingController();

  Future<bool> _updateCodeProduct() async {
    Map<String, dynamic> prodCode = {
      'codigo_barras': _txtCodigoBarras.text,
      'producto_id': widget.producto.productoId,
      'empaque_id': widget.producto.empaqueId
    };
    final response = await http.post(
      Uri(host: 'manager.pbb-sayer.com', scheme: 'http', path: 'api/products/codebar/update'),
      body: jsonEncode(prodCode),
      headers: {
        'Content-Type': 'application/json', // Especificar el tipo de contenido
      },
    );

    if (response.statusCode == 200) {
      return true;
    } else {
      if (response.statusCode == 226) {
        final snackBar = SnackBar(
          content: Text('Código asociado a otro producto'),
          action: SnackBarAction(
            label: 'OK',
            onPressed: () {},
          ),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
      return false;
    }
  }

  void _handleUpdateCodeProduct() async {
    bool r = await _updateCodeProduct();

    if (r) {
      final snackBar = SnackBar(
        content: const Text('Código de barras asociado al producto'),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {
            _txtCodigoBarras.clear();
            Navigator.of(context).pop();
          },
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      //Navigator.of(context).pop();
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Atrás'),
        backgroundColor: Color(0xFF0050e5c),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
          child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Container(
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image(image: AssetImage('assets/images/MAGICOLOR.png'), height: 250, fit: BoxFit.scaleDown),
                      TitleText(widget.producto.codigo),
                      SubTitleText('${widget.producto.producto} ${widget.producto.empaque}'),
                      const SizedBox(height: 10),
                      BarcodeWidget(
                        data:
                            (widget.producto.codigoBarras.isNotEmpty) ? widget.producto.codigoBarras : '0000000000000',
                        barcode: Barcode.ean13(),
                        height: 70,
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _txtCodigoBarras,
                        autofocus: true,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xD2F5F5F5),
                          border:
                              OutlineInputBorder(borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
                          hintText: 'Código de barras',
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (_txtCodigoBarras.text.isNotEmpty) {
                            _handleUpdateCodeProduct();
                          } else {
                            final snackBar = SnackBar(
                              content: Text('Capture un codigo de barras'),
                              backgroundColor: Colors.red,
                              action: SnackBarAction(
                                label: 'OK',
                                onPressed: () {},
                              ),
                            );

                            ScaffoldMessenger.of(context).showSnackBar(snackBar);
                          }
                        },
                        child: Text('Asociar código de barras'),
                      ),
                    ],
                  ),
                ),
              ))),
    );
  }
}
