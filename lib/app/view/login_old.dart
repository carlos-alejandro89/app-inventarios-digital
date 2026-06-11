import 'package:flutter/material.dart';
import 'package:sayer/app/view/home.dart';
import 'package:sayer/app/models/apiResponse.dart';
import 'package:sayer/app/models/users.dart';
import 'package:sayer/app/appConfig.dart';
//import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;

class LoginOldPage extends StatefulWidget {
  const LoginOldPage({super.key});

  @override
  State<LoginOldPage> createState() => _LoginOldPageState();
}

class _LoginOldPageState extends State<LoginOldPage> {
  final _txtNombreUsuario = TextEditingController();
  final _txtPassword = TextEditingController();

  Future<bool> _login() async {
    Map<String, dynamic> data = {
      'email': _txtNombreUsuario.text,
      'password': _txtPassword.text,
    };

    var body = jsonEncode(data);

    final response = await http.post(
        Uri(
          scheme: "http",
          host: "manager.pbb-sayer.com",
          path: "/api/accounts/sign-in",
        ),
        headers: {
          'Content-Type': 'application/json', // Especificar el tipo de contenido
        },
        body: body);

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonMap = jsonDecode(response.body);
      ApiResponse jsonData = ApiResponse.fromJson(jsonMap);
      Users userLogin = Users.fromJson(jsonData.data);
      AppConfig().userName = userLogin.shortName.toString();
      return true;
    } else {
      return false;
    }
  }

  void _handleLogin() async {
    bool isSuccess = await _login();
    if (!mounted) return;
    if (isSuccess) {
      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) {
        return const HomePage();
      }), (Route<dynamic> route) => false);
    } else {
      final snackBar = SnackBar(
          content: const Text('Usuario y/o password incorrecto'),
          backgroundColor: Colors.red,
          action: SnackBarAction(
            label: 'OK',
            onPressed: () {
              // Alguna acción
            },
          ));

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 100),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Image(
                      image: AssetImage('assets/images/login-top-background.jpg'),
                      fit: BoxFit.scaleDown,
                      width: double.infinity,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image(
                          image: AssetImage('assets/images/logotipo_sayer.jpg'),
                          width: 250,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                    const Text(
                      'Hola, Bienvenido',
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF0A3982)),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    TextField(
                      controller: _txtNombreUsuario,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                      decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xD2F5F5F5),
                          border:
                              OutlineInputBorder(borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
                          hintText: 'Usuario'),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _txtPassword,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                      obscureText: true,
                      enableSuggestions: false,
                      autocorrect: false,
                      decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xD2F5F5F5),
                          border:
                              OutlineInputBorder(borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
                          hintText: 'Password'),
                    ),
                    const SizedBox(height: 35),
                    ElevatedButton(
                        onPressed: () {
                          if (_txtNombreUsuario.text.isNotEmpty && _txtPassword.text.isNotEmpty) {
                            _handleLogin();
                          }
                        },
                        child: const Text('Iniciar sesión')),
                  ],
                ),
              ))),
    );
  }
}
