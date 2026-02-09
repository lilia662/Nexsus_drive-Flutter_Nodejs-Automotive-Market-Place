import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:nexsusdrive/pages/frmlcnfrmRece.dart';
import 'package:provider/provider.dart';

class DetailPage extends StatefulWidget {
  int indexoftableprod;
  DetailPage({super.key, required this.indexoftableprod});
  get indexofp => indexoftableprod;

  @override
  State<DetailPage> createState() =>
      _DetailPageState(indexofP: indexoftableprod);
}

class _DetailPageState extends State<DetailPage> {
  int indexofP;
  void initState() {
    super.initState();
    Provider.of<Product>(listen: false, context).getComments(
        Provider.of<Product>(listen: false, context).Products[indexofP]
            ['ID_stock'],
        context);
  }

  _DetailPageState({required this.indexofP});
  final _CommentController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Consumer<Product>(
      builder: (context, value, child) {
        return Scaffold(
          appBar: PreferredSize(
              preferredSize: const Size.fromHeight(60.0),
              child: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                ),
                title: Padding(
                  padding: EdgeInsets.only(
                      top: screenHeight * 0.01,
                      bottom: screenHeight * 0.01,
                      left: screenWidth * 0.02),
                  child: const Text(
                    'Details',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'WindPower',
                      fontSize: 20,
                    ),
                  ),
                ),
                actions: [
                  Column(
                    mainAxisSize: MainAxisSize
                        .min, // Utiliser 'min' pour que la colonne prenne la place juste nécessaire pour ses enfants.
                    mainAxisAlignment: MainAxisAlignment
                        .center, // Centrer le contenu verticalement.
                    crossAxisAlignment: CrossAxisAlignment
                        .center, // Centrer le contenu horizontalement.
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(
                          top: screenHeight * 0.01,
                          right: screenWidth * 0.05,
                        ),
                        child: const Icon(
                          Icons.account_circle,
                          size: 25,
                          color: Colors.white,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          right: screenWidth * 0.05,
                          //bottom: screenHeight * 0.01
                        ),
                        child: const Text(
                          'Compte', // Le texte à afficher sous l'icône.
                          style: TextStyle(
                            color: Colors.white, // La couleur du texte.
                            fontSize: 10.0, // La taille du texte.
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              )),
          backgroundColor: const Color.fromRGBO(5, 21, 44, 1),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        right: screenWidth * 0.03,
                        left: screenWidth * 0.03,
                        bottom: screenHeight * 0.009,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: SizedBox(
                          height: 320, // Specify the fixed height here
                          child: CachedNetworkImage(
                            imageUrl:
                                "http://172.201.175.224:3000/images/${value.Products[indexofP]['Image_Url']}",
                            fit: BoxFit.cover,
                            width: double
                                .infinity, // Ensures the image takes the full width available
                            placeholder: (context, url) =>
                                const CircularProgressIndicator(), // Placeholder widget
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error), // Error widget
                          ),
                        ),
                      ),
                    ),
                    FutureBuilder<bool>(
                      future: Provider.of<Product>(context, listen: false)
                          .checkIfInCart(
                              indexofP,
                              Provider.of<UserModel>(context, listen: false)
                                  .UserID),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          // Optionally, return a placeholder widget while waiting
                          return CircularProgressIndicator();
                        }

                        bool isInCart = snapshot.data ?? false;
                        return GestureDetector(
                          onTap: () {
                            if (!isInCart) {
                              Provider.of<Product>(context, listen: false)
                                  .addElementToCart(
                                      indexofP,
                                      Provider.of<UserModel>(context,
                                              listen: false)
                                          .UserID,
                                      context);
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 20.0),
                            child: Container(
                              width: screenWidth * 0.3,
                              height: screenHeight * 0.05,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isInCart
                                    ? Colors.green
                                    : Color.fromRGBO(5, 21, 44, 1),
                              ),
                              child: Icon(
                                isInCart ? Icons.check : Icons.add,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                          ),
                        );
                      },
                    )

