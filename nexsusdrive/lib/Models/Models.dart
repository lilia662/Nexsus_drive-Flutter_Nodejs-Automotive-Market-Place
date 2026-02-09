import 'dart:async';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:nexsusdrive/pages/homepage.dart';
import 'package:nexsusdrive/pages/lesmagasin.dart';
import 'package:nexsusdrive/pages/login.dart';
import 'package:nexsusdrive/pages/magasiner.dart';
import 'package:nexsusdrive/pages/paramaitre.dart';

// ignore: duplicate_import
import '../pages/lesmagasin.dart';

class MagazinModel extends ChangeNotifier {
  List Lesmaggazin = [];
  List _LesProduit = [];
  get lesmagasins => Lesmaggazin;
  get lesProduit => _LesProduit;
  getlesmagazin(int idmag) async {
    Dio dio = Dio();
    final res = await dio.get(
      'http://172.201.175.224:3000/Products/getlesmagazin',
      queryParameters: {'idmag': idmag},
    );
    Lesmaggazin = res.data['magazin'];
    print(Lesmaggazin);
    notifyListeners();
  }

  Future<void> supprimermagazin(int index, BuildContext context) async {
    // Show the confirmation dialog
    final confirmation = await showDialog<bool>(
      context: context,
      barrierDismissible:
          false, // The user must tap a button to close the dialog.
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirmation'),
          // ignore: prefer_const_constructors
          content: Text(
              'All products will be lost. Are you sure you want to continue?'),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context)
                  .pop(false), // Close the dialog and return false.
            ),
            TextButton(
              child: Text('Confirm'),
              onPressed: () => Navigator.of(context)
                  .pop(true), // Close the dialog and return true.
            ),
          ],
        );
      },
    );

    // If the user confirmed, proceed with the deletion
    if (confirmation == true) {
      Dio dio = Dio();
      print('we are sending in supprimer ${Lesmaggazin[index]['ID_magazin']}');

      await dio.post(
        'http://172.201.175.224:3000/Products/deletemagzin',
        data: {'idmag': Lesmaggazin[index]['ID_magazin']},
      );
      Lesmaggazin.removeAt(index);
      notifyListeners();
    }
  }

  ajoutermagazin(int idmag, String name, String? couponCode,
      int? couponReduction, BuildContext context) async {
    Dio dio = Dio();
    dio.options.connectTimeout =
        Duration(milliseconds: 500); // 500 milliseconds
    dio.options.receiveTimeout = Duration(milliseconds: 500);

    print("We are sending to add magazin with ID $idmag, Name $name");
    try {
      // Formulate the request data
      Map<String, dynamic> requestData = {
        'idmag': idmag,
        'name': name,
        'couponCode': couponCode,
        'couponReduction': couponReduction,
      };

      // Include coupon details in the request if provided

      final res = await dio.post(
          'http://172.201.175.224:3000/Products/addmagazin',
          data: requestData);

      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Magazin added successfully'),
          duration: Duration(seconds: 2),
        ),
      );
      // Assuming getlesmagazin is a function to refresh or retrieve magazin data
      getlesmagazin(idmag);
    } catch (e) {
      print(e);
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('There was an error'),
          duration: Duration(seconds: 2),
        ),
      );
    }
    notifyListeners(); // Assuming this is part of a provider or state management system
  }

  getlesproduitmagazin(int index) async {
    print("we are getting the products of a the magazin ");
    Dio dio = Dio();
    final res = await dio.get(
      'http://172.201.175.224:3000/Products/getlesproduit',
      queryParameters: {
        'idmag': 'somthing',
        'ID_magazin': Lesmaggazin[index]['ID_magazin']
      },
    );
    _LesProduit = res.data['produit'];
    print(_LesProduit);
    notifyListeners();
  }

  addproduit(
      int idmag,
      String imageurlname,
      String name,
      int Price,
      String Categorie,
      String Brand,
      int QTE,
      BuildContext context,
      int index) async {
    Dio dio = Dio();
    print('$idmag = $imageurlname + $name, $Price, $Categorie, $Brand, $QTE');
    try {
      Navigator.of(context).pop();

      // Navigator.of(context).pushReplacement(MaterialPageRoute(
      //     builder: (_) => Magasiner(
      //           Stokname: Lesmaggazin[index]['PName'],
      //           idmagazin: Lesmaggazin[index]['ID_magazin'],
      //           index1: index,
      //         )));
      // ignore: unused_local_variable
      final res = await dio
          .post('http://172.201.175.224:3000/Products/addproduct', data: {
        'idmag': idmag,
        'name': name,
        'price': Price,
        'categorie': Categorie,
        'brand': Brand,
        'QTE': QTE,
        'imagename': imageurlname
      });

      if (res.statusCode == 200) {
        print("we got here");
        await getlesproduitmagazin(index);
        notifyListeners();
        // Optionally process or display these comments in your UI
      }
      await getlesproduitmagazin(index);
      notifyListeners();
    } catch (e) {
      print(e);
    }
  }

  Future<void> modifierProduit(
      int idProduit, // Unique identifier for the product in the produit table
      int idStock, // Unique identifier for the product in the stock table
      String imageurlname,
      String name,
      int price,
      String categorie,
      String brand,
      int qte,
      BuildContext context,
      int index) async {
    Dio dio = Dio();
    print(
        'Modifying product $idProduit with stock ID $idStock: $name, $price, $categorie, $brand, $qte');
    try {
      // Send POST request to modify the product
      final res = await dio
          .post('http://172.201.175.224:3000/Products/modifyproduct', data: {
        'idProduit': idProduit,
        'idStock': idStock, // Include ID_stock in the data sent to the backend
        'name': name,
        'price': price,
        'categorie': categorie,
        'brand': brand,
        'QTE': qte,
        'imagename': imageurlname
      });
      // Assuming the navigation is necessary here as well
      Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (_) => Magasiner(
                Stokname: Lesmaggazin[index]['PName'],
                idmagazin: Lesmaggazin[index]['ID_magazin'],
                index1: index,
              )));
      print('Product modified successfully: ${res.data}');

      // Update the product in the local list
      int productIndex = _LesProduit.indexWhere((product) =>
          product['ID_Produit'] == idProduit && product['ID_stock'] == idStock);
      if (productIndex != -1) {
        _LesProduit[productIndex] = {
          'ID_Produit': idProduit,
          'ID_stock':
              idStock, // Make sure to include ID_stock in your local data structure
          'Name': name,
          'Price': price,
          'Categorie': categorie,
          'Brand': brand,
          'QTE': qte,
          'Image_Url': imageurlname
        };
        notifyListeners(); // Notify listeners to update the UI
      }
    } catch (e) {
      print('Error modifying product: $e');
    }
  }

  Future<void> supprimerStock(int idStock, BuildContext context) async {
    // Show the confirmation dialog
    final confirmation = await showDialog<bool>(
      context: context,
      barrierDismissible:
          false, // The user must tap a button to close the dialog.
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirmation'),
          content: Text(
              'This will permanently delete the selected stock item. Are you sure you want to continue?'),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context)
                  .pop(false), // Close the dialog and return false.
            ),
            TextButton(
              child: Text('Confirm'),
              onPressed: () => Navigator.of(context)
                  .pop(true), // Close the dialog and return true.
            ),
          ],
        );
      },
    );

    // If the user confirmed, proceed with the deletion
    if (confirmation == true) {
      Dio dio = Dio();
      print('Deleting stock item with ID: $idStock');

      try {
        final res = await dio.delete(
          'http://172.201.175.224:3000/Products/deleteproductfromstock',
          data: {
            'id': idStock
          }, // Adjust this if the server expects a different format
        );
        print('Stock item deleted successfully: ${res.data}');
        _LesProduit.removeWhere((product) => product['ID_stock'] == idStock);
      } catch (e) {
        print('Error deleting stock item: $e');
      }
      notifyListeners();
    }
  }
}

