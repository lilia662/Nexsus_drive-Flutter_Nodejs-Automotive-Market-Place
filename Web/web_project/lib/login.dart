import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:web_project/Models/Models.dart';

class Login_Screen extends StatefulWidget {
  const Login_Screen({super.key});

  @override
  State<Login_Screen> createState() => _Login_ScreenState();
}

class _Login_ScreenState extends State<Login_Screen> {
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _focusNode = FocusNode();
  bool _isHidden = true;
  final _UserNameController = TextEditingController();
  final _UserEmailController = TextEditingController();
  final _PasswordController = TextEditingController();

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

  void _login(BuildContext context) async {
    await Provider.of<UserModel>(context, listen: false).Login(
      _UserEmailController.text,
      _PasswordController.text,
      context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(),
        child: Column(children: [
          const SizedBox(
            height: 60,
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.only(left: 410.0, bottom: 20.0, right: 19.0),
            child: Row(
              children: [
                Text(
                  "Welcome Back",
                  style: TextStyle(
                      fontFamily: 'WindPower',
                      color: Color.fromARGB(255, 0, 52, 95),
                      fontSize: 40.0,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 400.0, bottom: 20.0, right: 400.0),
            child: Container(
              height: 50,
              child: TextFormField(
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
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_passwordFocusNode);
                },
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 400.0, bottom: 20.0, right: 400.0),
            child: Container(
              height: 50,
              child: TextFormField(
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
                focusNode: _passwordFocusNode,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _login(context),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 15.0, bottom: 20.0, right: 15.0),
            child: ElevatedButton(
              onPressed: () async{
                await Provider.of<UserModel>(context, listen: false).Login(
      _UserEmailController.text,
      _PasswordController.text,
      context,
    );
              },
              style: ElevatedButton.styleFrom(
                primary: const Color.fromARGB(255, 0, 86, 157),
                shadowColor: Color.fromARGB(255, 0, 30, 55),
                textStyle: TextStyle(color: Colors.white),
                minimumSize: Size(400, 50), // Width and Height of the button
                padding: EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text(
                "sign In",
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
          Padding(
            
            padding: const EdgeInsets.only(left: 19.0, bottom: 20.0, right: 19.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Only Admins are allowed here",
                  style: TextStyle(
                      color: Color.fromARGB(255, 0, 52, 95),
                      fontSize: 20.0,
                      fontWeight: FontWeight.normal),
                ),
                const SizedBox(
                  width: 10,
                ),
                InkWell(
                  onTap: () {},
                  child: const Text(
                    "BE CARFUL",
                    style: TextStyle(
                        fontFamily: 'WindPower',
                        color: Color.fromARGB(255, 95, 0, 0),
                        fontSize: 20.0,
                        fontWeight: FontWeight.normal),
                  ),
                )
              ],
            ),
          ),
          Spacer(),
        ]),
      ),
    );
  }
}