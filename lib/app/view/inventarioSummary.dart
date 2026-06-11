import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:sayer/app/models/apiResponse.dart';

import 'dart:convert';

import 'package:sayer/app/models/inventarios.dart';
import 'package:sayer/app/models/inventarioProducto.dart';
import 'package:sayer/app/view/components/titleText.dart';
import 'package:sayer/app/view/conteoList.dart';

class InventariosummaryPage extends StatefulWidget {
  InventariosummaryPage(this.centro, {super.key});

  Inventarios centro;
  @override
  State<InventariosummaryPage> createState() => _InventarioSummaryPageState();
}

class _InventarioSummaryPageState extends State<InventariosummaryPage> {
  Inventarioproducto? prod;

  final _txtCodigoBarras = TextEditingController();
  final _txtConteo = TextEditingController();

  final FocusNode _focusNode = FocusNode();

  String formatCurrency(double val) {
    var formatoMoneda = NumberFormat.currency(
      locale: 'es_US', // Cambia a la localización que prefieras
      symbol: '\$ ', // Símbolo de la moneda
    );

    return formatoMoneda.format(val);
  }

  Future<bool> _finishInventory() async {
    String endpoint = 'api/inventarios/finish';
    Map<String, dynamic> data = {'inventarioId': widget.centro.inventarioId};

    var body = jsonEncode(data);
    final response = await http.post(Uri(scheme: 'http', host: 'manager.pbb-sayer.com', path: endpoint),
        body: body, headers: {'Content-Type': 'application/json'});

    return (response.statusCode == 200) ? true : false;
  }

