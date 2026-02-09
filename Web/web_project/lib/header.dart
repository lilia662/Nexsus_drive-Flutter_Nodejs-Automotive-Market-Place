import 'package:flutter/material.dart';
class CustomHeader extends StatelessWidget {

  final String avatarImagePath;

  CustomHeader({ required this.avatarImagePath});

  @override
  Widget build(BuildContext context) {
    return
       Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            icon: Icon(Icons.menu, color: Colors.white),
          ),
          CircleAvatar(
            backgroundImage: AssetImage(avatarImagePath),
          ),
        ],
      );
    
  }
}