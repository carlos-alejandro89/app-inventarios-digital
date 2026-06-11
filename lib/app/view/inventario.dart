import 'package:flutter/material.dart';
import 'package:sayer/app/models/apiResponse.dart';
import 'package:sayer/app/models/inventarios.dart';
import 'inventarioSummary.dart';
import 'components/titleText.dart';
import 'components/subTitle.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class InventarioPage extends StatefulWidget {
  const InventarioPage({super.key});
  @override
  State<InventarioPage> createState() => _InventarioPageState();
}

class _InventarioPageState extends State<InventarioPage> {
  Inventarios? selectedKey;
  List<Inventarios> inventariosList = [];

  void _getInventarios() async {
    final response =
        await http.get(Uri(scheme: 'http', host: 'manager.pbb-sayer.com', path: 'api/inventarios/summary/all'));

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonMap = jsonDecode(response.body);
      ApiResponse apiResponse = ApiResponse.fromJson(jsonMap);
      List<dynamic> jsonData = apiResponse.data;
      if (jsonData.isEmpty) {
        showDialog(
            context: context,
            builder: (BuildContext build) {
              return AlertDialog(
                title: Text('No hay inventarios'),
                content:
                    Text('No existen inventarios programados. Puede programar inventarios desde el punto de venta'),
                actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Aceptar'))],
              );
            });
      } else {
        inventariosList = jsonData.map((item) => Inventarios.fromJson(item)).toList();

        setState(() {
          selectedKey = inventariosList[0];
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _getInventarios();
  }

  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Padding(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleText('Inventarios'),
          SubTitleText('A continuación se muentra una lista de inventarios programados'),
          SizedBox(
            height: 60,
          ),
          Text('Por favor seleccione una opción para iniciar el inventario'),
          SizedBox(
            height: 15,
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            decoration: BoxDecoration(
              color: Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: Color(0xFFF5F5F5), width: 1),
            ),
            child: DropdownButton<Inventarios>(
              value: selectedKey,
              style: TextStyle(color: Color(0xFF696969)),
              underline: Container(),
              dropdownColor: Colors.white,
              onChanged: (Inventarios? newKey) {
                setState(() {
                  selectedKey = newKey!;
                });
              },
              items: inventariosList.map<DropdownMenuItem<Inventarios>>((entry) {
                return DropdownMenuItem<Inventarios>(
                  value: entry,
                  child: Text(entry.nombreCentro.toString()),
                );
              }).toList(),
            ),
          ),
          SizedBox(
            height: 50,
          ),
          ElevatedButton(
              child: Text('Continuar'),
              onPressed: () {
                if (inventariosList.isEmpty) {
                  showDialog(
                      context: context,
                      builder: (BuildContext build) {
                        return AlertDialog(
                          title: Text('No hay inventarios'),
                          content: Text(
                              'No existen inventarios programados. Puede programar inventarios desde el punto de venta'),
                          actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Aceptar'))],
                        );
                      });
                } else {
                  goToInventario(context, selectedKey);
                }
              }),
        ],
      ),
    )));
  }
}

void goToInventario(BuildContext context, data) {
  Navigator.of(context).push(MaterialPageRoute(builder: (context) {
    return InventariosummaryPage(data);
  }));
}