class CategorieModel extends ChangeNotifier {
  static List _Categoriesiglan = [
    ["Toyota", "lib/pages/images/toyota-logo-europe-1.png", false],
    ["Mazda", "lib/pages/images/Mazda-Logo.png", false],
    ["Lexus", "lib/pages/images/lexsus-logo.png", false],
    ["BMW", "lib/pages/images/bmw-logo.png", false],
    ["Mercedes", "lib/pages/images/mercedes-benz-logo.png", false],
    ["Audi", "lib/pages/images/audi-logo.png", false],
    ["Chevrolet", "lib/pages/images/chevrolet-logo.png", false],
    ["Ford", "lib/pages/images/ford-logo.png", false],
    ["Honda", "lib/pages/images/honda-logo.png", false],
    ["Tesla", "lib/pages/images/tesla-logo.png", false],
    ["Nissan", "lib/pages/images/nissan-logo.png", false],
  ];

  // ignore: non_constant_identifier_names
  get Categorieiglan => _Categoriesiglan;

  updatecategorie(String name) {
    for (var element in _Categoriesiglan) {
      if (element[2]) {
        element[2] = false;
      }
      for (var element in _Categoriesiglan) {
        if (element[0] == name) {
          element[2] = true;
        }
      }
      notifyListeners();
    }
  }

