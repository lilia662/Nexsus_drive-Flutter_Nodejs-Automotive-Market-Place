import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:provider/provider.dart';

class formulairemod extends StatefulWidget {
  int ID_stock;
  int ID_Prod;
  int index;
  String Name;
  int Prix;
  int QTE;
  String imageUrl;
  formulairemod(
      {super.key,
      required this.ID_stock,
      required this.index,
      required this.Name,
      required this.Prix,
      required this.QTE,
      required this.ID_Prod,
      required this.imageUrl});

  @override
  State<formulairemod> createState() => _Sign_UpState(
      idstock: ID_stock,
      index: index,
      Name: Name,
      Prix: Prix,
      QTE: QTE,
      idprod: ID_Prod,
      imageUrl: imageUrl);
}

class _Sign_UpState extends State<formulairemod> {
  @override
  bool _isHidden = true;
  File? _image;
  final picker = ImagePicker();
  final _NameController = TextEditingController();
  final _PriceController = TextEditingController();
  final _QTEController = TextEditingController();
  String? Categorie = "cars";
  String? Brand = "toyota";
  int idstock;
  int idprod;
  String Name;
  int Prix;
  int QTE;
  String imageUrl;
  _Sign_UpState(
      {required this.idstock,
      required this.index,
      required this.idprod,
      required this.Prix,
      required this.Name,
      required this.QTE,
      required this.imageUrl});
  int index;
  void initState() {
    super.initState();
    _NameController.text = Name;
    _PriceController.text = Prix.toString();
    _QTEController.text = QTE.toString();
  }

  void _toggleVisibility() {
    setState(() {
      _isHidden = !_isHidden;
    });
  }

