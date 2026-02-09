import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:provider/provider.dart';

class ShippedProductsPage extends StatefulWidget {
  const ShippedProductsPage({super.key});

  @override
  State<ShippedProductsPage> createState() => _ShippedProductsPageState();
}

class _ShippedProductsPageState extends State<ShippedProductsPage> {

  @override
  Widget build(BuildContext context) {
    double screenH = MediaQuery.of(context).size.height;
    double screenW = MediaQuery.of(context).size.width;
    Provider.of<Product>(context, listen: false).fetchShippedProducts(
        Provider.of<UserModel>(context, listen: false).UserID);
    return Scaffold(
      backgroundColor: Color.fromRGBO(5, 21, 44, 1),
      appBar: AppBar(
        title: Text(
          'Shipped Products',
          style: TextStyle(
            fontFamily: 'WindPower',
            fontSize: screenW * 0.075,
            color: Colors.pink,
          ),
        ),
        backgroundColor: Color.fromRGBO(5, 21, 44, 1),
        elevation: 0,
      ),
      body: Padding(
        padding:
            EdgeInsets.symmetric(horizontal: 15.0, vertical: screenW * 0.05),
        child: Consumer<Product>(
          builder: (context, value, child) {
            print(value.shippedProducts.length);
            return ListView.builder(
              itemCount: value.shippedProducts.length ?? 0,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 224, 224, 224),
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    child: ListTile(
                      leading: Icon(
                        Icons.local_shipping,
                        color: Colors.green,
                      ),
                      title: Text(
                        value.shippedProducts[index]['Name']!,
                        style: TextStyle(
                          fontFamily: 'WindPower',
                          fontSize: screenW * 0.05,
                          color: Color.fromARGB(255, 92, 92, 92),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        'Shipped!',
                        style: TextStyle(
                          fontFamily: 'WindPower',
                          fontSize: screenW * 0.035,
                          color: Color.fromARGB(255, 92, 92, 92),
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
