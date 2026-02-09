import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:nexsusdrive/pages/FormulaireModifer.dart';
import 'package:nexsusdrive/pages/Parametreform.dart';
import 'package:nexsusdrive/pages/formulaireproduit.dart';
import 'package:nexsusdrive/pages/login.dart';
import 'package:provider/provider.dart';

class Magasiner extends StatefulWidget {
  String Stokname;
  int idmagazin;
  int index1;
  Magasiner(
      {super.key,
      required this.Stokname,
      required this.idmagazin,
      required this.index1});

  @override
  State<Magasiner> createState() => _MagasinerState();
}



class _MagasinerState extends State<Magasiner> {
void initState() {
    super.initState();
    print("we are rebuilding the widjet");
    Provider.of<MagazinModel>(listen: false, context)
        .getlesproduitmagazin(widget.index1);
  }
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => formulairepro(
                      idmgazin: widget.idmagazin,
                      index: widget.index1,
                    )));
          },
          child: Icon(
            Icons.add,
            size: 35,
            color: Colors.white,
          ),
          shape: CircleBorder(),
          backgroundColor: Colors.pink,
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
                child: Text(
                  widget.Stokname,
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
                      child: InkWell(
                        onTap: () {
                          
                    Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const ParamaitreforM()));
                        },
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
        body: Column(
          children: [
            Expanded(
              child: Consumer<MagazinModel>(
                builder: (context, value, child) {
                  return ListView.builder(
                      itemCount: value.lesProduit.length,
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
                                  value.lesProduit[index]['Image_Url'],
                                  value.lesProduit[index]['Name'],
                                  value.lesProduit[index]['Price'],
                                  value.lesProduit[index]['QTE'],
                                  value.lesProduit[index]['ID_stock'],
                                  context,
                                  value.lesProduit[index]['ID_Produit'])),
                        );
                      });
                },
              ),
            ),
          ],
        ));
  }

  Widget panier(double screenH, double screenW, String ImageUrl, String Name,
      int Price, int QTE, int ID_Stock, BuildContext context, int ID_Produit) {
    return Card(
      child: Row(
        children: [
          Image.network("http://172.201.175.224:3000/images/$ImageUrl",
              width: screenW * 0.3, height: screenH * 0.4),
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
                    fontSize: screenH * 0.019,
                    color: Colors.pink,
                  ),
                ),
                Spacer(),
                Text(
                  "Amount : ${QTE.toString()}",
                  style: TextStyle(
                    fontFamily: "WindPower",
                    fontSize: screenH * 0.019,
                    color: Colors.blue,
                  ),
                ),
                // ... autres éléments textuels ou widgets
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => formulairemod(
                              ID_stock: ID_Stock,
                              index: widget.index1,
                              ID_Prod: ID_Produit,
                              Name: Name,
                              Prix: Price,
                              QTE: QTE,
                              imageUrl: ImageUrl,
                            )));
                  },
                  icon: Icon(
                    Icons.edit,
                    size: screenH * 0.033,
                    color: Colors.pink,
                  )),
              Spacer(),
              IconButton(
                onPressed: () {
                  Provider.of<MagazinModel>(listen: false, context)
                      .supprimerStock(ID_Stock, context);
                },
                icon: Icon(
                  Icons.delete,
                  size: screenH * 0.033,
                  color: Colors.red,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
