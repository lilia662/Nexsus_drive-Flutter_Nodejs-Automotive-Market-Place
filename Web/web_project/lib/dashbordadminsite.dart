import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:web_project/Models/Models.dart';
import 'header.dart';

class SiteAdmin extends StatefulWidget {
  const SiteAdmin({super.key});

  @override
  State<SiteAdmin> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<SiteAdmin> {
  @override
  bool isExpanded = false;
  void initState() {
    super.initState();
    Provider.of<UserModel>(listen: false, context).getUsers();
  }

  @override
  Widget build(BuildContext context) {
    
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    var users = Provider.of<UserModel>(context).users;

    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      body: Row(children: [
        Expanded(
            child: Padding(
          padding: EdgeInsets.all(60),
          child: Consumer<UserModel>(
            builder: (context, value, child) {
              print("the length of the list ${value.users.length}");
              return ListView.builder(
                itemCount: value.users.length,
                itemBuilder: (context, index) {
                  var user = users[index];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(
                          user['username'][0],
                          style: TextStyle(fontSize: 24, color: Colors.white),
                        ),
                      ),
                      title: Text(
                        user['username'],
                        style: TextStyle(
                            fontFamily: "WindPower",
                            fontSize: screenWidth * 0.012,
                            color: Colors.blue.shade500),
                      ),
                      subtitle: Text(
                        user['email'],
                        style: TextStyle(
                            fontSize: screenWidth * 0.010, color: Colors.black),
                      ),
                      trailing: Wrap(
                        spacing: 12, // space between the buttons
                        children: <Widget>[
                          IconButton(
                            icon: Icon(Icons.edit, color: Colors.pink),
                            onPressed: () {
                              // Action to edit the user
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                               Provider.of<UserModel>(listen: false, context)
                                  .deleteUser(Provider.of<UserModel>(
                                          listen: false, context)
                                      .users[index]['ID_U']);
                              // Action to delete the user
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        )),
      ]),
    );
  }
}
