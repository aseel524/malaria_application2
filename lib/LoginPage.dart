// import 'dart:convert';
import 'DataBase.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LoginPage extends StatefulWidget {
  const LoginPage();

  @override
  State<LoginPage> createState() {
    return LoginPageState();
  }
}

class LoginPageState extends State<LoginPage> {
  final _keyForm = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _pref = SharedPreferencesAsync();

  @override
  void initState(){
    super.initState();
  }

  @override
  void dispose(){
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void checkInput() async{
    if(_keyForm.currentState!.validate()){
      var username = _usernameController.text.trim();
      var password = _passwordController.text.trim();

      var realUsername = await _pref.getString("username");
      var realPassword = await _pref.getString("password");

      if(realUsername == username && realPassword == password){
        Database.isLoggedIn = true;
        if(!mounted) return;
        context.go("/home");
      }
      else if(username == Database.Username && password == Database.Password){
        Database.isLoggedIn = true;
        if(!mounted) return;
        context.go("/home");
      }
      else{
        _usernameController.clear();
        _passwordController.clear();
        if(!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wrong Information,Please try again")));

      }
    }
  }
  Future<void> _signup() async{
    var username = _usernameController.text.trim();
    var password = _passwordController.text.trim();

    await _pref.setString("username", username);
    await _pref.setString("password", password);
    context.go('/home');

    if(!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("SingedUp Successfully"),));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8C6CD),
      appBar: AppBar(
        title: Text('Login Page',
          style: TextStyle(fontWeight: FontWeight.bold,
              color: Color(0xFFF6C1D0)),),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C011F),
      ),body: Center(
      child: Form(
        key: _keyForm,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [SizedBox(width: 800,height:600,
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
              showCursor: true,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.drive_file_rename_outline_outlined),
                hintText: 'Enter Username',
                border: OutlineInputBorder(),
              ),
              controller: _usernameController,
              validator: (value){
                if(value==null || value.trim().isEmpty) {
                  return "please write correct username";
                }
                return null;
              },
            ),
            const SizedBox(height: 10,),
            TextFormField(
              showCursor: true,
              maxLength: 12,
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.password),
                hintText: "Enter Strong password",
                border: OutlineInputBorder(),

              ),
            ),
            const SizedBox(height: 15),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                    onPressed: () {
                      checkInput();
                    },
                    icon: const Icon(Icons.login),
                    label:const Text("Login"),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Color(0xFF6C011F),
                      backgroundColor: Color(0xE2ED93A9),
                      iconColor: Color(0xFF6C011F),
                    )
                ),
                const SizedBox(width: 60),
                ElevatedButton.icon(
                    onPressed: () {
                      _signup();
                    },
                    icon: const Icon(Icons.assignment_outlined),
                    label:const Text("SignUp"),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Color(0xFF6C011F),
                      backgroundColor: Color(0xE2ED93A9),
                      iconColor: Color(0xFF6C011F),
                    )
                ),
            ],
            ),
            ],
            )
          )
          ]
            )
        ),
      ),

    );
  }

}