  updatecategorietofalse() {
    for (var element in _Categoriesiglan) {
      if (element[2]) {
        element[2] = false;
      }
      notifyListeners();
    }
  }
}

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

  get token => _Token;
  get Username => _Username;
  get Type => _Type;
  get magid => _mag_id;
  get UserID => _userID;

  Future<bool> updateUser(int id, String username, String email,
      String password, BuildContext context) async {
    Dio dio = Dio();
    String url =
        'http://172.201.175.224:3000/User/updateUser'; // Replace with your backend URL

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
        Navigator.of(context).pop();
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

  Future<bool> Login(
      String email, String password, BuildContext context) async {
    Dio dio = Dio();

    try {
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('We are trying to login'),
          duration: Duration(seconds: 2),
        ),
      );
      final response = await dio
          .post(Url, data: {'User_email': email, 'User_Password': password});
      if (response.statusCode == 200) {
        print(response.data);
        print("the token is ${response.data['token']}");
        _Token = response.data['token'];
        _Username = response.data['username'];
        _userID = response.data['userid'];
        await ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login sucssufull'),
            duration: Duration(seconds: 2),
          ),
        );
        _Type = response.data['Type'];
        print(_Type);

        if (_Type == "Magaziner") {
          print(response.data['id_magaziner']);
          _mag_id = response.data['id_magaziner'];
          Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const lesmagasins()));
        } else {
          Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const homepage()));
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
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Connection error'),
          duration: Duration(seconds: 2),
        ),
      );
      print(e.toString());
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

  Future<void> addReclamation(
      String reclamation, int userId, BuildContext context) async {
    Dio dio = Dio();
    dio.options.connectTimeout =
        Duration(milliseconds: 500); // 500 milliseconds for the timeout
    dio.options.receiveTimeout = Duration(milliseconds: 500);

    try {
      print("Sending reclamation: $reclamation for user ID: $userId");
      var res = await dio.post('http://172.201.175.224:3000/User/addComplaint',
          data: {'Reclamations': reclamation, 'ID_U': userId});
      print("Response: ${res.data}");
      Navigator.of(context).pop();
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reclamation added successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
      // You can navigate to another screen if needed
      // Navigator.of(context).push(MaterialPageRoute(builder: (_) => AnotherScreen()));
    } catch (e) {
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reclamation not added successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
      print(e.toString());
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
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => const Login_Screen()));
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
        print("the username is set correctly ");
        print(res.data);
        _userID = res.data['userid'];
        print("the UserID is set correctly ");
        print(res.data['Type']);
        if (res.data['Type'] == "Magaziner") {
          print(res.data['id_magaziner']);
          _mag_id = res.data['id_magaziner'];

          Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => lesmagasins()));
        } else {
          Navigator.of(context)
              .pushReplacement(MaterialPageRoute(builder: (_) => homepage()));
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

  Future<void> logout() async {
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

class Product extends ChangeNotifier {
  List<dynamic> Products = [];
  List<dynamic> shippedProducts = [];
  List<dynamic> comments = [];
  List<dynamic> cartProducts = [];
  int totalPrice = 0;
  bool _cartStatus = false;
  Dio dio = Dio();
  getProducts(String Type) async {
    dio.options.connectTimeout = Duration(
        milliseconds: 500); // 5000 milliseconds, or 5 seconds for the timeout
    dio.options.receiveTimeout = Duration(milliseconds: 500);
    final res = await dio.get(
      'http://172.201.175.224:3000/Products/get',
      queryParameters: {'type': Type},
    );
    Products = res.data['products'];
    print(Products);
    notifyListeners();
  }

  getProductswithbrand(String Type, String Brand) async {
    dio.options.connectTimeout = Duration(
        milliseconds: 500); // 5000 milliseconds, or 5 seconds for the timeout
    dio.options.receiveTimeout = Duration(milliseconds: 500);
    final res = await dio.get(
      'http://172.201.175.224:3000/Products/getwithbrand',
      queryParameters: {'type': Type, 'brand': Brand.toLowerCase()},
    );
    Products = res.data['products'];
    print(Products);
    notifyListeners();
  }

  getProductswithsearch(String Type, String Search) async {
    dio.options.connectTimeout = Duration(
        milliseconds: 500); // 5000 milliseconds, or 5 seconds for the timeout
    dio.options.receiveTimeout = Duration(milliseconds: 500);
    final res = await dio.get(
      'http://172.201.175.224:3000/Products/getwithsearch',
      queryParameters: {'type': Type, 'search': Search.toLowerCase()},
    );
    Products = res.data['products'];
    print(Products);
    notifyListeners();
  }

  Future<bool> addComment(
      int stockId, int clientId, String comment, BuildContext context) async {
    Dio dio = Dio();

    try {
      print("the user id is $clientId");
      final response = await dio.post(
        'http://172.201.175.224:3000/Products/addComment', // Change this URL to your actual server endpoint
        data: {
          'ID_Stock': stockId,
          'ID_Client': clientId,
          'comment': comment,
        },
      );

      if (response.statusCode == 201) {
        await getComments(stockId, context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Comment added successfully'),
            duration: Duration(seconds: 2),
          ),
        );
        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to add comment'),
            duration: Duration(seconds: 2),
          ),
        );
        return false;
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Connection error'),
          duration: Duration(seconds: 2),
        ),
      );
      print(e.toString());
      return false;
    }
  }

  Future<void> getComments(int stockId, BuildContext context) async {
    Dio dio = Dio();

    try {
      final response = await dio.post(
        'http://172.201.175.224:3000/Products/getcomments', // Change this URL to your actual server endpoint
        data: {
          'stockId': stockId,
        },
      );

      if (response.statusCode == 200) {
        comments = response.data;
        notifyListeners();
        // Optionally process or display these comments in your UI
      } else {}
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Connection error'),
          duration: Duration(seconds: 2),
        ),
      );
      print(e.toString());
    }
  }

  Future<void> addElementToCart(
      int idStock, int idUser, BuildContext context) async {
    Dio dio = Dio();
    final apiUrl =
        "http://172.201.175.224:3000/Products/add_element"; // Change to your actual API URL
    try {
      Response response = await dio.post(apiUrl, data: {
        'ID_Stock': Products[idStock]['ID_stock'],
        'ID_Utilisateur': idUser
      });
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content:
              Text(response.data['message'] ?? 'Element added successfully!'),
          duration: Duration(seconds: 2),
        ));
        print("Element added successfully!");
        // Handle success
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Failed to add element: ${response.data['message']}'),
          duration: Duration(seconds: 2),
        ));
        print("Failed to add element.");
        // Handle failure
      }
      notifyListeners();
    } on DioError catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(e.message == 'Failed host lookup: yourapi.com'
            ? 'Connection error'
            : 'Error: ${e.message}'),
        duration: Duration(seconds: 2),
      ));
      print("Dio error: $e");
      // Handle errors
      notifyListeners();
    }
  }

  Future<bool> checkIfInCart(int index, int userId) async {
    final apiUrl =
        'http://172.201.175.224:3000/Products/check_element?ID_Stock=${Products[index]['ID_stock']}&ID_Utilisateur=$userId';
    try {
      Response response = await dio.get(apiUrl);
      _cartStatus = response.data['is_in_cart'];
      return response.data['is_in_cart'];
    } catch (e) {
      // handle error or set default
      _cartStatus = false;
      return false;
    }
  }

  bool isItemInCart(int idStock) => _cartStatus ?? false;

  Future<void> fetchCartProducts(int userId) async {
    print("we are fetching cart");
    final response = await dio
        .get('http://172.201.175.224:3000/Products/cart-products/$userId');
    if (response.statusCode == 200) {
      cartProducts = response.data;
      print(cartProducts);
      totalPrice = cartProducts.fold(0, (int sum, dynamic product) {
        // Check if each product is a Map and contains 'Price'
        if (product is Map<String, dynamic> && product.containsKey('Price')) {
          return sum +
              (product['Price']
                  as int); // Cast to double if not sure about the type
        }
        return sum;
      });
      print("total value is $totalPrice");
      notifyListeners();
    } else {
      print("Failed to fetch cart products: ${response.statusCode}");
    }
  }

  Future<void> deleteCartElement(int idElement, BuildContext context) async {
    String url = 'http://172.201.175.224:3000/Products/cart/$idElement';

    try {
      Response response = await dio.delete(url);
      if (response.statusCode == 200) {
        print('Cart element deleted successfully');
        cartProducts
            .removeWhere((product) => product['ID_élement'] == idElement);
        totalPrice = cartProducts.fold(0, (int sum, dynamic product) {
          // Check if each product is a Map and contains 'Price'
          if (product is Map<String, dynamic> && product.containsKey('Price')) {
            return sum +
                (product['Price']
                    as int); // Cast to double if not sure about the type
          }
          return sum;
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Element deleted successfully!'),
          duration: Duration(seconds: 2),
        ));
        notifyListeners();
      } else {
        print('Failed to delete cart element: ${response.statusCode}');
      }
    } on DioError catch (e) {
      if (e.response != null) {
        print('Dio error: ${e.response!.data}');
        print('Status code: ${e.response!.statusCode}');
      } else {
        print('Error sending request: ${e.message}');
      }
    }
  }

  Future<void> commanderPanier(int userId, int deliveryMethod, String? address,
      String cardNumber, String cardPassword, BuildContext context) async {
    Dio dio = Dio();
    String url =
        'http://172.201.175.224:3000/Products/commanderPanier'; // Replace with your backend URL
    print(
        "we are sending $userId , $deliveryMethod , $address , $cardNumber, $cardPassword");

    try {
      print("we will send the data");
      final response = await dio.post(url, data: {
        'userId': userId,
        'deliveryMethod': deliveryMethod,
        'address': address,
        'cardNumber': cardNumber,
        'cardPassword': cardPassword,
      });
      print("data sent alrght");

      if (response.statusCode == 200) {
        print('Order placed successfully.');
        print('Total Price: ${response.data['totalPrice']}');
        fetchCartProducts(userId);
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Order placed successfully. Total Price: ${response.data['totalPrice']}'),
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        print('Failed to place order: ${response.data['message']}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to place order: ${response.data['message']}'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      print('this error Error: ${e.toString()}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('this error Error: ${e.toString()}'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> commanderArticle(
      int userId,
      int stockId,
      int deliveryMethod,
      String? address,
      String cardNumber,
      String cardPassword,
      String? couponCode, // Optional coupon code parameter
      BuildContext context) async {
    Dio dio = Dio();
    String url =
        'http://172.201.175.224:3000/Products/commanderArticle'; // Replace with your backend URL

    print(
        "we are sending $userId, $stockId, $deliveryMethod, $address, $cardNumber, $cardPassword, $couponCode");

    try {
      print("we will send the data");
      final response = await dio.post(url, data: {
        'userId': userId,
        'stockId': stockId,
        'deliveryMethod': deliveryMethod,
        'address': address,
        'cardNumber': cardNumber,
        'cardPassword': cardPassword,
        'couponCode': couponCode // Include the coupon code in the request
      });
      print("data sent alright");

      if (response.statusCode == 200) {
        print('Order placed successfully.');
        print('Total Price: ${response.data['totalPrice']}');
        Navigator.of(context)
            .pop(); // Assuming you want to exit the current screen after order
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Order placed successfully. Total Price: ${response.data['totalPrice']}'),
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        print('Failed to place order: ${response.data['message']}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to place order: ${response.data['message']}'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      print('Error: ${e.toString()}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> fetchShippedProducts(int userId) async {
    try {
      Dio dio = Dio();
      String url = 'http://172.201.175.224:3000/Products/shippedProducts/$userId';
      final response = await dio.get(url);
      if (response.statusCode == 200) {
        shippedProducts = response.data;
        print(shippedProducts);
        notifyListeners();
      } else {
        print('Failed to fetch shipped products: ${response.data}');
      }
    } catch (e) {
      print('Error: ${e.toString()}');
    }
  }

  Future<void> fetchShippedProductsfroM(int userId) async {
    try {
      Dio dio = Dio();
      String url =
          'http://172.201.175.224:3000/Products/shippedProductsByMagaziner/$userId';
      final response = await dio.get(url);
      if (response.statusCode == 200) {
        shippedProducts = response.data;
        print(shippedProducts);
        notifyListeners();
      } else {
        print('Failed to fetch shipped products: ${response.data}');
      }
    } catch (e) {
      print('Error: ${e.toString()}');
    }
  }

  Future<void> deleteCommand(int commandId, int userId) async {
    try {
      Dio dio = Dio();
      String url =
          'http://172.201.175.224:3000/Products/deleteCommand/$commandId';
      final response = await dio.delete(url);
      fetchShippedProductsfroM(userId);
      notifyListeners();
      if (response.statusCode == 200) {
        print('Command deleted successfully');
      } else {
        print('Failed to delete command: ${response.data}');
      }
    } catch (e) {
      print('Error: ${e.toString()}');
    }
  }

  Future<double> checkCouponForProduct(
      int stockId, String couponCode, BuildContext context) async {
    Dio dio = Dio();
    print("we are calling checkcoupon");

    try {
      var response = await dio
          .post('http://172.201.175.224:3000/Products/checkcoupon', data: {
        'stockId': stockId,
        'couponCode': couponCode,
      });

      if (response.statusCode == 200) {
        var data = response.data;
        print('Coupon is applicable.');
        print('Original Price: ${data['originalPrice']}');
        print('Reduced Price: ${data['reducedPrice']}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Original Price: \$${data['originalPrice']} \nReduced Price: \$${data['reducedPrice']}'),
            duration: Duration(seconds: 4),
          ),
        );
        return data['reducedPrice'] + 0.01;
      } else {
        print('Failed to apply coupon: ${response.data['message']}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text('Failed to apply coupon: ${response.data['message']}'),
            duration: Duration(seconds: 2),
          ),
        );
        return 0;
      }
    } catch (e) {
      print('Error occurred: ${e.toString()}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error occurred: ${e.toString()}'),
          duration: Duration(seconds: 2),
        ),
      );
      return 0;
    }
  }
}
