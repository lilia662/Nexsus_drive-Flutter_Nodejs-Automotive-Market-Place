import 'package:flutter/material.dart';

class Admim extends StatelessWidget {
  const Admim({super.key});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          
          onPressed: () {},
          child: Icon(
            Icons.feedback,
            size: 25,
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
                  'Dashboard',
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
                        //bottom: screenHeight * 0.01
                      ),
                      child: Text(
                        'Admin', // Le texte à afficher sous l'icône.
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
              child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Container(
                          width: screenWidth * 0.9,
                          height: screenHeight * 0.13,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8)),
                          child: panier(screenHeight,
                              screenWidth) /* ListTile(
                            leading: Container(
                              height: screenHeight * 0.1,
                              width: screenWidth * 0.3,
                          
                              child: Image.asset("lib/pages/images/image4.jpeg",
                                  fit: BoxFit.contain),
                            ),
                            title: Text("mazada mx-5 RF"),
                            subtitle: Text('1000\$'),
                            trailing: IconButton(
                              onPressed: () => (context, listen: false),
                              icon: Icon(Icons.cancel),
                            )),*/
                          ),
                    );
                  }),
            ),
          ],
        ),
        );
  }

  Widget panier(double screenH, double screenW) {
    return Card(
      child: Row(
        children: [
          Column(
            children: [
              Padding(
                padding:
                    EdgeInsets.only(top: screenH * 0.009, right: screenW * 0.02),
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 36,
                  backgroundImage: AssetImage("lib/pages/images/image4.jpeg"),
                ),
              ),
              SizedBox(
                height: screenH*0.001,
              ),
              Text(
                "Utilisateur",
                maxLines: 1,
                style: TextStyle(
                  fontSize: screenH * 0.011,
                  color: Color.fromRGBO(5, 21, 44, 1),
                  fontFamily: 'WindPower',
                ),
              ),
            ],
          ),
          SizedBox(
            width: screenW * 0.02,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  "Nom utilisateur",
                  style: TextStyle(
                    fontFamily: "WindPower",
                    fontSize: screenH * 0.020,
                    color: Color.fromRGBO(5, 21, 44, 1),
                  ),
                ),
                Spacer(),
                Text(
                  "E-mail",
                  style: TextStyle(
                    fontFamily: "WindPower",
                    fontSize: screenH * 0.019,
                    color: Colors.pink,
                  ),
                ),
                Spacer(),
                Text(
                  "Password",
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
                  onPressed: () => (),
                  icon: Icon(
                    Icons.edit,
                    size: screenH * 0.033,
                    color: Colors.pink,
                  )),
              Spacer(),
              IconButton(
                onPressed: () => (),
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
