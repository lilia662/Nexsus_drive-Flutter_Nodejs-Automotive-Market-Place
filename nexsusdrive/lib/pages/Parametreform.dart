import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:nexsusdrive/pages/Formulairecompte%20(1).dart';
import 'package:nexsusdrive/pages/Reclamation.dart';
import 'package:nexsusdrive/pages/Shippedorders.dart';
import 'package:nexsusdrive/pages/frmlcnfrmLvrs.dart';
import 'package:nexsusdrive/pages/frmlcnfrmRece.dart';
import 'package:nexsusdrive/pages/login.dart';
import 'package:nexsusdrive/pages/shippedordersMag.dart';
import 'package:provider/provider.dart';


class ParamaitreforM extends StatelessWidget {
  const  ParamaitreforM({super.key});
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
       appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Padding(
          padding:  EdgeInsets.only(top:screenHeight*0.01),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Compte",
                
                style: TextStyle(
                   fontFamily: 'WindPower',
                  fontSize: screenWidth*0.085,
                color: Colors.pink
                ),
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
                          top: screenHeight * 0.01,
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
      ),
       body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding:  EdgeInsets.only(top:screenHeight*0.03),
              child: ListTile(
              
                title: Text(
                  'Modifie Compte',
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                     fontFamily: 'WindPower',
                     

                  ),
                ),
                trailing: Icon(Icons.person, color: Colors.white,size: 30,), // Icône d'utilisateur à droite
                onTap: () {
                  Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (_) => Formulairecompte()));
                },
              ),
            ),
            Padding(
              padding:  EdgeInsets.only(top:screenHeight*0.01),
              child: ListTile(              
                title: Text(
                  'Have a Compliant ?',
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                     fontFamily: 'WindPower',
                  ),
                ),
                trailing: Icon(Icons.error, color: Colors.white,size: 30,), // Icône d'utilisateur à droite
                onTap: () {
                  Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => ComplaintForm()));
                },
              ),
            ),
            Padding(
              padding:  EdgeInsets.only(top:screenHeight*0.01),
              child: ListTile(              
                title: Text(
                  'Check your orders?',
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                     fontFamily: 'WindPower',
                  ),
                ),
                trailing: Icon(Icons.shopping_bag_outlined, color: Colors.white,size: 30,), // Icône d'utilisateur à droite
                onTap: () {
                  Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => ShiipedForM()));
                },
              ),
            ),
            
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  primary: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(29.0),
                  ),
                  minimumSize: Size(double.infinity, 50), // largeur pleine, hauteur fixe
                ),
                onPressed: () {
                  Provider.of<UserModel>(listen: false, context)
                    .logout();
                    Navigator.of(context)
              .pushReplacement(MaterialPageRoute(builder: (_) => const Login_Screen()));
                  
                },
                child: Text('Log out',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                   fontFamily: 'WindPower',
                ),
                ),
              ),
            ),
          ],
        ),
      ),
      
     
    );
    
  }
}