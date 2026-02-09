import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:nexsusdrive/pages/FormulaireMagazin.dart';
import 'package:nexsusdrive/pages/Parametreform.dart';
import 'package:nexsusdrive/pages/login.dart';
import 'package:nexsusdrive/pages/magasiner.dart';
import 'package:provider/provider.dart';

class lesmagasins extends StatelessWidget {
  const lesmagasins({super.key});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        floatingActionButton: Consumer<UserModel>(
          builder: (context, value, child) {
            Provider.of<MagazinModel>(listen: false, context)
                    .getlesmagazin(value.magid);
            return FloatingActionButton(
              onPressed: () {
                Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const FormulaireMagazin()));
              },
              child: Icon(
                Icons.add,
                size: 35,
                color: Colors.white,
              ),
              shape: CircleBorder(),
              backgroundColor: Colors.pink,
            );
          },
        ),
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(60.0),
            child: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: Padding(
                padding: EdgeInsets.only(
                    top: screenHeight * 0.01,
                    bottom: screenHeight * 0.01,
                    left: screenWidth * 0.02),
                child: InkWell(
                  onTap: () {
                    

                  },
                  child: Text(
                    'Magasinier',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'WindPower',
                      fontSize: 20,
                    ),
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
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => ParamaitreforM()));
                      },
                      child: Padding(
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
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        right: screenWidth * 0.05,
                        //bottom: screenHeight * 0.01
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
        body: Consumer<MagazinModel>(
          builder: (context, value, child) {
            return GridView.builder(
            itemCount: value.Lesmaggazin.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, childAspectRatio: 1 / 0.7),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 7),
                child: magazinelemnt(context, value.Lesmaggazin[index]['PName'], index),
              );
            },
          );
          },
        ));
  }

  Widget magazinelemnt(BuildContext context, String Name,int index) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.only(
          top: screenHeight * 0.001, bottom: screenHeight * 0.01),
      child: Container(
        height: 10,
        width: screenWidth * 0.47,
        decoration: BoxDecoration(
          color: Colors.white, // Couleur de fond gris
          borderRadius: BorderRadius.circular(20.0),
          // Bordures arrondies
        ),
        child: Consumer<MagazinModel>(
          builder: (context, value, child) {
            return InkWell(
            onTap: () async{
              await Provider.of<MagazinModel>(listen: false, context)
                      .getlesproduitmagazin(index);
              Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) =>  Magasiner(Stokname:Name,idmagazin: value.Lesmaggazin[index]['ID_magazin'], index1: index,)));
            },
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    Name,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: Colors.pink,
                      fontFamily: 'WindPower',
                      fontSize: 20,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                      left: screenWidth * 0.29, top: screenHeight * 0.01),
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: InkWell(
                        onTap: () {
                        Provider.of<MagazinModel>(listen: false, context)
                        .supprimermagazin(index, context);
                        },
                        child: Icon(
                          Icons.delete,
                          color: Colors.pink,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
          }, 
        ),
      ),
    );
  }
}
