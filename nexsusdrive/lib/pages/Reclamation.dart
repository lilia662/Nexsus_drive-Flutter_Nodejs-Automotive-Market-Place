import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:provider/provider.dart';

class ComplaintForm extends StatefulWidget {
  const ComplaintForm({super.key});

  @override
  State<ComplaintForm> createState() => _ComplaintFormState();
}

class _ComplaintFormState extends State<ComplaintForm> {
  final _complaintController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenH = MediaQuery.of(context).size.height;
    double screenW = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      body: Container(
        child: Column(children: [
          const SizedBox(
            height: 60,
          ),
          Padding(
            padding: EdgeInsets.only(
                left: screenH * 0.017,
                bottom: screenW * 0.09,
                right: screenH * 0.009),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Complaint",
                    style: TextStyle(
                      fontFamily: 'WindPower',
                      fontSize: screenW * 0.075,
                      color: Colors.pink,
                    ),
                  ),
                ),
                Spacer(),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(
                        top: screenH * 0.01,
                      ),
                      child: Icon(
                        Icons.account_circle,
                        size: 27,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Compte',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 15.0, bottom: screenW * 0.05, right: 15.0),
            child: Container(
              height: 150, // Adjust height as needed
              child: TextField(
                controller: _complaintController,
                maxLength: 100,
                maxLines: null,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 224, 224, 224),
                  labelText: 'Enter your complaint',
                  labelStyle: const TextStyle(
                    color: Color.fromARGB(255, 92, 92, 92),
                    fontWeight: FontWeight.bold,
                  ),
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
                ),
              ),
            ),
          ),
          Spacer(flex: 3),
          Padding(
            padding:
                EdgeInsets.only(left: 15.0, top: screenW * 0.6, right: 15.0),
            child: ElevatedButton(
              onPressed: () async {
                // Handle complaint submission here
                String complaintText = _complaintController.text;
                if (complaintText.isNotEmpty) {
                  Provider.of<UserModel>(context, listen: false).addReclamation(
                      _complaintController.text,
                      Provider.of<UserModel>(context, listen: false).UserID,
                      context);
                  print("Complaint submitted: $complaintText");
                } else {
                  await ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Complaint cannot be empty.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  print("Complaint cannot be empty.");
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
                "Submit",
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
          Spacer(flex: 1),
        ]),
      ),
    );
  }
}
