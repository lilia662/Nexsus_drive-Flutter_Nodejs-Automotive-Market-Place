// import 'package:credit_card_app/Model/Creditcard.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:flutter_credit_card/flutter_credit_card.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => CreditCardProvider(),
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: 'Credit Card App',
//         theme: ThemeData(
//           brightness: Brightness.dark, // Set theme to dark mode
//           scaffoldBackgroundColor:
//               Colors.black, // Set background color to black
//         ),
//         home: CreditCardListScreen(),
//       ),
//     );
//   }
// }

// class CreditCardListScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Credit Cards"),
//       ),
//       body: Consumer<CreditCardProvider>(
//         builder: (context, provider, child) {
//           return ListView.builder(
//             padding: EdgeInsets.all(16.0),
//             itemCount: provider.cards.length,
//             itemBuilder: (context, index) {
//               final card = provider.cards[index];
//               return CreditCardWidget(
//                 cardNumber: provider.cards[index].cardNumber,
//                 expiryDate: provider.cards[index].expiryDate,
//                 cardHolderName: "Azib Ouassim",
//                 cvvCode: "2244",
//                 showBackView: false,
//                 onCreditCardWidgetChange: (CreditCardBrand brand) {},
//                 bankName: 'Ouassim Bank',
//                 cardBgColor: Colors.greenAccent,
//                 glassmorphismConfig: Glassmorphism.defaultConfig(),
//                 enableFloatingCard: true,
//                 floatingConfig: FloatingConfig(
//                   isGlareEnabled: true,
//                   isShadowEnabled: true,
//                   shadowConfig: FloatingShadowConfig(),
//                 ),
//                 cardType: CardType.visa,
//                 isHolderNameVisible: true,
//                 chipColor: Color.fromARGB(255, 255, 223, 119),
//                 obscureCardCvv: false,
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

// class CardWidget extends StatelessWidget {
//   final CreditCard card;
//   final Function(CreditCard) onEdit;

//   CardWidget({required this.card, required this.onEdit});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 8.0),
//       decoration: BoxDecoration(
//         color: Colors.teal, // Use Wise colors
//         borderRadius: BorderRadius.circular(12.0),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black26,
//             offset: Offset(0, 4),
//             blurRadius: 8.0,
//           ),
//         ],
//       ),
//       child: ListTile(
//         contentPadding: EdgeInsets.all(16.0),
//         title: Text(card.cardNumber,
//             style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold)),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 8.0),
//             Text('Holder: ${card.cardHolder}',
//                 style: TextStyle(color: Colors.white70, fontSize: 16)),
//             Text('Expiry: ${card.expiryDate}',
//                 style: TextStyle(color: Colors.white70, fontSize: 16)),
//           ],
//         ),
//         trailing: IconButton(
//           icon: Icon(Icons.edit, color: Colors.white),
//           onPressed: () async {
//             final updatedCard = await showDialog<CreditCard>(
//               context: context,
//               builder: (context) => EditCardDialog(card: card),
//             );
//             if (updatedCard != null) {
//               onEdit(updatedCard);
//             }
//           },
//         ),
//       ),
//     );
//   }
// }

// class EditCardDialog extends StatefulWidget {
//   final CreditCard card;

//   EditCardDialog({required this.card});

//   @override
//   _EditCardDialogState createState() => _EditCardDialogState();
// }

// class _EditCardDialogState extends State<EditCardDialog> {
//   late TextEditingController _numberController;
//   late TextEditingController _holderController;
//   late TextEditingController _expiryController;

