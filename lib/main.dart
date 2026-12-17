import 'package:flutter/material.dart';
import 'Routing.dart';


class MyApp extends StatelessWidget{
  const MyApp();
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          toolbarHeight: 40,
          backgroundColor:Color(0xFF590319),
          titleTextStyle: TextStyle(
          fontSize: 23,
          color: Color(0xFFF8C0CE),
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold,
        ), centerTitle: true
        ),
        scaffoldBackgroundColor:Color(0xFFE8C6CD),
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.black)
      ),

      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }

}
void main(){
  runApp(const MyApp());
}