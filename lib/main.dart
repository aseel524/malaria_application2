import 'package:flutter/material.dart';
import 'Routing.dart';


class MyApp extends StatelessWidget{
  const MyApp();
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "Malaria Check",
      theme: ThemeData(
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