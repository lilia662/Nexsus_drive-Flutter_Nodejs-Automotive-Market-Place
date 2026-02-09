import 'dart:async';

import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:provider/provider.dart';

class CommanderArticle extends StatefulWidget {
  int indexoftableprod;
  CommanderArticle({super.key, required this.indexoftableprod});
  get indexofp => indexoftableprod;

  @override
  State<CommanderArticle> createState() =>
      _Sign_UpState(indexofP: indexoftableprod);
}

class _Sign_UpState extends State<CommanderArticle> {
  @override
  int indexofP;
  bool _isHidden = true;
  String selectedDeliveryMethod = 'Avec laivraison';
  int isLivraison = 1;
  final _AdressController = TextEditingController();
  final _CartcreditController = TextEditingController();
  final _CartPasswordController = TextEditingController();
  final _couponController = TextEditingController();
  String? _selectedValue = 'client';

  _Sign_UpState({required this.indexofP});

  void _toggleVisibility() {
    setState(() {
      _isHidden = !_isHidden;
    });
  }

  double Price = 0.0;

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

    Future<void> checkcooupon() async {
      double newPrice = await Provider.of<Product>(context, listen: false)
          .checkCouponForProduct(
              Provider.of<Product>(context, listen: false).Products[indexofP]
                  ['ID_stock'],
              _couponController.text,
              context);
      setState(() {
        print("we are in set stare");
        Price = newPrice;
      });

      print(Price);
    }

    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      body: Container(
        child: Column(children: [
          const SizedBox(
            height: 60,
          ),
          Padding(
            padding: EdgeInsets.only(
                left: screenH * 0.017,
                bottom: screenW * 0.09,
                right: screenH * 0.009),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Commander",
                    style: TextStyle(
                        fontFamily: 'WindPower',
                        fontSize: screenW * 0.075,
                        color: Colors.pink),
                  ), // Texte "Booked Places" à gauche
                ),
                Spacer(),
                Column(
                  mainAxisSize: MainAxisSize
                      .min, // Utiliser 'min' pour que la colonne prenne la place juste nécessaire pour ses enfants.
                  mainAxisAlignment: MainAxisAlignment
                      .center, // Centrer le contenu verticalement.
                  crossAxisAlignment: CrossAxisAlignment
                      .center, // Centrer le contenu horizontalement.
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(
                        top: screenH * 0.01,
                        //right: screenWidth * 0.05,
                      ),
                      child: Icon(
                        Icons.account_circle,
                        size: 27,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Compte', // Le texte à afficher sous l'icône.
                      style: TextStyle(
                        color: Colors.white,
                        // La couleur du texte.
                        fontSize: 12.0, // La taille du texte.
                      ),
                    ),
                  ],
                ),
              ],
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
                value: selectedDeliveryMethod,
                items: <DropdownMenuItem<String>>[
                  DropdownMenuItem(
                    value: 'Avec laivraison',
                    child: Text('Avec laivraison'),
                  ),
                  DropdownMenuItem(
                    value: 'Avec réception',
                    child: Text('Avec réception'),
                  ),
                ],
                onChanged: (String? newValue) {
                  setState(() {
                    selectedDeliveryMethod = newValue!;
                    isLivraison = (newValue == 'Avec laivraison') ? 1 : 0;
                  });
                },
                borderRadius: BorderRadius.circular(30.0),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: 50,
              child: TextField(
                controller: _AdressController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Adresse',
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
                controller: _CartcreditController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Carte de crédit',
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
                controller: _CartPasswordController,
                obscureText: _isHidden,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Mot de passe de la carte',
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
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: 50,
              child: TextField(
                controller: _couponController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Code de reduction (optional)',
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
                      child: InkWell(
                          onTap: ()  {
                             checkcooupon();
                            print("this is after the fucntion $Price");
                          },
                          child: const Icon(Icons.percent))),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Price to PAY: \$", // Static text
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  Price > 0
                      ? Price.toString()
                      : Provider.of<Product>(context, listen: false)
                          .Products[indexofP]['Price']
                          .toString(),
                  style: TextStyle(
                    color: Colors.yellow,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Spacer(
            flex: 3,
          ),
          Padding(
            padding:
                EdgeInsets.only(left: 15.0, top: screenW * 0.4, right: 15.0),
            child: ElevatedButton(
              onPressed: () {
                Provider.of<Product>(context, listen: false).commanderArticle(
                    Provider.of<UserModel>(context, listen: false).UserID,
                    Provider.of<Product>(context, listen: false)
                        .Products[indexofP]['ID_stock'],
                    isLivraison,
                    _AdressController.text,
                    _CartcreditController.text,
                    _CartPasswordController.text,
                    _couponController.text,
                    context);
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
            height: 30,
          ),
          Spacer(flex: 1),
        ]),
      ),
    );
  }
}
