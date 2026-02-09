import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:provider/provider.dart';

class Sign_Up extends StatefulWidget {
  const Sign_Up({super.key});

  @override
  State<Sign_Up> createState() => _Sign_UpState();
}

class _Sign_UpState extends State<Sign_Up> {
  @override
  bool _isHidden = true;
  String? _selectedValue = "Client";
  String type = "Client";
  String Pleasfill = " ";

  final _UserNameController = TextEditingController();
  final _UserEmailController = TextEditingController();
  final _PasswordController = TextEditingController();
  final _ConfirmPasswordController = TextEditingController();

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
    // _UserNameController.text = "hallo";
    // _UserEmailController.text = "test2";
    // _PasswordController.text = "1234";
    // _ConfirmPasswordController.text = "1234";
    double screenH = MediaQuery.of(context).size.height;
    double screenW = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
                'lib/images/stole login.png'), // Replace with your image
            fit: BoxFit.cover, // This will fill the background with the image
          ),
        ),
        child: Column(children: [
          const SizedBox(
            height: 60,
          ),
          const Spacer(flex: 15),
          Padding(
            padding:
                const EdgeInsets.only(left: 19.0, bottom: 20.0, right: 19.0),
            child: Row(
              children: [
                Text(
                  "Let's Get you set UP",
                  style: TextStyle(
                      fontFamily: 'WindPower',
                      color: const Color.fromARGB(255, 0, 52, 95),
                      fontSize: screenW * 0.07,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 15.0, bottom: 20.0, right: 15.0),
            child: Container(
              height: 50,
              child: TextField(
                controller: _UserNameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'User Name',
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
                    Icons.email, // Change this to the icon you want
                    color: Color.fromARGB(255, 65, 65, 65),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 15.0, bottom: 20.0, right: 15.0),
            child: Container(
              height: 50,
              child: TextField(
                controller: _UserEmailController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Email',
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
                    Icons.email, // Change this to the icon you want
                    color: Color.fromARGB(255, 65, 65, 65),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 15.0, bottom: 20.0, right: 15.0),
            child: Container(
              height: screenH * 0.077,
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 224, 224, 224),
                borderRadius: BorderRadius.circular(30.0),
              ),
              padding: EdgeInsets.symmetric(horizontal: 15.0),
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                ),
                value: _selectedValue,
                items: <String>['Client', 'Magaziner']
                    .map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedValue = newValue;
                    print(
                        "the selected value after setstae is $_selectedValue");
                  });
                },
                borderRadius: BorderRadius.circular(30.0),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 15.0, bottom: 20.0, right: 15.0),
            child: Container(
              height: 50,
              child: TextField(
                controller: _PasswordController,
                obscureText: _isHidden,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Password',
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
                  suffixIcon: InkWell(
                      onTap: () {
                        _toggleVisibility();
                      },
                      child: changeicon()),
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(left: 15.0, bottom: 20.0, right: 15.0),
            child: Container(
              height: 50,
              child: TextField(
                controller: _ConfirmPasswordController,
                obscureText: _isHidden,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Repeat Password',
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
                  suffixIcon: InkWell(
                      onTap: () {
                        _toggleVisibility();
                      },
                      child: changeicon()),
                ),
              ),
            ),
          ),
          Spacer(
            flex: 3,
          ),
          Padding(
            padding: EdgeInsets.only(left: 15.0, bottom: 20.0, right: 15.0),
            child: ElevatedButton(
              onPressed: () async {
                bool isfiled = false;
                bool Passwordcorrect = false;
                print(_selectedValue ?? 'No selection');
                if (_UserNameController.text == "" ||
                    _UserNameController.text == "" ||
                    _PasswordController.text == "" ||
                    _ConfirmPasswordController.text == "") {
                  setState(() {
                    isfiled = false;
                    Pleasfill = "Please ya hmar";
                  });

                  print(Pleasfill);
                } else {
                  isfiled = true;
                }
                if (_PasswordController.text ==
                    _ConfirmPasswordController.text) {
                  Passwordcorrect = true;
                } else {
                  setState(() {
                    Pleasfill = "Passwords dont match";
                  });
                  Passwordcorrect = false;
                }
                if (isfiled && Passwordcorrect) {
                  print("3geb");
                  await Provider.of<UserModel>(listen: false, context).adduser(
                      _UserNameController.text,
                      _UserEmailController.text,
                      _PasswordController.text,
                      _selectedValue.toString(),
                      context);
                }
              },
              style: ElevatedButton.styleFrom(
                primary: const Color.fromARGB(255, 0, 86, 157),
                shadowColor: Color.fromARGB(255, 0, 30, 55),
                textStyle: TextStyle(color: Colors.white),
                minimumSize: Size(400, 50), // Width and Height of the button
                padding: EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text(
                "sign UP",
                style: TextStyle(
                  fontFamily: 'WindPower',
                  fontSize: 20, // Choose your font size
                  fontWeight: FontWeight.bold, // Choose your font weight
                  color: Colors.white, // Choose your text color
                ),
              ),
            ),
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
          Text(Pleasfill),
          Spacer(flex: 1),
        ]),
      ),
    );
  }
}
