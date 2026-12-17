// import 'dart:convert';
import 'DataBase.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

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
  double buttonScale1 = 1;
  double buttonScale2 = 1;


  Future<void> _onRefresh() async{
    await Future.delayed(const Duration(milliseconds: 500));
    if(!mounted) return;
    setState(() {
      _usernameController.clear() ;
      _passwordController.clear() ;
    });

  }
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
    if(username.isNotEmpty && password.isNotEmpty){
      context.go('/home');
      if(!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("SingedUp Successfully"),));
  } else;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter your info first"),));

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Page')
      ),
      body: RefreshIndicator(onRefresh: _onRefresh,
          backgroundColor: Color(0xFF590319),
          color: Color(0xFFF8C0CE),
          child:Center(
            child:SingleChildScrollView(physics: AlwaysScrollableScrollPhysics(),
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
                      MouseRegion(
                        onEnter:(_) => setState(()=>buttonScale1 = 1.1),
                        onExit:(_) => setState(()=>buttonScale1 = 1.0),
                        child:AnimatedScale(
                            scale: buttonScale1,
                            duration: Duration(milliseconds: 200),
                            child:ElevatedButton.icon(
                          onPressed: () {
                            checkInput();
                          },
                          icon: const Icon(Icons.login),
                          label:const Text("Login"),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Color(0xFF6C011F),
                            backgroundColor: Color(0xE2ED93A9),
                            iconColor: Color(0xFF6C011F),
                          ))  )
                      ),
                      const SizedBox(width: 60),
                      MouseRegion(
                        onEnter:(_) => setState(()=>buttonScale2 = 1.1),
                        onExit:(_) => setState(()=>buttonScale2 = 1.0),
                        child:AnimatedScale(
                          scale: buttonScale2,
                          duration: Duration(milliseconds: 200),
                          child:ElevatedButton.icon(
                          onPressed: () {
                            _signup();
                          },
                          icon: const Icon(Icons.assignment_outlined),
                          label:const Text("SignUp"),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Color(0xFF6C011F),
                            backgroundColor: Color(0xE2ED93A9),
                            iconColor: Color(0xFF6C011F),
                          ))    )
                      ),
                  ],
                  ),
                  ],
                  )
                )
                ]
                  )
              ),
            )),

          )  );
        }

      }


