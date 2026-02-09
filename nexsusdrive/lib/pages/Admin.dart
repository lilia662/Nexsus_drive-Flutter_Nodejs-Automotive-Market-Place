import 'package:flutter/material.dart';

class SiteAdmin extends StatefulWidget {
  const SiteAdmin({super.key});

  @override
  State<SiteAdmin> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<SiteAdmin> {
  @override
  bool isEpanded = false;
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      body: Row(children: [
        NavigationRail(
            extended: isEpanded,
            backgroundColor: Colors.pink.shade400,
            unselectedIconTheme: IconThemeData(color: Colors.white, opacity: 1),
            unselectedLabelTextStyle: TextStyle(
              color: Colors.white,
            ),
            selectedIconTheme: IconThemeData(color: Colors.pink.shade900),
            destinations: [
              NavigationRailDestination(
                  icon: Icon(Icons.home), label: Text("Home")),
              NavigationRailDestination(
                  icon: Icon(Icons.feedback), label: Text("Repports")),
              NavigationRailDestination(
                  icon: Icon(Icons.person), label: Text("Profile")),
              NavigationRailDestination(
                  icon: Icon(Icons.settings), label: Text("Settings")),
            ],
            selectedIndex: 0),
        Expanded(
            child: Padding(
          padding: EdgeInsets.all(60),
          child: Column(
            children: [
              Container(
                height: screenHeight,
                child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top:screenHeight*0.001 ,bottom: screenWidth*1,),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            isEpanded = !isEpanded;
                          });
                        },
                        icon: Icon(Icons.menu),
                        color: Colors.white,
                      ),
                      
                    ),
                    Padding(
                      padding:  EdgeInsets.only(top:screenHeight*0.001 ,bottom: screenWidth*1),
                      child: CircleAvatar(
                        backgroundImage: AssetImage("lib/pages/images/image4.jpeg"),

                      ),
                    ),
                    
                    
                  ],
                ),
                SizedBox(height: 20.0,),
                Column(
                  children: [
                    Flexible(child: Container(
                      height: 20,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Card(
                        child: Row(
                          children: [
                            Column(
                              children: [
                            CircleAvatar(
                               backgroundColor: Colors.white,
                  radius: 20,
                  backgroundImage: AssetImage("lib/pages/images/image4.jpeg"),
                            ),
                            SizedBox(height: 10,),
                              Text(
                "Utilisateur",
                maxLines: 1,
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromRGBO(5, 21, 44, 1),
                  fontFamily: 'WindPower',
                ),
              ),
                              ],

                            ),
                            SizedBox(width: 10,),
                            Expanded(
                              child: Column(
                              children: [
                                Text(
                  "Nom utilisateur",
                  style: TextStyle(
                    fontFamily: "WindPower",
                    fontSize: 20,
                    color: Color.fromRGBO(5, 21, 44, 1),
                  ),
                ),
                Spacer(),
                Text(
                  "E-mail",
                  style: TextStyle(
                    fontFamily: "WindPower",
                    fontSize: 19,
                    color: Colors.pink,
                  ),
                ),
                Spacer(),
                Text(
                  "Password",
                  style: TextStyle(
                    fontFamily: "WindPower",
                    fontSize: 19,
                    color: Colors.blue,
                  ),
                ),
                              ],
                            )
                            ),
                            Column(
            children: [
              IconButton(
                  onPressed: () => (),
                  icon: Icon(
                    Icons.edit,
                    size: 33,
                    color: Colors.pink,
                  )),
              Spacer(),
              IconButton(
                onPressed: () => (),
                icon: Icon(
                  Icons.delete,
                  size: 33,
                  color: Colors.red,
                ),
              ),
            ],
          )
                          ],
                        ),
                      ),
                    ))
                  ],
                )
              ],
            ),
            
          ),
              )
            ],
          ),
        )
        ),
        
      ]),
    );
  }
}