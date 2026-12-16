import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// upload images
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class CheckMalaria extends StatefulWidget {
  const CheckMalaria();
  @override
  State<CheckMalaria> createState() {
    return CheckMalariaState();
  }
}
class CheckMalariaState extends State<CheckMalaria> {
  bool _isUploading = false;
  String _statusMessage = '';
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  bool _isAnalyzing = false;
  String _analysisResult = '';

  @override
  void initState(){
    super.initState();
  }

  @override
  void dispose(){
    super.dispose();
  }

  Future<void> _uploading() async {
    final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery);
    if (pickedFile == null) return;
    setState(() {
      _analysisResult ='';
      _selectedImage = File(pickedFile.path);
      _isUploading = true;
      _statusMessage = 'Loading...';
    });
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() {
      _isUploading = false;
      _statusMessage = 'Image uploaded successfully';
    });
  }

  Future<void> _analyzing() async {
    if (_selectedImage == null || _isAnalyzing) return;
    setState(() {
      _isAnalyzing = true;
      _statusMessage = 'Analyzing image...';
      _analysisResult = '';
    });

    if (!mounted) return;
    try{
      var request = http.MultipartRequest('POST',Uri.parse('http://127.0.0.1:8000/predict'));
      request.files.add(await http.MultipartFile.fromPath('file', _selectedImage!.path));
      var uploadResponse = await request.send();
      var response =await http.Response.fromStream(uploadResponse);
      if(response.statusCode==200){
        var data = jsonDecode(response.body);
        setState(() {
          _isAnalyzing = false;
          _statusMessage = 'Analyzing Completed';
          _analysisResult ='${data['prediction']} (${data['confidence']})';
          print(_analysisResult);
        });
      }else{
        setState(() {
          _isAnalyzing = false;
          _statusMessage = 'Failed to analyze image.';
        });
      }
    }catch(e){
      setState(() {
        _isAnalyzing = false;
        _statusMessage = 'Error connecting to server.';
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8C6CD),
      appBar: AppBar(
        title: Text("Malaria Check",
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
          ),
        ), centerTitle: true,
        backgroundColor: Color(0xFF800020),
      ),
      body:SingleChildScrollView(child:  Center(child:Column(children: [
        SizedBox(height: 200),
        Container(
            width: 450,
            height: 500,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFFE8C6CD),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Color(0xFF800020)),),
            child: Column(
              children: [
                Container(
                    width: 450,
                    height: 250,
                    decoration: BoxDecoration(
                      color: Color(0xFFE8C6CD),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Color(0xFF800020)),
                    ),
                    child: _selectedImage != null ?
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Image.file(
                        _selectedImage!,
                        fit: BoxFit.cover,),
                    )
                        : const Center(
                      child: Icon(Icons.image_outlined, size: 70,
                        color: Color(0xFF800020),),
                    )

                ),
                SizedBox(height: 50),
                Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                          onPressed: _isUploading ? null : _uploading,
                          label: const Text("Upload Photo"),
                          icon: const Icon(Icons.upload_outlined),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Color(0xFF6C011F),
                            backgroundColor: Color(0xE2ED93A9),
                            iconColor: Color(0xFF6C011F),
                          )
                      ),
                      const SizedBox(width: 30),
                      ElevatedButton.icon(
                          onPressed: (_selectedImage == null ||_isUploading||_isAnalyzing)?null:_analyzing,
                          label: const Text("Analysis"),
                          icon: const Icon(Icons.analytics_outlined),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Color(0xFF6C011F),
                            backgroundColor: Color(0xE2ED93A9),
                            iconColor: Color(0xFF6C011F),
                          )
                      ),
                    ]
                ),
                const SizedBox(height: 15),
                if(_statusMessage.isNotEmpty) Text(_statusMessage),
                const SizedBox(height: 15),
                if(_analysisResult.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _analysisResult.contains('Parasitized')?Colors.red:Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(_analysisResult),
                  )

              ],

            )

        ), SizedBox(height: 150),
          ElevatedButton.icon(
              onPressed:(){
                context.go('/home');
              },icon: Icon(Icons.home,),style: ElevatedButton.styleFrom(
            backgroundColor:Color(0xFF590319),
            foregroundColor: Color(0xFFE8C6CD),),
              label:Text('Back to HomePage')


          )

        ])),
      ) );
    }
  }
