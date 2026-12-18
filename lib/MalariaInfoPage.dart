import 'package:flutter/material.dart';
import 'package:malaria_application2/Pics&Texts.dart';
import 'package:go_router/go_router.dart';



class Malariainfopage extends StatefulWidget{
  const Malariainfopage({super.key});

  @override
  State<Malariainfopage> createState() {
    return MalariainfopageState();
  }
}
class MalariainfopageState extends State<Malariainfopage>{
  double buttonScale = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Anopheles Mosquitoes & Malaria Life Cycle",),
        ),
        body: SingleChildScrollView(
            padding: const EdgeInsets.all(15),
            scrollDirection: Axis.vertical,
            physics: const BouncingScrollPhysics(),
            child: SingleChildScrollView(
                padding: const EdgeInsets.all(15),
                scrollDirection: Axis.horizontal,
                child:SizedBox(
              height: 1500,
              width: 1850,
              child: Stack(
                children: [
                  Positioned(
                    top: 20,
                    left: 20,
                    width: 650,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Anopheles Life Cycle :',
                          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),
                        ),
                        const SizedBox(height: 20),
                        Text(anophelesCycle,
                          style: TextStyle(fontSize: 18),
                        ),
                        const SizedBox(height: 20),
                        const Text('Malaria Symptoms :',
                          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),
                        ),
                        const SizedBox(height: 20),
                        Text(malariaCycle,
                          style: TextStyle(fontSize: 18),
                        ),
                        const SizedBox(height: 20),
                        const Text('Disease Progression :',
                          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),
                        ),
                        const SizedBox(height: 20),
                        Text(diseaseProgression,
                          style: TextStyle(fontSize: 18),
                        ),

                      ],

                    ),
                  ),
                  Positioned(
                    top: 250,
                    right: 20,
                    width: 500,
                    child: Column(
                      children: [
                        Container(
                          width: 500,
                          height: 400,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow:[
                            BoxShadow(color: Colors.black87,
                            blurRadius: 12,
                            spreadRadius: 1,
                            offset: const Offset(0, 6),
                          ),]
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(anophelesCycleImage,
                            fit: BoxFit.cover,),
                          ),
                        ),
                        SizedBox(height: 200),
                        Container(
                          width: 500,
                          height: 350,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                              boxShadow:[
                                BoxShadow(color: Colors.black87,
                                  blurRadius: 12,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 6),
                                ),]
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(malariaCycleImage,
                              fit: BoxFit.cover,),
                          ),
                        ),

                        SizedBox(height: 150),
                        MouseRegion(
                          onEnter:(_) => setState(()=>buttonScale = 1.1),
                          onExit:(_) => setState(()=>buttonScale = 1.0),
                          child:AnimatedScale(
                            scale: buttonScale,
                            duration: Duration(milliseconds: 200),
                            child:ElevatedButton.icon(
                              onPressed:(){
                                context.go('/home');
                              },icon: Icon(Icons.home,),style: ElevatedButton.styleFrom(
                              backgroundColor:Color(0xFF590319),
                              foregroundColor: Color(0xFFE8C6CD),),
                              label:Text('Back to HomePage')


                            )))

                      ],
                    ),
                  )
                ],
              ),
            )     )

        )
    );
  }


}

