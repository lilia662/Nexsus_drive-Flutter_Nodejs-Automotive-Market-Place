import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:nexsusdrive/pages/frmlcnfrmLvrs.dart';
import 'package:provider/provider.dart';

class Pnaier extends StatelessWidget {
  int UserID;
  Pnaier({super.key, required this.UserID});

  @override
  Widget build(BuildContext context) {
    print("the user id after acsessing the panier is $UserID");
    Provider.of<Product>(context, listen: false).fetchCartProducts(UserID);
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(60.0),
            child: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                ),
              ),
              title: Padding(
                padding: EdgeInsets.only(
                    top: screenHeight * 0.01,
                    bottom: screenHeight * 0.01,
                    left: screenWidth * 0.02),
                child: Text(
                  'Mon Panier',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'WindPower',
                    fontSize: 20,
                  ),
                ),
              ),
              actions: [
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
                        top: screenHeight * 0.01,
                        right: screenWidth * 0.05,
                      ),
                      child: Icon(
                        Icons.account_circle,
                        size: 25,
                        color: Colors.white,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        right: screenWidth * 0.05,
                      ),
                      child: Text(
                        'Compte', // Le texte à afficher sous l'icône.
                        style: TextStyle(
                          color: Colors.white, // La couleur du texte.
                          fontSize: 10.0, // La taille du texte.
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            )),
        backgroundColor: Color.fromRGBO(5, 21, 44, 1),
        body: Column(
          children: [
            Expanded(
              child: Consumer<Product>(
                builder: (context, value, child) {
                  return ListView.builder(
                      itemCount: value.cartProducts.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Container(
                            width: screenWidth * 0.9,
                            height: screenHeight * 0.13,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8)),
                            child: panier(
                                screenHeight,
                                screenWidth,
                                value.cartProducts[index]['Image_Url'],
                                value.cartProducts[index]['Name'],
                                value.cartProducts[index]['Price'],
                                context,
                                index),
                          ),
                        );
                      });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.pink,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Consumer<Product>(
                          builder: (context, value, child) {
                            return Text(
                              "total Price ${Provider.of<Product>(context, listen: false).totalPrice} ",
                              style: TextStyle(
                                color: Colors.green[100],
                                fontFamily: "WindPower",
                              ),
                            );
                          },
                        ),
                        SizedBox(
                          height: 4,
                        ),
                        Text(
                          '\$',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => FormulairecnfrmL()));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue),
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Text(
                              "Pay Now",
                              style: TextStyle(
                                fontFamily: "WindPower",
                                color: Colors.white,
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.white,
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ));
  }

  Widget panier(double screenH, double screenW, String ImageUrl, String Name,
      int Price, BuildContext context, int index) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Card(
      child: Row(
        children: [
          CachedNetworkImage(
            imageUrl: "http://172.201.175.224:3000/images/$ImageUrl",
            placeholder: (context, url) => CircularProgressIndicator(),
            errorWidget: (context, url, error) => Icon(Icons.error),
            width: screenWidth * 0.3,
            height: screenHeight * 0.4,
          ),
          SizedBox(
            width: screenW * 0.02,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  Name,
                  style: TextStyle(
                    fontFamily: "WindPower",
                    fontSize: screenH * 0.020,
                    color: Color.fromRGBO(5, 21, 44, 1),
                  ),
                ),
                Spacer(),
                Text(
                  "${Price.toString()}\$",
                  style: TextStyle(
                    fontFamily: "WindPower",
                    fontSize: screenH * 0.017,
                    color: Colors.pink,
                  ),
                ),
                Spacer(),
                Text(
                  "Shipping fee : 100\$",
                  style: TextStyle(
                    fontFamily: "WindPower",
                    fontSize: screenH * 0.015,
                    color: Color.fromRGBO(29, 70, 128, 1),
                  ),
                ),
                // ... autres éléments textuels ou widgets
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Provider.of<Product>(context, listen: false).deleteCartElement(
                  Provider.of<Product>(context, listen: false)
                      .cartProducts[index]['ID_élement'],
                  context);
            },
            icon: Icon(
              Icons.delete,
              size: screenH * 0.035,
              color: Colors.red,
            ),
          )
        ],
      ),
    );
  }
}
