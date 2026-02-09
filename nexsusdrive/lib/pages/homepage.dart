import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:nexsusdrive/pages/Admin.dart';
import 'package:nexsusdrive/pages/Panier.dart';
import 'package:nexsusdrive/pages/detailepage.dart';
import 'package:nexsusdrive/pages/elements/autopartr.dart';
import 'package:nexsusdrive/pages/elements/categorie_element.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexsusdrive/pages/login.dart';
import 'package:nexsusdrive/pages/paramaitre.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

class homepage extends StatefulWidget {
  const homepage({super.key});

  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> {
  File? _image;
  final picker = ImagePicker();
  String Type = "cars";
  var selectedIndex = 0;
  final _SearchController = TextEditingController();

  void initState() {
    super.initState();
    _SearchController.addListener(onSearchChanged);
    Provider.of<Product>(listen: false, context).getProducts(Type);
  }

  void dispose() {
    _SearchController.removeListener(onSearchChanged);
    _SearchController.dispose();
    super.dispose();
  }

  onSearchChanged() async {
    if (!_SearchController.text.isEmpty) {
      await Provider.of<Product>(listen: false, context)
          .getProductswithsearch(Type, _SearchController.text);
      Provider.of<CategorieModel>(listen: false, context)
          .updatecategorietofalse();
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Provider.of<Product>(context, listen: false).fetchCartProducts(Provider.of<UserModel>(context, listen: false).UserID);
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => Pnaier(UserID: Provider.of<UserModel>(context, listen: false).UserID)));
        },
        child: Icon(
          Icons.shopping_cart,
          size: 35,
          color: Colors.white,
        ),
        shape: CircleBorder(),
        backgroundColor: Colors.pink,
      ),
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      appBar: PreferredSize(
          preferredSize: Size.fromHeight(0.0),
          child: AppBar(
            backgroundColor: Colors.transparent,
          )),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                InkWell(
                  onTap: () async{
                    

                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: screenHeight * 0.01,
                        bottom: screenHeight * 0.01,
                        left: screenWidth * 0.02),
                    child: Text(
                      'NEXUS DRIVE',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'WindPower',
                        fontSize: 25,
                      ),
                    ),
                  ),
                ), // Votre texte
                // Icône de compte, ajustez selon les icônes disponibles ou utilisez une image personnalisée si nécessaire
                Column(
                  mainAxisSize: MainAxisSize
                      .min, // Utiliser 'min' pour que la colonne prenne la place juste nécessaire pour ses enfants.
                  mainAxisAlignment: MainAxisAlignment
                      .center, // Centrer le contenu verticalement.
                  crossAxisAlignment: CrossAxisAlignment
                      .center, // Centrer le contenu horizontalement.
                  children: <Widget>[
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => Paramaitre()));
                      },
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: screenHeight * 0.01,
                          right: screenWidth * 0.01,
                        ),
                        child: Icon(
                          Icons.account_circle,
                          size: 25,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => Paramaitre()));
                      },
                      child: Padding(
                        padding: EdgeInsets.only(
                            right: screenWidth * 0.01,
                            bottom: screenHeight * 0.01),
                        child: Text(
                          'Compte', // Le texte à afficher sous l'icône.
                          style: TextStyle(
                            color: Colors.white, // La couleur du texte.
                            fontSize: 10.0, // La taille du texte.
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.all(10.0),
              decoration: BoxDecoration(
                color:
                    Colors.pink, // La couleur de fond de la barre de recherche
                borderRadius: BorderRadius.circular(
                    30.0), // Les coins arrondis de la barre
              ),
              /*child: Row(
                children: [
                  TextField(
                decoration: InputDecoration(
                  hintText:
                      'Search', // Le texte d'indice dans la barre de recherche
                  hintStyle: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                    border: InputBorder.none, // Supprime la bordure de TextField
                  contentPadding:
                      EdgeInsets.all(5), // Ajustez le padding si nécessaire
                ),
                style: TextStyle(
                  color: Colors.white, // La couleur du texte saisie
                ),
                cursorColor: Colors.white, // La couleur du curseur
              ),
              SizedBox(height:20),
                     Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.search,
                          color: Color.fromRGBO(5, 21, 44, 1),
                          size:
                              30.0), // L'icône de recherche avec la couleur adaptée
                     ),
                ],
              ),*/
              child: Padding(
                padding: const EdgeInsets.all(1),
                child: TextField(
                  controller: _SearchController,
                  decoration: InputDecoration(
                    hintText:
                        'Search', // Le texte d'indice dans la barre de recherche
                    hintStyle: const TextStyle(
                      fontSize: 13,
                      color: Colors.white,
                    ),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(5),
                      child: InkWell(
                        onTap: () async {
                          await Provider.of<Product>(listen: false, context)
                              .getProductswithsearch(
                                  Type, _SearchController.text);
                          Provider.of<CategorieModel>(listen: false, context)
                              .updatecategorietofalse();
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            color:
                                Colors.white, // Couleur de fond pour le cercle
                            shape: BoxShape
                                .circle, // Forme circulaire pour le conteneur de l'icône
                          ),

                          child: const Icon(Icons.search,
                              color: Color.fromRGBO(5, 21, 44, 1),
                              size:
                                  25.0), // L'icône de recherche avec la couleur adaptée
                        ),
                      ),
                    ),
                    border:
                        InputBorder.none, // Supprime la bordure de TextField
                    contentPadding: const EdgeInsets.all(
                        5), // Ajustez le padding si nécessaire
                  ),
                  style: const TextStyle(
                    color: Colors.white, // La couleur du texte saisie
                  ),
                  cursorColor: Colors.white, // La couleur du curseur
                ),
              ),
            ),
            Container(
              height: screenHeight * 0.13,
              child: Consumer<CategorieModel>(
                builder: (context, value, child) {
                  return ListView.builder(
                    itemCount: value.Categorieiglan.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return CategoriesB(
                        ImageURL: value.Categorieiglan[index][1],
                        Name: value.Categorieiglan[index][0],
                        hasborder: value.Categorieiglan[index][2],
                        Type: Type,
                      );
                    },
                  );
                },
              ),
            ),
            //  SizedBox(height: screenHeight*0.008,),
            categorie_element(),
            SizedBox(height: screenHeight * 0.019),
            Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                color: Colors.blue,
              ),
              // height: screenHeight,
              width: screenWidth,
              child: Column(
                children: [
                  const Text(
                    "Search result",
                    style: TextStyle(
                      fontFamily: "WindPower",
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                  Consumer<Product>(
                    builder: (context, value, child) {
                      return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: value.Products.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2, childAspectRatio: 1 / 1.3),
                          itemBuilder: (contex, index) {
                            return carelement(
                                context,
                                value.Products[index]['Image_Url'],
                                value.Products[index]['Name'],
                                value.Products[index]['Price'].toString(),
                                index);
                          });
                    },
                  ),
                  SizedBox(
                    height: screenHeight * 0.3,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget carelement(BuildContext context, String ImageUrl, String Name,
      String Price, int index) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Consumer<UserModel>(
      builder: (context, value2, child) {
        return Padding(
          padding: EdgeInsets.only(
              top: screenHeight * 0.015,
              left: screenWidth * 0.015,
              right: screenWidth * 0.015,
              bottom: screenHeight * 0.015),
          child: Container(
            // ignore: sort_child_properties_last
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => DetailPage(indexoftableprod: index)));
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3.0),
                    child: Container(
                      height: screenHeight * 0.17,
                      width: screenWidth * 0.45,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            image: CachedNetworkImageProvider(
                              'http://172.201.175.224:3000/images/$ImageUrl',
                            ),
                            fit: BoxFit.cover),
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(35),
                            topRight: Radius.circular(35)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 0),
                    child: Text(
                      Name,
                      style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Text(
                          '$Price\$ ',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                      FutureBuilder<bool>(
                        future: Provider.of<Product>(context, listen: false)
                            .checkIfInCart(index, value2.UserID),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            // Optionally, return a placeholder widget while waiting
                            return CircularProgressIndicator();
                          }

                          bool isInCart = snapshot.data ?? false;
                          return InkWell(
                            onTap: () {
                              if (!isInCart) {
                                Provider.of<Product>(context, listen: false).addElementToCart(
                                    index, value2.UserID, context);
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(right: 15.0),
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color:
                                        isInCart ? Colors.green : Colors.pink,
                                  ),
                                  child: Icon(
                                    isInCart ? Icons.check : Icons.add,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      )
                    ],
                  ),
                ],
              ),
            ),
            width: screenWidth * 0.45, // Largeur de l'image
            height: screenHeight * 0.25,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(40),
            ),
          ),
        );
      },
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
          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
          child: _image == null
              ? Icon(Icons.camera_alt, size: 60)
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

  Widget categorie_element() {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        // Centrer les éléments dans la Row
        children: <Widget>[
          // Bouton CARS
          GestureDetector(
            onTap: () async {
              Type = "cars";
              await Provider.of<Product>(listen: false, context)
                  .getProducts(Type);
              setState(() {
                selectedIndex = 0;
              });
            },
            child: Padding(
              padding: EdgeInsets.only(left: screenWidth * 0.04),
              child: Container(
                height: screenHeight * 0.05,
                width: screenWidth * 0.45,
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: selectedIndex == 0 ? Colors.blue : Colors.transparent,
                  border: Border.all(
                    color: selectedIndex == 0 ? Colors.blue : Colors.white,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(50.0),
                ),
                child: Row(
                  children: <Widget>[
                    Container(
                      height: screenHeight * 0.09,
                      width: screenWidth * 0.09,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.directions_car,
                          size: 26,
                          color: selectedIndex == 0
                              ? Color.fromRGBO(5, 21, 44, 1)
                              : Color.fromRGBO(5, 21, 44, 1)),
                    ),
                    SizedBox(width: screenWidth * 0.05),
                    Text(
                      'CARS',
                      style: TextStyle(
                        fontFamily: "WindPower",
                        fontSize: 20,
                        color: selectedIndex == 0 ? Colors.white : Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bouton PARTS
          GestureDetector(
            onTap: () async {
              Type = "parts";
              await Provider.of<Product>(listen: false, context)
                  .getProducts(Type);
              setState(() {
                selectedIndex = 1;
              });
            },
            child: Padding(
              padding: EdgeInsets.only(right: screenWidth * 0.04),
              child: Container(
                padding: EdgeInsets.all(5),
                height: screenHeight * 0.05,
                width: screenWidth * 0.45,
                decoration: BoxDecoration(
                    color:
                        selectedIndex == 1 ? Colors.blue : Colors.transparent,
                    borderRadius: BorderRadius.circular(50.0),
                    border: Border.all(
                      color: selectedIndex == 1 ? Colors.blue : Colors.white,
                      width: 1.0,
                    )),
                child: Row(
                  children: <Widget>[
                    Container(
                      height: screenHeight * 0.09,
                      width: screenWidth * 0.09,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.build,
                          size: 25,
                          color: selectedIndex == 0
                              ? Color.fromRGBO(5, 21, 44, 1)
                              : Color.fromRGBO(5, 21, 44, 1)),
                    ),
                    SizedBox(width: screenWidth * 0.05),
                    Text(
                      'PARTS',
                      style: TextStyle(
                        fontFamily: "WindPower",
                        fontSize: 20,
                        color: selectedIndex == 0 ? Colors.white : Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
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
