import 'dart:async';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:web_project/consutlterR.dart';
import 'package:web_project/login.dart';
import 'package:web_project/screendash.dart';

class UserModel extends ChangeNotifier {
  final FlutterSecureStorage _storage = FlutterSecureStorage();
  String _Token = "";
  String _Username = "";
  final Url = "http://172.201.175.224:3000/User/login";
  List _favPlaces = [];
  List get favPlaces => _favPlaces;
  String _Type = "";
  int _mag_id = 0;
  int _userID = 0;
  List _Users = [];
  List _inactiveUsers = [];
  List _Reclamation = [];

  get token => _Token;
  get Username => _Username;
  get Type => _Type;
  get magid => _mag_id;
  get UserID => _userID;
  get users => _Users;
  get inactiveusers => _inactiveUsers;
  get Reclamation => _Reclamation;

  Dio dio = new Dio();

  Future<void> getUsers() async {
    try {
      var response = await dio.get('http://172.201.175.224:3000/User/users');
      _Users = response.data['users'];
      print(_Users);
      notifyListeners();
    } catch (e) {
      print(e);
      notifyListeners();
    }
  }

  Future<void> getInactiveUsers() async {
    try {
      var response =
          await dio.get('http://172.201.175.224:3000/User/usersnotactive');
      _inactiveUsers = response.data['users'];
      print(_inactiveUsers);
      notifyListeners();
    } catch (e) {
      print(e);
      notifyListeners();
    }
  }

  Future<void> activateUser(int id) async {
    try {
      var response =
          await dio.put('http://172.201.175.224:3000/User/activateUser/$id');
      print('Response: ${response.data}');
      getInactiveUsers();
      notifyListeners();
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> deleteUser(int id) async {
    try {
      var response =
          await dio.delete('http://172.201.175.224:3000/User/deleteUser/$id');
      print('Response: ${response.data}');
      getInactiveUsers();
      getUsers();
      notifyListeners();
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> getReclamations() async {
    Dio dio = Dio();

    try {
      var res = await dio.get('http://172.201.175.224:3000/User/getReclamations');
      if (res.statusCode == 200) {
        print(res.data);
        _Reclamation = res.data;
        notifyListeners();
      } else {
        throw Exception('Failed to load reclamations');
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<bool> Login(
      String email, String password, BuildContext context) async {
    Dio dio = Dio();

    try {
      final response = await dio
          .post(Url, data: {'User_email': email, 'User_Password': password});
      if (response.statusCode == 200) {
        print(response.data);
        print("the token is ${response.data['token']}");
        _Token = response.data['token'];
        _Username = response.data['username'];
        _userID = response.data['userid'];
        _Type = response.data['Type'];
        print(_Type);

        if (_Type == "Admin") {
          Future.microtask(() {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const screendash()),
              (Route<dynamic> route) => false,
            );
          });
          await ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Welcome back $Username'),
              duration: Duration(seconds: 2),
            ),
          );
        } else {
          await ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Yo this is not an admin'),
              duration: Duration(seconds: 2),
            ),
          );
        }

        print("the user id that loged in is ${response.data['userid']}");
        _userID = response.data['userid'];
        print("the token is $_Token");
        await _storage.write(key: 'token', value: _Token);
        return true;
      } else {
        await ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.data['password']),
            duration: Duration(seconds: 2),
          ),
        );
        return false;
      }
    } catch (e) {
      print(e.toString());
      return false;
    }
  }

Future<bool> updateUser(
    int id, String username, String email, String password, BuildContext context) async {
  Dio dio = Dio();
  String url = 'http://172.201.175.224:3000/User/updateUser'; // Replace with your backend URL

  try {
    final response = await dio.put(
      url,
      data: {
        'ID_U': id,
        'username': username,
        'email': email,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      print(response.data);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('User updated successfully'),
          duration: Duration(seconds: 2),
        ),
      );
      return true;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update user: ${response.data['message']}'),
          duration: Duration(seconds: 2),
        ),
      );
      return false;
    }
  } catch (e) {
    print(e.toString());
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error: ${e.toString()}'),
        duration: Duration(seconds: 2),
      ),
    );
    return false;
  }
}

  void setToken(String token) {
    _Token = token;
    notifyListeners();
  }

  void loadtoken() async {
    String? storedToken = await _storage.read(key: 'token');
    if (storedToken != null) {
      _Token = storedToken;
      notifyListeners();
    }
  }

  Future<void> adduser(String name, String Email, String Password, String type,
      BuildContext context) async {
    Dio dio = Dio();
    dio.options.connectTimeout = Duration(
        milliseconds: 500); // 5000 milliseconds, or 5 seconds for the timeout
    dio.options.receiveTimeout = Duration(milliseconds: 500);
    try {
      print("we are sending $name and $Email, annd $Password and $type");
      var res = await dio.post('http://172.201.175.224:3000/User/register',
          data: {
            'User_name': name,
            'Type': type,
            'Email': Email,
            'Password': Password
          });
      print("the response is ${res.data}");
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('User added successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
      // Navigator.of(context)
      //     .push(MaterialPageRoute(builder: (_) => const Login_Screen()));
      print(res.data);
    } catch (e) {
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('User not added successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
      print(e.toString());
    }
  }

  Future<bool> loginwithtoken(BuildContext context) async {
    String? storedToken = await _storage.read(key: 'token');

    if (storedToken == null) {
      print("the token is null");
      return false;
    } else {
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('We are trying with token'),
          duration: Duration(seconds: 2),
        ),
      );
      print("the tokeen is $storedToken");
      Dio dio = Dio();
      try {
        var res = await dio.post('http://172.201.175.224:3000/User/validateToken',
            data: {'token': storedToken});
        print("the username after token is " + res.data['username']);
        _Username = res.data['username'];
        _userID = res.data['userid'];
        print(res.data['Type']);
        if (res.data['Type'] == "Magaziner") {
          print(res.data['id_magaziner']);
          _mag_id = res.data['id_magaziner'];

          // Navigator.of(context).pushReplacement(
          //     MaterialPageRoute(builder: (_) => lesmagasins()));
        } else {
          // Navigator.of(context)
          //     .pushReplacement(MaterialPageRoute(builder: (_) => homepage()));
        }

        return true;
      } catch (e) {
        print("the error in here login with token $e");
        return false;
      }
    }
  }

  
  Future<bool> updatePassword(
      String oldPassword, String newPassword, BuildContext context) async {
    Dio dio = Dio();
    try {
      final response = await dio.post(
        "http://192.168.138.137:3000/getusers/updatePassword",
        data: {
          'userName': _Username,
          'oldPassword': oldPassword,
          'newPassword': newPassword,
        },
      );

      if (response.statusCode == 200) {
        await ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Password updated successfully"'),
            duration: Duration(seconds: 2),
          ),
        );
        // Success
        print("Password updated successfully");
        return true;
      } else if (response.statusCode == 201) {
        await ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('invalid old password'),
            duration: Duration(seconds: 2),
          ),
        );
        // Handle error response
        print("Failed to update password: ${response.data}");
        return false;
      } else {
        return false;
      }
    } catch (e) {
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('connection error'),
          duration: Duration(seconds: 2),
        ),
      );
      // Handle exception
      print("Error occurred: $e");
      return false;
    }
  }

  Future<void> logout(BuildContext context) async {
    await _storage.delete(key: 'token');
    _Token = '';

    notifyListeners();
  }

  String getusername() {
    return _Username;
  }

  void setUsername(String username) {
    _Username = username;
    notifyListeners();
  }
}
