import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'Pics&Texts.dart';

class Homepage extends StatefulWidget{
  const Homepage();
  @override
  State<Homepage> createState() {
    return HomepageState();
  }
}

class HomepageState extends State<Homepage>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        title: Text("Malaria Check",
          style: TextStyle(
            color: Color(0xFFF8C0CE),
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
          ),
        ), centerTitle: true,
        backgroundColor: Color(0xFF590319),
      ),
        body:SizedBox.expand(
            child:Stack(
                children: [
                  Positioned.fill(child: Image.asset(malariaCheckBackground,
                      fit:BoxFit.fill),),
                  Positioned(top:40,left: 150,
                      child: Text('Malaria Check',
                      style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFF590319),fontSize: 30),
                      )),
                  Positioned(top:80,left: 150,
                      child: Text('Detect . Learn . Prevent',
                      style: TextStyle(fontStyle:FontStyle.italic,color: Color(0xFFB81B42),fontSize: 17),
                      )),
                  Positioned(top:160,left: 80,
                      child: Text('Welcome to Malaria Check!',
                      style: TextStyle(fontWeight:FontWeight.bold,color: Color(0xFF590319),fontSize: 40),
                      )),
                  Positioned(top:220,left: 80,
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
                          ElevatedButton.icon(
                              onPressed:(){
                                context.go('/home/MalariaCheck');
                           },
                              label:Icon(Icons.login,size: 50,),style: ElevatedButton.styleFrom(
                              backgroundColor:Color(0xFF590319),
                              foregroundColor: Color(0xFFE8C6CD),
                              padding: EdgeInsets.all(25),
                              shape: CircleBorder()),
                              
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
                          ElevatedButton.icon(
                            onPressed:(){
                              context.go('/home/info');
                            },
                            label:Icon(Icons.login,size: 50,),style: ElevatedButton.styleFrom(
                              backgroundColor:Color(0xFF590319),
                              foregroundColor: Color(0xFFE8C6CD),
                              padding: EdgeInsets.all(25),
                              shape: CircleBorder()),

                          )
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
                                  SizedBox(height: 15),
                                  Text("Login",style:TextStyle(fontWeight: FontWeight.bold,fontSize: 23),),
                                  SizedBox(height: 10),
                                  Text("Access your account\nand more features",style:TextStyle(fontSize: 20))
                                ],),
                              SizedBox(width: 55,),
                              ElevatedButton.icon(
                                onPressed:(){
                                  context.go('/');
                                },
                                label:Icon(Icons.login,size: 50,),style: ElevatedButton.styleFrom(
                                  backgroundColor:Color(0xFF590319),
                                  foregroundColor: Color(0xFFE8C6CD),
                                  padding: EdgeInsets.all(25),
                                  shape: CircleBorder()),

                              )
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
            )
          ),
    );
  }
}
