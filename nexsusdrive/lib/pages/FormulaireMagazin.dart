import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:nexsusdrive/pages/lesmagasin.dart';
import 'package:provider/provider.dart';

class FormulaireMagazin extends StatefulWidget {
  const FormulaireMagazin({super.key});

  @override
  State<FormulaireMagazin> createState() => _Sign_UpState();
}

class _Sign_UpState extends State<FormulaireMagazin> {
  @override
  bool _isHidden = true;
  final _NameController = TextEditingController();
  final _CouponCodeController = TextEditingController();
  final _CouponReductionController = TextEditingController();

  void _toggleVisibility() {
    setState(() {
      _isHidden = !_isHidden;
    });
  }

  Icon changeicon() {
    if (_isHidden) {
      return Icon(Icons.remove_red_eye);
    } else {
      return Icon(Icons.no_encryption_gmailerrorred);
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenH = MediaQuery.of(context).size.height;
    double screenW = MediaQuery.of(context).size.width;

    final _UserEmailController = TextEditingController();
    final _PasswordController = TextEditingController();
    final _ConfirmPasswordController = TextEditingController();
    String? _selectedValue = 'client';
    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      body: Container(
        child: Column(children: [
          const SizedBox(
            height: 60,
          ),

          Padding(
            padding: EdgeInsets.only(
              left: screenW * 0.170,
              bottom: screenH * 0.03,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Ajouter Magazin",
                  style: TextStyle(
                      fontFamily: 'WindPower',
                      color: Colors.pink,
                      fontSize: screenW * 0.07,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: 75,
              child: TextField(
                maxLength: 10,
                controller: _NameController,
                decoration: InputDecoration(
                  counterStyle: const TextStyle(
                    color: Color.fromARGB(
                        255, 183, 0, 255), // Set color of the counter text
                    fontSize: 12.0, // Set font size of the counter text
                    fontWeight:
                        FontWeight.bold, // Set font weight of the counter text
                    // you can add other TextStyle properties as needed
                  ),
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Nom Magazin',
                  labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 92, 92, 92),
                      fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  suffixIcon: const Icon(
                    Icons.shopping_bag, // Change this to the icon you want
                    color: Color.fromARGB(255, 65, 65, 65),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: 75,
              child: TextField(
                maxLength: 5,
                controller: _CouponCodeController,
                decoration: InputDecoration(
                  counterStyle: const TextStyle(
                    color: Color.fromARGB(
                        255, 183, 0, 255), // Set color of the counter text
                    fontSize: 12.0, // Set font size of the counter text
                    fontWeight:
                        FontWeight.bold, // Set font weight of the counter text
                    // you can add other TextStyle properties as needed
                  ),
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Code de Reduction',
                  labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 92, 92, 92),
                      fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  suffixIcon: const Icon(
                    Icons.add_circle_outline_sharp, // Change this to the icon you want
                    color: Color.fromARGB(255, 65, 65, 65),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: 75,
              child: TextField(
                maxLength: 3,
                controller: _CouponReductionController,
                decoration: InputDecoration(
                  counterStyle: const TextStyle(
                    color: Color.fromARGB(
                        255, 183, 0, 255), // Set color of the counter text
                    fontSize: 12.0, // Set font size of the counter text
                    fontWeight:
                        FontWeight.bold, // Set font weight of the counter text
                    // you can add other TextStyle properties as needed
                  ),
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Reduction',
                  labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 92, 92, 92),
                      fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  suffixIcon: const Icon(
                    Icons.percent_rounded, // Change this to the icon you want
                    color: Color.fromARGB(255, 65, 65, 65),
                  ),
                ),
              ),
            ),
          ),
          Spacer(),
          Consumer<UserModel>(
            builder: (context, value, child) {
              return Padding(
                padding: EdgeInsets.only(
                    left: 15.0, top: screenW * 0.8, right: 15.0),
                child: ElevatedButton(
                  onPressed: () async {
                    if (_NameController.text.isEmpty ||
                        _CouponCodeController.text.length > 5) {
                      await ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Please fill all fields correctly.'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } else {
                      await Provider.of<MagazinModel>(context, listen: false)
                          .ajoutermagazin(
                              value.magid,
                              _NameController.text,
                              _CouponCodeController.text.isEmpty
                                  ? null
                                  : _CouponCodeController.text,
                              _CouponReductionController.text.isEmpty
                                  ? null
                                  : int.tryParse(
                                      _CouponReductionController.text),
                              context);
                      Navigator.of(context).pop();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    primary: const Color.fromARGB(255, 0, 86, 157),
                    shadowColor: Color.fromARGB(255, 0, 30, 55),
                    textStyle: TextStyle(color: Colors.white),
                    minimumSize:
                        Size(400, 50), // Width and Height of the button
                    padding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: const Text(
                    "Confirmer",
                    style: TextStyle(
                      fontFamily: 'WindPower',
                      fontSize: 20, // Choose your font size
                      fontWeight: FontWeight.bold, // Choose your font weight
                      color: Colors.white, // Choose your text color
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(
            height: 30,
          ),
          // const Padding(
          //   padding: EdgeInsets.only(left: 19.0, bottom: 20.0, right: 19.0),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
          //       Text(
          //         "dont have an account ?",
          //         style: TextStyle(
          //             color: Color.fromARGB(255, 0, 52, 95),
          //             fontSize: 20.0,
          //             fontWeight: FontWeight.normal),
          //       ),
          //       SizedBox(width: 10,),
          //       Text(
          //         "Sing UP",
          //         style: TextStyle(
          //             color: Color.fromARGB(255, 95, 0, 0),
          //             fontSize: 20.0,
          //             fontWeight: FontWeight.normal),
          //       )
          //     ],
          //   ),
          // ),
        ]),
      ),
    );
  }
}