  Icon changeicon() {
    if (_isHidden) {
      return Icon(Icons.remove_red_eye);
    } else {
      return Icon(Icons.no_encryption_gmailerrorred);
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenH = MediaQuery.of(context).size.height;
    double screenW = MediaQuery.of(context).size.width;
    BuildContext context2 = context;

    String? _selectedValue = 'client';
    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      body: Container(
        child: Column(children: [
          const SizedBox(
            height: 60,
          ),

          Padding(
            padding:
                EdgeInsets.only(left: screenW * 0.120, right: screenH * 0.019),
            child: Row(
              children: [
                Text(
                  "Ajouter Produit",
                  style: TextStyle(
                      fontFamily: 'WindPower',
                      color: Colors.pink,
                      fontSize: screenW * 0.07,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(30.0),
            child: pickimage(context),
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: 50,
              child: TextField(
                controller: _NameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Nom',
                  labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 92, 92, 92),
                      fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  suffixIcon: const Icon(
                    Icons.email, // Change this to the icon you want
                    color: Color.fromARGB(255, 65, 65, 65),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: 50,
              child: TextField(
                controller: _PriceController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Prix',
                  labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 92, 92, 92),
                      fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  suffixIcon: const Icon(
                    Icons.email, // Change this to the icon you want
                    color: Color.fromARGB(255, 65, 65, 65),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: screenH * 0.077,
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 224, 224, 224),
                borderRadius: BorderRadius.circular(30.0),
              ),
              padding: EdgeInsets.symmetric(horizontal: 15.0),
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                ),
                value: 'cars',
                items: <DropdownMenuItem<String>>[
                  DropdownMenuItem(
                    value: 'cars',
                    child: Text('Cars'),
                  ),
                  DropdownMenuItem(
                    value: 'parts',
                    child: Text('Parst'),
                  ),
                ],
                onChanged: (String? newValue) {
                  setState(() {
                    Categorie = newValue;
                    print(
                        "the selected value after setstae is ${Categorie.toString()}");
                  });
                },
                borderRadius: BorderRadius.circular(30.0),
              ),
            ),
          ),
          Consumer<CategorieModel>(
            builder: (context, value, child) {
              return Padding(
                padding: EdgeInsets.only(
                    left: 15.0, bottom: screenW * 0.05, right: 15.0),
                child: Container(
                  height: screenH * 0.077,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 224, 224, 224),
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 15.0),
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                    ),
                    value: value.Categorieiglan[0][0],
                    items: value.Categorieiglan.map<DropdownMenuItem<String>>(
                        (category) {
                      return DropdownMenuItem<String>(
                        value: category[
                            0], // This should be the value you want to return when selected
                        child: Text(category[
                            0]), // This is the value displayed in the dropdown
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        Brand = newValue;
                        print(
                            "the selected value after setstae is ${Brand.toString()}");
                      });
                    },
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: 50,
              child: TextField(
                controller: _QTEController,
                obscureText: _isHidden,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Quantité',
                  labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 92, 92, 92),
                      fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  suffixIcon: InkWell(
                      onTap: () {
                        _toggleVisibility();
                      },
                      child: changeicon()),
                ),
              ),
            ),
          ),
          Spacer(),

          Padding(
            padding: EdgeInsets.only(left: 15.0, right: 15.0),
            child: ElevatedButton(
              onPressed: () async {
                if (_image != null) {
                  await Provider.of<MagazinModel>(listen: false, context)
                      .modifierProduit(
                          idprod,
                          idstock,
                          _image!.path.split('/').last,
                          _NameController.text,
                          int.tryParse(_PriceController.text) ?? 0,
                          Categorie.toString(),
                          Brand.toString(),
                          int.tryParse(_QTEController.text) ?? 0,
                          context,
                          index);
                  //  idprod,
                  //  idstock,
                  // _image!.path.split('/').last,
                  // _NameController.text,
                  // int.tryParse(_PriceController.text) ?? 0,
                  // Categorie.toString(),
                  // Brand.toString(),
                  // int.tryParse(_QTEController.text) ?? 0,
                  // context,
                  // index
                }
              },
              style: ElevatedButton.styleFrom(
                primary: const Color.fromARGB(255, 0, 86, 157),
                shadowColor: Color.fromARGB(255, 0, 30, 55),
                textStyle: TextStyle(color: Colors.white),
                minimumSize: Size(400, 50), // Width and Height of the button
                padding: EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text(
                "Confirmer",
                style: TextStyle(
                  fontFamily: 'WindPower',
                  fontSize: 20, // Choose your font size
                  fontWeight: FontWeight.bold, // Choose your font weight
                  color: Colors.white, // Choose your text color
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          // const Padding(
          //   padding: EdgeInsets.only(left: 19.0, bottom: 20.0, right: 19.0),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
          //       Text(
          //         "dont have an account ?",
          //         style: TextStyle(
          //             color: Color.fromARGB(255, 0, 52, 95),
          //             fontSize: 20.0,
          //             fontWeight: FontWeight.normal),
          //       ),
          //       SizedBox(width: 10,),
          //       Text(
          //         "Sing UP",
          //         style: TextStyle(
          //             color: Color.fromARGB(255, 95, 0, 0),
          //             fontSize: 20.0,
          //             fontWeight: FontWeight.normal),
          //       )
          //     ],
          //   ),
          // ),
        ]),
      ),
    );
  }

  Widget pickimage(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: () {
          getImage().then((_) {
            if (_image != null) {
              uploadImage();
            }
          });
        },
        child: CircleAvatar(
          radius: 60,
          backgroundColor: Color.fromARGB(255, 252, 252, 252),
          child: _image == null
              ? ClipOval(
                  child: Image.network(
                    "http://172.201.175.224:3000/images/$imageUrl",
                    fit: BoxFit.cover,
                    width: 120,
                    height: 120,
                  ),
                )
              : ClipOval(
                  child: Image.file(
                    _image!,
                    fit: BoxFit.cover,
                    width: 120,
                    height: 120,
                  ),
                ),
        ),
      ),
    );
  }

  Future getImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  Future uploadImage() async {
    String fileName = _image!.path.split('/').last;
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(_image!.path, filename: fileName),
    });

    Dio dio = new Dio();
    dio
        .post("http://172.201.175.224:3000/upload", data: formData)
        .then((response) {
      print(response);
    }).catchError((error) {
      print(error);
    });
  }
}
