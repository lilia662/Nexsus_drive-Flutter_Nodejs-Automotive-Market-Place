import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:web_project/Magazinieraccept.dart';
import 'package:web_project/Models/Models.dart';
import 'package:web_project/login.dart';
import 'consutlterR.dart';
import 'dashbordadminsite.dart';
import 'profile.dart';

class screendash extends StatefulWidget {
  const screendash({super.key});

  @override
  State<screendash> createState() => screendash2();
}

class screendash2 extends State<screendash> {
  bool isEpanded = false;

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget content = SizedBox.shrink();
    if (_selectedIndex == 0) {
      content =
          SiteAdmin(); // Assurez-vous que ces widgets n'utilisent pas leur propre Scaffold
    } else if (_selectedIndex == 1) {
      content = Magazinaccept();
    } else if (_selectedIndex == 2) {
      content = ConsulterR();
    } else if (_selectedIndex == 3) {
      content = Profile();
    } else if (_selectedIndex == 4) {
      print("cALLING LOGOUT");
      Future.microtask(() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const Login_Screen()), 
      (Route<dynamic> route) => false,
    );
  });
      Provider.of<UserModel>(listen: false, context).logout(context);
    }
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
          onDestinationSelected: (int index) {
            setState(() {
              _selectedIndex = index; // Mettre à jour l'indice sélectionné
            });
          },
          labelType: NavigationRailLabelType.selected,
          destinations: [
            NavigationRailDestination(
                icon: Icon(Icons.home), label: Text("Home")),
            NavigationRailDestination(
                icon: Icon(Icons.check), label: Text("New Magazin")),
            NavigationRailDestination(
                icon: Icon(Icons.feedback), label: Text("Repports")),
            NavigationRailDestination(
                icon: Icon(Icons.person), label: Text("Profile")),
            NavigationRailDestination(
                icon: Icon(Icons.power_settings_new),
                label: Text("Déconnecter")),
          ],
          selectedIndex: _selectedIndex,
        ),
        VerticalDivider(thickness: 1, width: 1),
        Expanded(
          child: content,
        )
      ]),
    );
  }
}