//   @override
//   void initState() {
//     super.initState();
//     _numberController = TextEditingController(text: widget.card.cardNumber);
//     _holderController = TextEditingController(text: widget.card.cardHolder);
//     _expiryController = TextEditingController(text: widget.card.expiryDate);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       backgroundColor: Colors.grey[900],
//       title: Text('Edit Card', style: TextStyle(color: Colors.white)),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           TextField(
//             controller: _numberController,
//             decoration: InputDecoration(
//                 labelText: 'Card Number',
//                 labelStyle: TextStyle(color: Colors.white70)),
//             style: TextStyle(color: Colors.white),
//           ),
//           TextField(
//             controller: _holderController,
//             decoration: InputDecoration(
//                 labelText: 'Card Holder',
//                 labelStyle: TextStyle(color: Colors.white70)),
//             style: TextStyle(color: Colors.white),
//           ),
//           TextField(
//             controller: _expiryController,
//             decoration: InputDecoration(
//                 labelText: 'Expiry Date',
//                 labelStyle: TextStyle(color: Colors.white70)),
//             style: TextStyle(color: Colors.white),
//           ),
//         ],
//       ),
//       actions: [
//         TextButton(
//           onPressed: () {
//             Navigator.of(context).pop();
//           },
//           child: Text('Cancel', style: TextStyle(color: Colors.teal)),
//         ),
//         TextButton(
//           onPressed: () {
//             final updatedCard = CreditCard(
//               cardNumber: _numberController.text,
//               cardHolder: _holderController.text,
//               expiryDate: _expiryController.text,
//             );
//             Navigator.of(context).pop(updatedCard);
//           },
//           child: Text('Save', style: TextStyle(color: Colors.teal)),
//         ),
//       ],
//     );
//   }
// }
import 'package:credit_card_app/Model/Creditcard.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CreditCardProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Credit Card App',
        theme: ThemeData(
          brightness: Brightness.dark, // Set theme to dark mode
          scaffoldBackgroundColor:
              Colors.black, // Set background color to black
        ),
        home: CreditCardListScreen(),
      ),
    );
  }
}

class CreditCardListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<CreditCardProvider>(context, listen: false).getCreditCards();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddCardDialog(context);
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.teal,
      ),
      appBar: AppBar(
        title: Text("Credit cards"),
      ),
      body: Consumer<CreditCardProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            padding: EdgeInsets.all(16.0),
            itemCount: provider.cards.length,
            itemBuilder: (context, index) {
              final card = provider.cards[index];
              return Column(
                children: [
                  GestureDetector(
                    onDoubleTap: () async{
                      await  Provider.of<CreditCardProvider>(context, listen: false).getCreditCards();

                      _showBalanceDialog(context, provider.cards[index]);
                
                    },
                    child: CreditCardWidget(
                       obscureCardNumber: false,
                      cardNumber: card.cardNumber,
                      expiryDate: card.expiryDate,
                      cardHolderName: card.cardHolder,
                      cvvCode: card.cvv,
                      showBackView: false,
                      onCreditCardWidgetChange: (CreditCardBrand brand) {},
                      bankName: 'My Bank',
                      cardBgColor: Colors.greenAccent,
                      glassmorphismConfig: Glassmorphism.defaultConfig(),
                      enableFloatingCard: true,
                      floatingConfig: FloatingConfig(
                        isGlareEnabled: true,
                        isShadowEnabled: true,
                        shadowConfig: FloatingShadowConfig(),
                      ),
                      cardType: CardType.visa,
                      isHolderNameVisible: true,
                      chipColor: Color.fromARGB(255, 255, 223, 119),
                      obscureCardCvv: false,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 8.0),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _showEditBalanceDialog(context, card, index);
                      },
                      icon: Icon(Icons.edit, color: Colors.white),
                      label: Text(
                        'Edit Balance',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                            vertical: 12.0, horizontal: 20.0),
                        primary: Colors.teal,
                        onPrimary: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        elevation: 5,
                        shadowColor: Colors.black54,
                        textStyle: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              );
            },
          );
        },
      ),
    );
    
  }
  void _showAddCardDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AddCardDialog();
      },
    );
  }

  void _showEditBalanceDialog(
      BuildContext context, CreditCard card, int index) {
        Provider.of<CreditCardProvider>(context, listen: false).getCreditCards();
    TextEditingController _balanceController =
        TextEditingController(text: card.balance.toString());

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: Text('Edit Balance', style: TextStyle(color: Colors.white)),
          content: TextField(
            controller: _balanceController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                labelText: 'Balance',
                labelStyle: TextStyle(color: Colors.white70)),
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel', style: TextStyle(color: Colors.teal)),
            ),
            TextButton(
              onPressed: () {
                final updatedCard = CreditCard(
                  cardNumber: card.cardNumber,
                  cardHolder: card.cardHolder,
                  cvv: card.cvv,
                  expiryDate: card.expiryDate,
                  balance: double.parse(_balanceController.text),
                );
                Provider.of<CreditCardProvider>(context, listen: false)
                    .updateCard(index, updatedCard);
                Navigator.of(context).pop();
              },
              child: Text('Save', style: TextStyle(color: Colors.teal)),
            ),
          ],
        );
      },
    );
  }

  void _showBalanceDialog(BuildContext context, CreditCard card) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: Text('Card Balance', style: TextStyle(color: Colors.white)),
          content: Text(
            '\$${card.balance.toStringAsFixed(2)}',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close', style: TextStyle(color: Colors.teal)),
            ),
          ],
        );
      },
    );
  }
}

