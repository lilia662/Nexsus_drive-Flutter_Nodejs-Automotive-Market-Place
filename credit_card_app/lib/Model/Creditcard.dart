import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class CreditCard {
  String cardNumber;
  String cardHolder;
  String expiryDate;
  String cvv;
  double balance;

  CreditCard({
    required this.cardNumber,
    required this.cardHolder,
    required this.expiryDate,
    required this.cvv,
    required this.balance,
  });
}

class CreditCardProvider with ChangeNotifier {
  List<CreditCard> _cards = [];

  List<CreditCard> get cards => _cards;

  void updateCard(int index, CreditCard card) {
    _cards[index] = card;
    notifyListeners();
  }

  Future<void> getCreditCards() async {
    Dio dio = Dio();
    print("This function is being called");
    try {
      final response = await dio
          .get('http://172.201.175.224:3000/Products/getAllCreditCards');
      print(response.data);
      List<dynamic> data = response.data;
      _cards.clear();

      for (var cardData in data) {
        CreditCard card = CreditCard(
          cardNumber: cardData['Card_Number'].toString(),
          cardHolder: cardData['Holder'],
          expiryDate: "1/29",
          cvv: cardData['Code_Sec'].toString(),
          balance: cardData['sold'] * 1.0,
        );
        
        _cards.add(card);
      }
      notifyListeners();
      print("operation sucssufly done");
    } catch (e) {
      print('Failed to load credit cards: $e');
    }
  }

  void addCreditCard(CreditCard card) async {
    Dio dio = new Dio();
    try {
      final response = await dio.post(
        'http://172.201.175.224:3000/Products/addCreditCard',
        data: {
          'cardNumber': card.cardNumber,
          'codeSec': card.cvv,
          'holder': card.cardHolder,
          'sold': card.balance,
        },
      );
      if (response.statusCode == 201) {
        print("Data sent sucsufly");
        _cards.add(card);
        notifyListeners();
      } else {
        print("Failed to add card: ${response.data['message']}");
      }
    } catch (e) {
      print("Error adding credit card: $e");
    }
  }
}