                    // Padding(
                    //   padding: const EdgeInsets.only(bottom: 20.0),
                    //   child: GestureDetector(
                    //     onTap: () {},
                    //     child: Container(
                    //       width: screenWidth * 0.3,
                    //       height: screenHeight * 0.05,
                    //       decoration: const BoxDecoration(
                    //         shape: BoxShape.circle,
                    //         color: Color.fromRGBO(5, 21, 44, 1),
                    //       ),
                    //       child: const Center(
                    //         child: Icon(
                    //           Icons.add,
                    //           color: Colors.white,
                    //           size: 30,
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ), // Utilise la moitié supérieure de l'écran

                // Utilise la moitié inférieure de l'écran
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: screenWidth * 0.03),
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // Espace flexible pour déplacer le texte à droite
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                value.Products[indexofP]['Name'],
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontFamily: "WindPower",
                                  color: Colors.white,
                                  fontSize: 29,
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.00001),
                              Container(
                                width: screenWidth * 0.7,
                                child: Text(
                                  maxLines: 7,
                                  "Price  ${value.Products[indexofP]['Price']} ",
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                    color: Colors.pink,
                                    fontFamily: "WindPower",
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.00001),
                              SizedBox(height: screenHeight * 0.01),
                              const Text(
                                "Reviews",
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontFamily: "WindPower",
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                        ],
                      ),
                    ),
                    Consumer<UserModel>(
                      builder: (context, value2, child) {
                        return Padding(
                          padding: EdgeInsets.only(
                              right: screenWidth * 0.03,
                              left: screenWidth * 0.03,
                              bottom: screenHeight * 0.03),
                          child: TextFormField(
                            controller: _CommentController,
                            maxLines: null,
                            keyboardType: TextInputType.multiline,
                            decoration: InputDecoration(
                              hintText: 'Saisissez votre commentaire',
                              suffixIcon: InkWell(
                                onTap: () {
                                  Provider.of<Product>(listen: false, context)
                                      .addComment(
                                          value.Products[indexofP]['ID_stock'],
                                          value2.UserID,
                                          _CommentController.text,
                                          context);
                                },
                                child: const Icon(Icons.send,
                                    color: Colors
                                        .white), // Change the icon as needed
                              ),
                              hintStyle: const TextStyle(
                                  color: Colors.white), // Couleur du hintText
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    30.0), // Bordures circulaires
                                borderSide: const BorderSide(
                                    color:
                                        Colors.pink), // Couleur de la bordure
                              ),
                              filled: true,
                              fillColor: Colors.pink
                                  .withOpacity(0.3), // Fond rose avec opacité
                            ),
                            style: const TextStyle(
                                color: Colors.white), // Couleur du texte
                            onChanged: (value) {
                              // Mettre à jour le commentaire lorsque l'utilisateur saisit du texte
                              setState(() {});
                            },
                          ),
                        );
                      },
                    ),
                    ListView.builder(
                      shrinkWrap:
                          true, // Ensures the ListView only occupies space needed for its children
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: value.comments.length,
                      itemBuilder: (context, index) {
                        return comment(value.comments[index]['username'],
                            value.comments[index]['comment']);
                      },
                    )
                  ],
                ),
              ],
            ),
          ),
          bottomNavigationBar: BottomAppBar(
              color:
                  Colors.transparent, // Assortir à l'arrière-plan de l'appBar
              child: Row(
                // ignore: sort_child_properties_last
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: screenWidth * 0.02),
                    child: InkWell(
                      onTap: () {
                        Provider.of<Product>(context, listen: false)
                            .addElementToCart(
                                indexofP,
                                Provider.of<UserModel>(context, listen: false)
                                    .UserID,
                                context);
                      },
                      child: Container(
                        height: screenHeight * 0.05,
                        width: screenWidth * 0.43,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(30)),
                          border: Border.all(color: Colors.blue),
                        ),
                        // ignore: prefer_const_constructors
                        child: Center(
                          child: FutureBuilder<bool>(
                            future: Provider.of<Product>(context, listen: false)
                                .checkIfInCart(
                                    indexofP,
                                    Provider.of<UserModel>(context,
                                            listen: false)
                                        .UserID),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                // Optionally, return a placeholder widget while waiting
                                return CircularProgressIndicator();
                              }

                              bool isInCart = snapshot.data ?? false;
                              return InkWell(
                                onTap: () {
                                  if (!isInCart) {
                                    Provider.of<Product>(context, listen: false)
                                        .addElementToCart(
                                            indexofP,
                                            Provider.of<UserModel>(context,
                                                    listen: false)
                                                .UserID,
                                            context);
                                  }
                                },
                                child: isInCart ?  const Text(
                                  'Is in cart',
                                  style: TextStyle(
                                      fontSize: 19,
                                      color: Colors.white,
                                      fontFamily: "WindPower"),
                                ): const Text(
                                  'Add to cart',
                                  style: TextStyle(
                                      fontSize: 19,
                                      // fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontFamily: "WindPower"),
                                )
                              );
                            },
                          ),

                          // child: const Text(
                          //   'Add to cart',
                          //   style: TextStyle(
                          //       fontSize: 19,
                          //       // fontWeight: FontWeight.bold,
                          //       color: Colors.white,
                          //       fontFamily: "WindPower"),
                          // ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                      padding: EdgeInsets.only(right: screenWidth * 0.003),
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => CommanderArticle(
                                    indexoftableprod: indexofP,
                                  )));
                        },
                        child: Container(
                          height: screenHeight * 0.05,
                          width: screenWidth * 0.43,
                          decoration: BoxDecoration(
                            color: Colors.pink,
                            borderRadius:
                                const BorderRadius.all(Radius.circular(30)),
                            border: Border.all(color: Colors.pink),
                          ),
                          child: const Center(
                            child: Text(
                              'Buy Now',
                              style: TextStyle(
                                  fontSize: 19,
                                  // fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontFamily: "WindPower"),
                            ),
                          ),
                        ),
                      )),
                ],
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
              )),
        );
      },
    );
  }

  Widget comment(String UserName, String comment) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.only(
          left: screenWidth * 0.04, bottom: screenHeight * 0.02),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            // Taille du cercle
            backgroundColor: Colors.grey.shade200,
            // Couleur du cercle
            child: Text(
              UserName[0],
              // Initiale de l'utilisateur
              style: const TextStyle(fontSize: 24, color: Colors.black),
            ),
          ),
          SizedBox(width: screenWidth * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nom de l'utilisateur
                Text(
                  UserName,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white),
                ),
                // Commentaire
                Text(
                  comment,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
