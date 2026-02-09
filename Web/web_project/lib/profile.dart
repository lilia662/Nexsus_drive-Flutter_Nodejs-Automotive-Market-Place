import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:web_project/Models/Models.dart';
import 'dart:io';
import 'header.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Profile> {
  bool isEpanded = false;
  int selectedIndex = 2;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  File? imageFile;

  Future pickImage(ImageSource source) async {
    try {
      final image = await ImagePicker().pickImage(source: source);
      if (image != null) {
        setState(() {
          imageFile = File(image.path);
        });
      }
    } catch (e) {
      print('Failed to pick image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      body: Row(
        children: [
          Expanded(
              child: Padding(
            padding: EdgeInsets.all(60),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 20.0,
                  ),
                  SizedBox(height: 300),
                  TextField(
                    style: TextStyle(color: Color.fromRGBO(5, 21, 44, 1)),
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Changer votre nom',
                      labelStyle: TextStyle(
                          color:
                              Color.fromRGBO(5, 21, 44, 1)), // Label text color
                      hintText: 'Entrez votre nom',
                      hintStyle: TextStyle(color: Color.fromRGBO(5, 21, 44, 1)),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: const Color.fromARGB(255, 46, 0,
                                0)), // Border color for enabled state
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Color.fromARGB(255, 51, 0,
                                255)), // Border color for focused state
                      ),
                    ),
                    cursorColor: Colors.black, // Cursor color
                  ),
                  SizedBox(height: 20),
                  TextField(
                    style: TextStyle(color: Color.fromRGBO(5, 21, 44, 1)),
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Changer votre Email',
                      labelStyle: TextStyle(
                          color:
                              Color.fromRGBO(5, 21, 44, 1)), // Label text color
                      hintText: 'Entrez votre Email',
                      hintStyle: TextStyle(color: Color.fromRGBO(5, 21, 44, 1)),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: const Color.fromARGB(255, 46, 0,
                                0)), // Border color for enabled state
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Color.fromARGB(255, 51, 0,
                                255)), // Border color for focused state
                      ),
                    ),
                    cursorColor: Colors.black, // Cursor color
                  ),
                  SizedBox(height: 20),
                  TextField(
                    style: TextStyle(color: Color.fromRGBO(5, 21, 44, 1)),
                    controller: passwordController,
                    decoration: InputDecoration(
                      labelText: 'Changer votre Mot de Passe',
                      labelStyle: TextStyle(
                          color:
                              Color.fromRGBO(5, 21, 44, 1)), // Label text color
                      hintText: 'Entrez votre Mot de Passe',
                      hintStyle: TextStyle(color: Color.fromRGBO(5, 21, 44, 1)),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: const Color.fromARGB(255, 46, 0,
                                0)), // Border color for enabled state
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Color.fromARGB(255, 51, 0,
                                255)), // Border color for focused state
                      ),
                    ),
                    cursorColor: Colors.black, // Cursor color
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () async {
                      await Provider.of<UserModel>(context, listen: false)
                          .updateUser(
                              await Provider.of<UserModel>(context,
                                      listen: false)
                                  .UserID,
                              nameController.text,
                              emailController.text,
                              passwordController.text,
                              context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.blue, // Set the button background color to red
                    ),
                    child: Text(
                      'Sauvgrader',
                      style: TextStyle(
                        fontFamily: 'WindPower',
                        fontSize: 15,
                        color: Colors.white, // Text color
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
