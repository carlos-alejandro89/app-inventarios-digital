import 'package:flutter/material.dart';
import 'package:sayer/app/models/apiResponse.dart';
import 'package:sayer/app/models/inventarioProducto.dart';

import 'package:http/http.dart' as http;
import 'package:sayer/app/models/inventarios.dart';
import 'dart:convert';

import 'package:sayer/app/view/components/productItem.dart';

class ConteoListPage extends StatefulWidget {
  ConteoListPage({required this.inventory,required this.isCount, super.key});
  bool isCount;
  Inventarios inventory;
  @override
  State<ConteoListPage> createState() => _ConteoListPageState();
}

class _ConteoListPageState extends State<ConteoListPage> {
  late String titlePage;
  List<Inventarioproducto> products = [];
  List<Inventarioproducto> filteredProductos = [];
  final _txtCodigo = TextEditingController();
  @override

  void filterItems(String query) {
    List<Inventarioproducto> tempList = [];
    if (query.isNotEmpty) {
      tempList = products
          .where((item) => item.codigo.contains(query.toUpperCase()))
          .toList();
    } else {
      tempList = products;
    }

    setState(() {
      filteredProductos = tempList;
    });
  }

  Future<bool> showProducts() async{
    String _isCount = (widget.isCount) ? "1" : "0";
    Inventarios _invetory = (widget.inventory);
    final response = await http.get(
      Uri(
        scheme: 'http',
        host: 'manager.pbb-sayer.com',
        path: 'api/inventarios/productos/recovery/${_invetory.inventarioId}/${_isCount}'));
      if(response.statusCode == 200){
        Map<String, dynamic> jsonMap = jsonDecode(response.body);
        ApiResponse apiResponse = ApiResponse.fromJson(jsonMap);
        List<dynamic> jsonData = apiResponse.data;
       
        setState(() {
           products = jsonData.map((item) => Inventarioproducto.fromJson(item)).toList();
           filteredProductos = products;
        });
      }
    
    return true;
  }

  void initState() {
    super.initState();
    titlePage = (widget.isCount) ? 'Cotejado' : 'Por Cotejar';
    showProducts();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Inventario: ${titlePage}'),
          backgroundColor: Color(0xFF0050e5c),
          foregroundColor: Colors.white,
        ),
        body: SafeArea(
           
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                    onSubmitted: (value) => filterItems(_txtCodigo.text),
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
             Expanded(child:  ListView.separated(
                      itemBuilder: (_, index) {
                        return GestureDetector(
                          onTap: () {
                           print(filteredProductos[index].codigoBarras);
                          },
                          child: Productitem(
                              codigo: filteredProductos[index].codigo,
                              producto: filteredProductos[index].producto,
                              linea: filteredProductos[index].codigoBarras,
                              presentacion: filteredProductos[index].empaque,
                              productImage: filteredProductos[index].imagen),
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(
                            height: 1,
                          ),
                      itemCount: filteredProductos.length))
                      
            ],
          ),
          
      
        )
        );
  }
}