  void _handlefinishInventory() async {
    bool isSuccess = await _finishInventory();
    if (isSuccess) {
      final snackBar = SnackBar(
        content: Text("Inventario Finalizado"),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          onPressed: () {
            Navigator.pop(context);
          },
          label: 'OK',
          textColor: Colors.white,
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Future<bool> _updateArticle() async {
    String endpoint = 'api/inventarios/productos/update';
    Map<String, dynamic> data = {
      'inventario': widget.centro.inventarioId,
      'codigo': prod?.codigo,
      'conteo': _txtConteo.text
    };
    var body = jsonEncode(data);
    final response = await http.post(
        Uri(
          scheme: 'http',
          host: 'manager.pbb-sayer.com',
          path: endpoint,
        ),
        body: body,
        headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      Map<String, dynamic> json = jsonDecode(response.body);
      ApiResponse apiResponse = ApiResponse.fromJson(json);
      setState(() {
        widget.centro = Inventarios.fromJson(apiResponse.data);
      });

      final snackBar = SnackBar(
        content: Text('${prod?.codigo} Conteo registrado'),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          onPressed: () {},
          label: 'OK',
          textColor: Colors.white,
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }

    return true;
  }

  void _handleUpdateArticle() async {
    bool isSuccess = await _updateArticle();
    if (isSuccess) {
      _txtCodigoBarras.clear();
      _txtConteo.clear();
      _setFocus();
      Navigator.pop(context);
    }
  }

  void _handleCountList(bool isCount) {
    isCount = (isCount != null) ? isCount : false;
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => ConteoListPage(inventory: widget.centro,isCount: isCount)));
  }

  Future<bool> _getArticle(String barras) async {
    String endpoint = 'api/inventarios/productos/consultar/${widget.centro.inventarioId.toString()}/${barras}';

    final response = await http.get(Uri(scheme: 'http', host: 'manager.pbb-sayer.com', path: endpoint));

    if (response.statusCode == 200) {
      Map<String, dynamic> json = jsonDecode(response.body);
      ApiResponse apiResponse = ApiResponse.fromJson(json);

      setState(() {
        prod = Inventarioproducto.fromJson(apiResponse.data);
        _txtConteo.text = prod?.fisico.toString() ?? '0';
      });

      return true;
    }
    return false;
  }

  void _showBottomSheet(String value) async {
    bool isSuccess = await _getArticle(value);
    if (isSuccess) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (BuildContext context) {
          return SingleChildScrollView(
              child: Container(
                  padding: EdgeInsets.all(16.0),
                  child: Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        TitleText(prod?.codigo ?? ''),
                        Text(prod?.producto ?? ''),
                        const SizedBox(height: 15),
                        Image(
                          image: AssetImage('assets/images/MAGICOLOR.png'),
                          fit: BoxFit.contain,
                          height: 180,
                        ),
                        const SizedBox(height: 10),
                        const Text('Existencia Actual'),
                        TitleText('${prod?.sistema.toString()} pza'),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _txtConteo,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Color(0xD2F5F5F5),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
                            hintText: 'Existencia Fisica',
                          ),
                          onTap: () => _txtConteo.clear(),
                        ),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            _handleUpdateArticle();
                          },
                          child: Text('Guardar'),
                        ),
                      ],
                    ),
                  )));
        },
      );
    } else {
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Producto no encontrado'),
              content: Text('No existe ningún producto asociado al código de barras ${_txtCodigoBarras.text}'),
              actions: [
                TextButton(
                  onPressed: () {
                    _txtCodigoBarras.clear();
                    _setFocus();
                    Navigator.of(context).pop(); // Cierra el diálogo
                  },
                  child: Text('Cerrar'),
                ),
              ],
            );
          });
    }
  }

  @override
  void dispose() {
    // Recuerda limpiar el FocusNode cuando el widget se desmonte.
    _focusNode.dispose();
    super.dispose();
  }

  void _setFocus() {
    // Solicita el foco para el TextField
    FocusScope.of(context).requestFocus(_focusNode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          centerTitle: true,
          title: Text(''),
          backgroundColor: Color(0xFF0050e5c),
          foregroundColor: Colors.white,
        ),
        body: SafeArea(
            child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(color: Color(0xFF0050e5c)),
                      child: Expanded(
                          child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextField(
                              focusNode: _focusNode,
                              autofocus: false,
                              controller: _txtCodigoBarras,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
                                hintText: 'Código de barras',
                                prefixIcon: Icon(Icons.qr_code),
                              ),
                              onSubmitted: (value) => _showBottomSheet(value),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            const Text(
                              'Total Inventario',
                              style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600),
                            ),
                            Text(
                              formatCurrency(widget.centro.totalInventario),
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 35),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            const Text(
                              'Total Contabilizado',
                              style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600),
                            ),
                            Text(
                              formatCurrency(widget.centro.totalConteo),
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 35),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(children: [
                                  GestureDetector(
                                    onTap: () => _handleCountList(true),
                                    child: Column(
                                      children: [
                                        Card(
                                          child: Padding(
                                            child: Icon(Icons.archive_outlined),
                                            padding: EdgeInsets.symmetric(horizontal: 17, vertical: 17),
                                          ),
                                        ),
                                        Text(
                                          'Cotejado',
                                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                                        )
                                      ],
                                    ),
                                  ),
                                ]),
                                Column(children: [
                                  GestureDetector(
                                    onTap: () => _handleCountList(false),
                                    child: Column(
                                      children: [
                                        Card(
                                          child: Padding(
                                            child: Icon(Icons.browse_gallery),
                                            padding: EdgeInsets.symmetric(horizontal: 17, vertical: 17),
                                          ),
                                        ),
                                        Text('Por Cotejar',
                                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))
                                      ],
                                    ),
                                  ),
                                ]),
                                Column(children: [
                                  GestureDetector(
                                    onTap: () {
                                      _handlefinishInventory();
                                    },
                                    child: Column(
                                      children: [
                                        Card(
                                          child: Padding(
                                            child: Icon(Icons.done),
                                            padding: EdgeInsets.symmetric(horizontal: 17, vertical: 17),
                                          ),
                                        ),
                                        Text('Finalizar',
                                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))
                                      ],
                                    ),
                                  )
                                ]),
                              ],
                            ),
                            Container(
                              height: 2, // Altura de la línea
                              color: Color(0xFF1a266f), // Color de la línea
                              margin: EdgeInsets.symmetric(vertical: 10), // Espacio superior e inferior opcional
                            ),
                            Text(
                              ' ${widget.centro.nombreCentro}',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            )
                          ],
                        ),
                      )),
                    ),
                    Container(
                      child: Text(''),
                    )
                  ],
                ))));
  }
}
