import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:provider/provider.dart';

class CategoriesB extends StatelessWidget {
  CategoriesB(
      {super.key,
      required this.ImageURL,
      required this.Name,
      required this.hasborder,
      required this.Type});
  String ImageURL;
  String Name;
  bool hasborder;
  String Type;

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.only(top: screenHeight * 0.002, left: 9.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          GestureDetector(
            onTap: () {
              Provider.of<CategorieModel>(listen: false, context)
                  .updatecategorie(Name);
              Provider.of<Product>(listen: false, context)
                  .getProductswithbrand(Type, Name);
            },
            child: Container(
              height: screenHeight * 0.085,
              width: screenWidth * 0.135,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: hasborder
                    ? Border.all(
                        color: Colors.blue, // The color of the border
                        width: 3.0, // The width of the border
                      )
                    : null,
              ),
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Container(
                  height: screenHeight * 0.09,
                  width: screenWidth * 0.09,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    //borderRadius: BorderRadius.all(Radius.circular(50)),
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(ImageURL),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ),

          //  ,SizedBox(height: screenHeight*0.000006),
          Text(
            Name,
            style: TextStyle(
              fontFamily: "WindPower",
              fontSize: 10,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
