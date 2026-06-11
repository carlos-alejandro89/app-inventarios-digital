import 'package:flutter/material.dart';
import 'package:sayer/app/view/home.dart';
import 'package:sayer/app/models/apiResponse.dart';
import 'package:sayer/app/models/users.dart';
import 'package:sayer/app/appConfig.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _txtNombreUsuario = TextEditingController();
  final _txtPassword = TextEditingController();

  final FocusNode _focusUser = FocusNode();
  final FocusNode _focusPassword = FocusNode();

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
        body: SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              const Image(
                image: AssetImage('assets/images/login-top-background.png'),
                fit: BoxFit.scaleDown,
                width: double.infinity,
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 40),
            child: Column(
              children: [
                const Text(
                  'Hola, Bienvenido',
                  style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold, color: Color(0xFF0A3982)),
                ),
                const SizedBox(
                  height: 25,
                ),
                TextField(
                  controller: _txtNombreUsuario,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                  focusNode: _focusUser,
                  onSubmitted: (value) {
                    FocusScope.of(context).requestFocus(_focusPassword);
                  },
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xD2F5F5F5),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
                      hintText: 'Usuario'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _txtPassword,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                  obscureText: true,
                  enableSuggestions: false,
                  autocorrect: false,
                  focusNode: _focusPassword,
                  onSubmitted: (value) {
                    if (_txtNombreUsuario.text.isNotEmpty && _txtPassword.text.isNotEmpty) {
                      _handleLogin();
                    } else {
                      FocusScope.of(context).requestFocus(_focusUser);
                    }
                  },
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xD2F5F5F5),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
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
          )
        ],
      ),
    ));
  }
}