class EditCardDialog extends StatefulWidget {
  final CreditCard card;

  EditCardDialog({required this.card});

  @override
  _EditCardDialogState createState() => _EditCardDialogState();
}

class _EditCardDialogState extends State<EditCardDialog> {
  late TextEditingController _numberController;
  late TextEditingController _holderController;
  late TextEditingController _expiryController;
  late TextEditingController _CvvController;

  @override
  void initState() {
    super.initState();
    _numberController = TextEditingController(text: widget.card.cardNumber);
    _holderController = TextEditingController(text: widget.card.cardHolder);
    _expiryController = TextEditingController(text: widget.card.expiryDate);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.grey[900],
      title: Text('Edit Card', style: TextStyle(color: Colors.white)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _numberController,
            decoration: InputDecoration(
                labelText: 'Card Number',
                labelStyle: TextStyle(color: Colors.white70)),
            style: TextStyle(color: Colors.white),
          ),
          TextField(
            controller: _holderController,
            decoration: InputDecoration(
                labelText: 'Card Holder',
                labelStyle: TextStyle(color: Colors.white70)),
            style: TextStyle(color: Colors.white),
          ),
          TextField(
            controller: _expiryController,
            decoration: InputDecoration(
                labelText: 'Expiry Date',
                labelStyle: TextStyle(color: Colors.white70)),
            style: TextStyle(color: Colors.white),
          ),
          TextField(
            controller: _CvvController,
            decoration: InputDecoration(
                labelText: 'CVV', labelStyle: TextStyle(color: Colors.white70)),
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Cancel', style: TextStyle(color: Colors.teal)),
        ),
        TextButton(
          onPressed: () {
            final updatedCard = CreditCard(
              cardNumber: _numberController.text,
              cardHolder: _holderController.text,
              cvv: _CvvController.text,
              expiryDate: _expiryController.text,
              balance: widget.card.balance, // Preserve the balance
            );
            Navigator.of(context).pop(updatedCard);
          },
          child: Text('Save', style: TextStyle(color: Colors.teal)),
        ),
      ],
    );
  }
}

class AddCardDialog extends StatefulWidget {
  @override
  _AddCardDialogState createState() => _AddCardDialogState();
}

class _AddCardDialogState extends State<AddCardDialog> {
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _holderController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _balanceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.grey[900],
      title: Text('Add Card', style: TextStyle(color: Colors.white)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _numberController,
              decoration: InputDecoration(
                  labelText: 'Card Number',
                  labelStyle: TextStyle(color: Colors.white70)),
              style: TextStyle(color: Colors.white),
              keyboardType: TextInputType.number
            ),
            TextField(
              controller: _holderController,
              decoration: InputDecoration(
                  labelText: 'Card Holder',
                  labelStyle: TextStyle(color: Colors.white70)),
              style: TextStyle(color: Colors.white),
            ),
            TextField(
              controller: _expiryController,
              decoration: InputDecoration(
                  labelText: 'Expiry Date',
                  labelStyle: TextStyle(color: Colors.white70)),
              style: TextStyle(color: Colors.white),
              keyboardType: TextInputType.number
            ),
            TextField(
              controller: _cvvController,
              decoration: InputDecoration(
                  labelText: 'CVV',
                  labelStyle: TextStyle(color: Colors.white70)),
              style: TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _balanceController,
              decoration: InputDecoration(
                  labelText: 'Balance',
                  labelStyle: TextStyle(color: Colors.white70)),
              style: TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Cancel', style: TextStyle(color: Colors.teal)),
        ),
        TextButton(
          onPressed: () {
            final newCard = CreditCard(
              cardNumber: _numberController.text,
              cardHolder: _holderController.text,
              cvv: _cvvController.text,
              expiryDate: _expiryController.text,
              balance: double.tryParse(_balanceController.text) ?? 0.0,
            );
            Provider.of<CreditCardProvider>(context, listen: false)
                .addCreditCard(newCard);
            Navigator.of(context).pop();
          },
          child: Text('Add', style: TextStyle(color: Colors.teal)),
        ),
      ],
    );
  }
}

