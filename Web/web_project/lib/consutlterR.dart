import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:web_project/Models/Models.dart';
import 'header.dart';

class Reclamation {
  final String id;
  final String sujet;
  final String description;
  final DateTime date;
  final String nomUtilisateur;
  final String emailUtilisateur;
  Reclamation({
    required this.id,
    required this.sujet,
    required this.description,
    required this.date,
    required this.nomUtilisateur,
    required this.emailUtilisateur,
  });
}

class ConsulterR extends StatefulWidget {
  const ConsulterR({super.key});

  @override
  State<ConsulterR> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ConsulterR> {

  @override
  Widget build(BuildContext context) {
    Provider.of<UserModel>(listen: false, context).getReclamations();
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    Widget buildReclamationsList() {
      return Consumer<UserModel>(
        builder: (context, value, child) {
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(), //
            itemCount: value.Reclamation.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                elevation: 5,
                margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                child: ListTile(
                  title: Text(value.Reclamation[index]['username']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(value.Reclamation[index]['Reclamations']),
                      SizedBox(height: 5),
                      Text(value.Reclamation[index]['email'],
                          style:
                              TextStyle(color: Colors.grey[600], fontSize: 12)),
                    ],
                  ),
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    child: Text(value.Reclamation[index]['username'][0]),
                  ),
                  onTap: () {},
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      );
    }

    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      body: Row(
        children: [
          Expanded(
              child: Padding(
            padding: EdgeInsets.all(60),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 20.0,
                  ),
                  buildReclamationsList(),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
