import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'Pics&Texts.dart';

class Homepage extends StatefulWidget{
  const Homepage({super.key});
  @override
  State<Homepage> createState() {
    return HomepageState();
  }
}

class HomepageState extends State<Homepage>{
  double buttonScale1 = 1;
  double buttonScale2= 1;
  double buttonScale3 = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Malaria Check"),
      ),
      body:SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child:SingleChildScrollView(scrollDirection:Axis.horizontal,child:SizedBox(height: 1000,width: 2400,
          child:Stack(
              children: [
                Positioned.fill(child: Image.asset(homePageBG,
                    fit:BoxFit.fill),),
                Positioned(top:40,left: 150,
                    child: Text('Malaria Check',
                      style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFF590319),fontSize: 30),
                    )),
                Positioned(top:80,left: 150,
                    child: Text('Detect . Learn . Prevent',
                      style: TextStyle(fontStyle:FontStyle.italic,color: Color(
                          0xFF420514),fontSize: 17),
                    )),
                Positioned(top:170,left: 80,
                    child: Text('Welcome to Malaria Check!',
                      style: TextStyle(fontWeight:FontWeight.bold,color: Color(0xFF590319),fontSize: 40),
                    )),
                Positioned(top:230,left: 80,
                    child: Text('Your smart companion for malaria detection,\n education, and prevention.',
                      style: TextStyle(color: Color(0xff000000),fontSize: 21),
                    )),
                Positioned(top: 380,left: 80,
                    child: Row(children: [
                      Container(
                        height: 150,
                        width: 520,
                        decoration: BoxDecoration(
                            color: Color(0xFFE8C6CD),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow:[
                              BoxShadow(color: Colors.black87,
                                blurRadius: 12,
                                spreadRadius: 1,
                                offset: const Offset(0, 6),
                              ),
                            ]
                        ),
                        child: Row(
                          children: [Image.asset(analyzeBloodIcon,width: 150,),
                            Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 25),
                                Text("Analyze Blood",style:TextStyle(fontWeight: FontWeight.bold,fontSize: 23),),
                                SizedBox(height: 10),
                                Text("Upload a blood photo\nfor malaria detection",style:TextStyle(fontSize: 20))
                              ],),
                            SizedBox(width: 50,),
                            MouseRegion(
                                onEnter:(_) => setState(()=>buttonScale1 = 1.1),
                                onExit:(_) => setState(()=>buttonScale1 = 1.0),
                                child:AnimatedScale(
                                    scale: buttonScale1,
                                    duration: Duration(milliseconds: 200),
                                    child:ElevatedButton.icon(
                                      onPressed:(){
                                        context.go('/home/MalariaCheck');
                                      },
                                      label:Icon(Icons.login,size: 50,),style: ElevatedButton.styleFrom(
                                        backgroundColor:Color(0xFF590319),
                                        foregroundColor: Color(0xFFE8C6CD),
                                        padding: EdgeInsets.all(25),
                                        shape: CircleBorder()),

                                    )
                                )
                            )
                          ],),
                      ),
                      const SizedBox(width: 100),
                      Container(
                        height: 150,
                        width: 520,
                        decoration: BoxDecoration(
                            color: Color(0xFFE8C6CD),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow:[
                              BoxShadow(color: Colors.black87,
                                blurRadius: 12,
                                spreadRadius: 1,
                                offset: const Offset(0, 6),
                              )
                            ]
                        ),
                        child: Row(
                          children: [Image.asset(learnAboutMalariaIcon,width: 130,),
                            SizedBox(width: 10,),
                            Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 25),
                                Text("Learn About Malaria",style:TextStyle(fontWeight: FontWeight.bold,fontSize: 23),),
                                SizedBox(height: 10),
                                Text("Explore the life cycle,\nsymptoms and more",style:TextStyle(fontSize: 20))
                              ],),
                            SizedBox(width: 40,),
                            MouseRegion(
                                onEnter:(_) => setState(()=>buttonScale2 = 1.1),
                                onExit:(_) => setState(()=>buttonScale2 = 1.0),
                                child:AnimatedScale(
                                    scale: buttonScale2,
                                    duration: Duration(milliseconds: 200),
                                    child:ElevatedButton.icon(
                                      onPressed:(){
                                        context.go('/home/info');
                                      },
                                      label:Icon(Icons.login,size: 50,),style: ElevatedButton.styleFrom(
                                        backgroundColor:Color(0xFF590319),
                                        foregroundColor: Color(0xFFE8C6CD),
                                        padding: EdgeInsets.all(25),
                                        shape: CircleBorder()),

                                    )))
                          ],),

                      ),const SizedBox(width: 100),
                      Container(
                        height: 150,
                        width: 520,
                        decoration: BoxDecoration(
                            color: Color(0xFFE8C6CD),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow:[
                              BoxShadow(color: Colors.black87,
                                blurRadius: 12,
                                spreadRadius: 1,
                                offset: const Offset(0, 6),
                              )
                            ]
                        ),
                        child: Row(
                          children: [Image.asset(loginPageIcon,width: 130,),
                            SizedBox(width: 25,),
                            Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 25),
                                Text("Log out",style:TextStyle(fontWeight: FontWeight.bold,fontSize: 23),),
                                SizedBox(height: 10),
                                Text("Log out of your account",style:TextStyle(fontSize: 20))
                              ],),
                            SizedBox(width: 35,),
                            MouseRegion(
                                onEnter:(_) => setState(()=>buttonScale3 = 1.1),
                                onExit:(_) => setState(()=>buttonScale3 = 1.0),
                                child:AnimatedScale(
                                    scale: buttonScale3,
                                    duration: Duration(milliseconds: 200),
                                    child:ElevatedButton.icon(
                                      onPressed:(){
                                        context.go('/');
                                      },
                                      label:Icon(Icons.login,size: 50,),style: ElevatedButton.styleFrom(
                                        backgroundColor:Color(0xFF590319),
                                        foregroundColor: Color(0xFFE8C6CD),
                                        padding: EdgeInsets.all(25),
                                        shape: CircleBorder()),

                                    )) )
                          ],),

                      )

                    ],
                    )),
                Positioned(top: 600,left: 80,
                    child: Row(children: [
                      Container(
                        height: 300,
                        width: 800,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                            color: Color(0xFFE8C6CD),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow:[
                              BoxShadow(color: Colors.black87,
                                blurRadius: 12,
                                spreadRadius: 1,
                                offset: const Offset(0, 6),
                              ),
                            ]
                        ),
                        child: Stack(children: [
                          Positioned.fill(child: Image.asset(didYouKnowBG,fit: BoxFit.cover,)),
                          Positioned(top: 10 , left : 20,child:Text('Did You Know?',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),),
                          Positioned(top: 100 , left : 20,child:Text("Malaria is caused by parasites of the Plasmodium genus,\ntransmitted to humans through the bite of an infected\nAnopheles mosquito.",style:TextStyle(fontSize: 20)))
                        ],),
                      ),
                      SizedBox(width: 170,),
                      Container(
                          height: 300,
                          width: 800,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                              color: Color(0xFFE8C6CD),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow:[
                                BoxShadow(color: Colors.black87,
                                  blurRadius: 12,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 6),
                                ),
                              ]
                          ),
                          child: Stack(children: [
                            Positioned.fill(child: Image.asset(staySafeBG,fit: BoxFit.fill,)),
                            Positioned(top:10,left:20 ,child:Text('Stay Safe!',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 28),),),
                            Positioned(top: 90,left: 20,child: Row(children: [Icon(Icons.check_circle_outline),Text('Use mosquito nets.',style: TextStyle(fontSize: 23),),])),
                            Positioned(top: 120,left: 20,child: Row(children: [Icon(Icons.check_circle_outline),Text('Avoid standing water.',style: TextStyle(fontSize: 23),),])),
                            Positioned(top: 150,left: 20,child: Row(children: [Icon(Icons.check_circle_outline),Text('Use insect repellent.',style: TextStyle(fontSize: 23),),])),
                            Positioned(top: 180,left: 20,child: Row(children: [Icon(Icons.check_circle_outline),Text('Seek medical help if you have fever.',style: TextStyle(fontSize: 23),),]))
                          ],)


                      ),
                    ]

                    )
                )]
          ))   )
      ),
    );
  }
}