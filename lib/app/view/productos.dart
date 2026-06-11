import 'package:flutter/material.dart';
import 'package:sayer/app/models/apiResponse.dart';
import 'package:sayer/app/models/productosInfo.dart';
import 'package:sayer/app/view/components/productItem.dart';
import 'package:sayer/app/view/productoCodigoBarras.dart';

import 'package:http/http.dart' as http;

import 'dart:convert';

class ProductosPage extends StatefulWidget {
  @override
  State<ProductosPage> createState() => _ProductosPageState();
}

class _ProductosPageState extends State<ProductosPage> {
  final _txtCodigo = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<Productosinfo> prod = [];

  void _setFocus() {
    // Solicita el foco para el TextField
    FocusScope.of(context).requestFocus(_focusNode);
  }

  Future<bool> findProduct(String codigo) async {
    setState(() {
      prod = [];
    });
    final response =
        await http.get(Uri(
          host: 'manager.pbb-sayer.com', 
          scheme: 'http', 
          path: 'api/products/find/code/$codigo'));

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonMap = jsonDecode(response.body);
      ApiResponse apiResponse = ApiResponse.fromJson(jsonMap);
      List<dynamic> jsonData = apiResponse.data;
      setState(() {
        prod = jsonData.map((item) => Productosinfo.fromJson(item)).toList();
        _txtCodigo.clear();
      });

      return true;
    } else {
      return false;
    }
  }

  void _handleFindProduct(codigo) async {
    await findProduct(codigo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos'),
        centerTitle: true,
        backgroundColor: Color(0xFF0050e5c),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
          child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(color: Color(0xFF0050e5c)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 25),
                  TextField(
                    controller: _txtCodigo,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
                      hintText: 'Buscar',
                      prefixIcon: const Icon(Icons.search),
                    ),
                    onSubmitted: (value) => _handleFindProduct(_txtCodigo.text),
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
          const SizedBox(height: 25),
          Expanded(
              child: Padding(
                  padding:const EdgeInsets.symmetric(horizontal: 15),
                  child: ListView.separated(
                      itemBuilder: (_, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                              return Productocodigobarras(producto: prod[index]);
                            }));
                          },
                          child: Productitem(
                              codigo: prod[index].codigo,
                              producto: prod[index].producto,
                              linea: prod[index].linea,
                              presentacion: prod[index].empaque,
                              productImage: prod[index].imageProduct),
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(
                            height: 1,
                          ),
                      itemCount: prod.length)
                      )
                      )
        ],
      )),
    );
  }
}
