const express = require("express")
const router = express.Router()
const jwt = require('jsonwebtoken');
const mysql = require('mysql')
const app = express()
const db = mysql.createConnection({
    host: process.env.host,
    user: process.env.user,
    password: 'Aezakmi',
    database: process.env.database
})

router.delete('/deleteCommand/:commandId', (req, res) => {
  const commandId = req.params.commandId;

  const deleteCommandQuery = 'DELETE FROM command WHERE ID_Commande = ?';

  db.query(deleteCommandQuery, [commandId], (err, results) => {
      if (err) {
          console.error(err);
          return res.status(500).send('Error deleting command: ' + err.message);
      }
      if (results.affectedRows === 0) {
          return res.status(404).send('No command found with the given ID.');
      }
      console.log('Command deleted successfully');
      return res.status(200).send('Command deleted successfully');
  });
});
router.get('/shippedProducts/:userId', (req, res) => {
  const userId = req.params.userId;

  const getShippedProductsQuery = `
  SELECT produit.Name
FROM command
JOIN stock ON command.ID_Stock = stock.ID_stock
JOIN produit ON stock.ID_Produit = produit.ID_P
WHERE command.ID_Utilis = ? 
  `;

  db.query(getShippedProductsQuery, [userId], (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).send('Error retrieving shipped products: ' + err.message);
    }
    console.log('info sent sucsussfuly')

    return res.status(200).json(results);
  });
});

router.get('/shippedProductsByMagaziner/:magazinerId', (req, res) => {
  const magazinerId = req.params.magazinerId;
  console.log('the user id that we got is ', req.params.magazinerId)

  const getShippedProductsByMagazinerQuery = `
    SELECT produit.Name , utilisateur.username , command.ID_Commande
    FROM command
    JOIN stock ON command.ID_Stock = stock.ID_stock
    JOIN produit ON stock.ID_Produit = produit.ID_P
    JOIN magazin ON stock.ID_magazin = magazin.ID_magazin
    JOIN magaziner ON magazin.ID_Mag = magaziner.ID_Mag
    JOIN utilisateur ON command.ID_Utilis = utilisateur.ID_U
    WHERE magaziner.ID_Utilis = ? AND command.Livriason = 1
  `;

  db.query(getShippedProductsByMagazinerQuery, [magazinerId], (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).send('Error retrieving shipped products for Magaziner: ' + err.message);
    }
    console.log('Shipped products info sent successfully');

    return res.status(200).json(results);
  });
});

router.post('/checkCouponForProduct', (req, res) => {
  const { stockId, couponCode } = req.body;

  if (!stockId || !couponCode) {
      return res.status(400).send('Both stock ID and coupon code are required.');
  }

  // First, get the magazin ID associated with the stock ID
  const getMagazinIdQuery = `
      SELECT ID_magazin FROM stock WHERE ID_stock = ?
  `;
  db.query(getMagazinIdQuery, [stockId], (err, stockResults) => {
      if (err) {
          console.error(err);
          return res.status(500).send('Error retrieving stock information: ' + err.message);
      }

      if (stockResults.length === 0) {
          return res.status(404).send('No stock found with the given ID.');
      }

      const magazinId = stockResults[0].ID_magazin;

      // Check if the coupon is applicable for this magazin
      const couponQuery = `
          SELECT * FROM coupon WHERE Code = ? AND ID_Magasin = ?
      `;
      db.query(couponQuery, [couponCode, magazinId], (couponErr, couponResults) => {
          if (couponErr) {
              console.error(couponErr);
              return res.status(500).send('Error validating coupon: ' + couponErr.message);
          }

          if (couponResults.length === 0) {
              return res.status(404).send('Coupon is not valid for this product.');
          }

          const coupon = couponResults[0];

          // Get the price of the product
          const priceQuery = `
              SELECT Price FROM stock WHERE ID_stock = ?
          `;
          db.query(priceQuery, [stockId], (priceErr, priceResults) => {
              if (priceErr) {
                  console.error(priceErr);
                  return res.status(500).send('Error retrieving product price: ' + priceErr.message);
              }

              if (priceResults.length === 0) {
                  return res.status(404).send('No price found for the given stock ID.');
              }

              const originalPrice = priceResults[0].Price;
              const reducedPrice = originalPrice - coupon.Reduction;

              return res.status(200).json({
                  message: 'Coupon is applicable.',
                  originalPrice: originalPrice,
                  reducedPrice: reducedPrice
              });
          });
      });
  });
});

router.post('/checkcoupon', (req, res) => {
  console.log("we got somthing in checkcoupon")
  console.table(req.body)
    const { stockId, couponCode } = req.body;

    if (!stockId || !couponCode) {
        return res.status(400).send('Both stock ID and coupon code are required.');
    }

    // First, get the magazin ID associated with the stock ID
    const getMagazinIdQuery = `
        SELECT ID_magazin FROM stock WHERE ID_stock = ?
    `;
    db.query(getMagazinIdQuery, [stockId], (err, stockResults) => {
        if (err) {
            console.error(err);
            return res.status(500).send('Error retrieving stock information: ' + err.message);
        }

        if (stockResults.length === 0) {
            return res.status(201).send({message:'No stock found with the given ID.'});
        }

        const magazinId = stockResults[0].ID_magazin;

        // Check if the coupon is applicable for this magazin
        const couponQuery = `
            SELECT * FROM coupon WHERE Code = ? AND ID_Magasin = ?
        `;
        db.query(couponQuery, [couponCode, magazinId], (couponErr, couponResults) => {
            if (couponErr) {
                console.error(couponErr);
                return res.status(500).send('Error validating coupon: ' + couponErr.message);
            }

            if (couponResults.length === 0) {
                return res.status(201).send({message:'Coupon is not valid for this product.'});
            }

            const coupon = couponResults[0];

            // Get the price of the product
            const priceQuery = `
                SELECT Price FROM stock WHERE ID_stock = ?
            `;
            db.query(priceQuery, [stockId], (priceErr, priceResults) => {
                if (priceErr) {
                    console.error(priceErr);
                    return res.status(500).send('Error retrieving product price: ' + priceErr.message);
                }

                if (priceResults.length === 0) {
                    return res.status(404).send('No price found for the given stock ID.');
                }

                const originalPrice = priceResults[0].Price;
                const reducedPrice = originalPrice - ((originalPrice*coupon.Reduction)/100);

                return res.status(200).json({
                    message: 'Coupon is applicable.',
                    originalPrice: originalPrice,
                    reducedPrice: reducedPrice
                });
            });
        });
    });
});

router.post('/commanderArticle', (req, res) => {
  console.log("Received a request to purchase a single item");
  const { userId, stockId, deliveryMethod, address, cardNumber, cardPassword, couponCode } = req.body;
  console.log(req.body);

  if (!userId || stockId === undefined || !cardNumber || !cardPassword) {
      return res.status(201).send({message:'User ID, stock ID, card number, and card password are required.'});
  }

  // Validate credit card
  const validateCardQuery = `
      SELECT * FROM carte_crédit WHERE Card_Number = ? AND Code_Sec = ?
  `;
  db.query(validateCardQuery, [cardNumber, cardPassword], (err, cardResults) => {
      if (err) {
          console.error(err);
          return res.status(500).send('Error validating card: ' + err.message);
      }

      if (cardResults.length === 0) {
          console.log("Invalid card number");
          return res.status(201).json({ message: 'Invalid card number or password.' });
      }

      const card = cardResults[0];

      // Get the item details from stock
      const getItemQuery = `
          SELECT ID_stock, Price, ID_magazin FROM stock WHERE ID_stock = ?
      `;
      db.query(getItemQuery, [stockId], (err, itemResults) => {
          if (err) {
              console.error(err);
              return res.status(500).send('Error retrieving item: ' + err.message);
          }

          if (itemResults.length === 0) {
              console.log("Item not found in stock.");
              return res.status(201).send({ message: 'Item not found in stock.' });
          }

          const item = itemResults[0];
          let finalPrice = item.Price;
          console.log(couponCode)

          // Check if a coupon is provided and validate it
          if (couponCode) {
              const validateCouponQuery = `
                  SELECT Reduction FROM coupon WHERE Code = ? AND ID_Magasin = ?
              `;
              db.query(validateCouponQuery, [couponCode, item.ID_magazin], (err, couponResults) => {
                  if (err) {
                      console.error(err);
                      return res.status(500).send('Error validating coupon: ' + err.message);
                  }
                  console.table(couponResults)

                  if (couponResults.length > 0) {
                      const coupon = couponResults[0];
                      finalPrice = finalPrice - ((finalPrice*coupon.Reduction)/100) ;
                      if (finalPrice < 0) finalPrice = 0; // Ensure price doesn't go negative
                  }else{
                    return res.status(201).send({ message: 'this coupon cant be used' });
                  }

                  processOrder(finalPrice);
              });
          } else {
              processOrder(finalPrice);
          }

          function processOrder(finalPrice) {
              // Check if the card has sufficient funds
              if (card.sold < finalPrice) {
                  console.log("Insufficient funds");
                  return res.status(201).send({ message: 'Insufficient funds on the card.' });
              }

              // Insert the command
              const insertCommandQuery = `
                  INSERT INTO command (ID_Stock, ID_Utilis, Qte, Livriason, adress)
                  VALUES (?, ?, ?, ?, ?)
              `;
              db.query(insertCommandQuery, [item.ID_stock, userId, 1, deliveryMethod, address || ''], (err, result) => {
                  if (err) {
                      console.error(err);
                      return res.status(500).send('Error placing the order: ' + err.message);
                  }

                  // Deduct funds from the card
                  const updateCardBalanceQuery = `
                      UPDATE carte_crédit SET sold = sold - ? WHERE ID_Card = ?
                  `;
                  db.query(updateCardBalanceQuery, [finalPrice, card.ID_Card], (err, updateResult) => {
                      if (err) {
                          console.error(err);
                          return res.status(500).send('Error updating card balance: ' + err.message);
                      }

                      return res.status(200).json({
                          message: 'Order placed successfully.',
                          totalPrice: finalPrice
                      });
                  });
              });
          }
      });
  });
});

router.get('/getAllCreditCards', (req, res) => {
  console.log('we got somthing in get crredit cards')
  const getCreditCardsQuery = `
    SELECT * FROM carte_crédit
  `;

  db.query(getCreditCardsQuery, (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).send('Error retrieving credit card details: ' + err.message);
    }

    return res.status(200).json(results);
  });
});


router.post('/commanderPanier', (req, res) => {
    console.log("we got somthing in commander paneir")
    const { userId, deliveryMethod, address, cardNumber, cardPassword } = req.body;
    console.log(req.body)
  
    if (!userId || deliveryMethod === undefined || !cardNumber || !cardPassword) {
      return res.status(201).send({message:'all fields are required.'});
    }
  
    // Validate credit card
    const validateCardQuery = `
      SELECT * FROM carte_crédit WHERE Card_Number = ? AND Code_Sec = ?
    `;
  
    db.query(validateCardQuery, [cardNumber, cardPassword], (err, cardResults) => {
      if (err) {
        console.error(err);
        return res.status(500).send('Error validating card: ' + err.message);
      }
  
      if (cardResults.length === 0) {
        console.log("invalid card number")
        return res.status(201).json({message: 'Invalid card number or password.'});
      }
  
      const card = cardResults[0];
  
      // Get all items from the user's cart (element table)
      const getCartItemsQuery = `
        SELECT élement.ID_élement, élement.ID_Stock, stock.Price
        FROM élement
        INNER JOIN stock ON élement.ID_Stock = stock.ID_stock
        WHERE élement.ID_Utilisateur = ?
      `;
  
      db.query(getCartItemsQuery, [userId], (err, cartItems) => {
        if (err) {
          console.error(err);
          return res.status(500).send('Error retrieving cart items: ' + err.message);
        }
  
        if (cartItems.length === 0) {
            console.log("No items found in the cart.")
          return res.status(201).send({message:'no itmes found on the cart'});
        }
  
        // Calculate the total price
        let totalPrice = 0;
        cartItems.forEach(item => {
          totalPrice += item.Price;
        });
  
        // Check if the card has sufficient funds
        if (card.sold < totalPrice) {
            console.log("insuffiction funds")
          return res.status(201).send({message:'Insufficient funds on the card.'});
        }
  
        // Insert each item as a command and update the card balance
        let errors = [];
        cartItems.forEach((item, index) => {
          const insertCommandQuery = `
            INSERT INTO command (ID_Stock, ID_Utilis, Qte, Livriason, adress)
            VALUES (?, ?, ?, ?, ?)
          `;
          db.query(insertCommandQuery, [item.ID_Stock, userId, 1, deliveryMethod, address || ''], (err, result) => {
            if (err) {
              console.error(err);
              errors.push(err.message);
            }
            if (index === cartItems.length - 1) {
              if (errors.length > 0) {
                return res.status(500).send('Error placing some orders: ' + errors.join(', '));
              } else {
                // Deduct funds from the card
                const updateCardBalanceQuery = `
                  UPDATE carte_crédit SET sold = sold - ? WHERE ID_Card = ?
                `;
                db.query(updateCardBalanceQuery, [totalPrice, card.ID_Card], (err, updateResult) => {
                  if (err) {
                    console.error(err);
                    return res.status(500).send('Error updating card balance: ' + err.message);
                  }
                  const deleteCartItemsQuery = `
                  DELETE FROM élement WHERE ID_Utilisateur = ?
                `;
                db.query(deleteCartItemsQuery, [userId], (err, deleteResult) => {
                  if (err) {
                    console.error(err);
                    return res.status(500).send('Error deleting cart items: ' + err.message);
                  }

                  return res.status(200).json({
                    message: 'Order placed successfully and cart cleared.',
                    totalPrice: totalPrice
                  });
                });
                });
              }
            }
          });
        });
      });
    });
  });

// router.get('/get', async (req,res)=>{
//     console.log('we got somthing in get products')
//     const type = req.query.type; // Accessing the 'type' query parameter
//     console.log(type);

//     db.query('SELECT * FROM nexsus_drive.produit Join nexsus_drive.stock ON produit.ID_P = stock.ID_Produit where Categorie = ?', [req.query.type],(err,resultat)=>{

//         if(err){
//             console.log('there was an error')
//             console.log(err)
//         }else{
//             console.table(resultat)
//             res.status(200).json({products: resultat})
//             console.log('products sent sucseessfully')
//         }
//     })
// })
router.get('/get', async (req, res) => {
    console.log('we got something in get products');
    const type = req.query.type; // Accessing the 'type' query parameter
    console.log(type);

    // Adjust your query to order results randomly and limit the selection to 10
    const query = `
        SELECT * FROM nexsus_drive.produit 
        JOIN nexsus_drive.stock ON produit.ID_P = stock.ID_Produit 
        WHERE Categorie = ?
        ORDER BY RAND() 
        LIMIT 16
    `;

    db.query(query, [type], (err, resultat) => {
        if (err) {
            console.log('there was an error');
            console.log(err);
            res.status(500).json({ error: err.message });
        } else {
            console.table(resultat);
            res.status(200).json({ products: resultat });
            console.log('products sent successfully');
        }
    });
});

router.get('/getwithbrand', async (req,res)=>{
    console.log('we got somthing in getproducts with brand')
    const type = req.query.brand; // Accessing the 'type' query parameter
    console.log(type);

    db.query('SELECT * FROM nexsus_drive.produit Join nexsus_drive.stock ON produit.ID_P = stock.ID_Produit where Categorie = ? AND brand = ? ORDER BY RAND() LIMIT 16', [req.query.type, req.query.brand],(err,resultat)=>{

        if(err){
            console.log('there was an error')
            console.log(err)
        }else{
            console.table(resultat)
            res.status(200).json({products: resultat})
            console.log('products sent sucseessfully with brand')
        }
    })
})

router.get('/getwithsearch', async (req,res)=>{
    console.log('we got somthing in getproducts with search')
    const search = req.query.search; // Accessing the 'search' query parameter
    console.log(search);

    // The '%' wildcard allows for any characters to be present before and after the search term
    const searchPattern = `%${search}%`;

    db.query('SELECT * FROM nexsus_drive.produit Join nexsus_drive.stock ON produit.ID_P = stock.ID_Produit where Categorie = ? AND Name LIKE ?', [req.query.type, searchPattern],(err,resultat)=>{

        if(err){
            console.log('there was an error')
            console.log(err)
        }else{
            console.table(resultat)
            res.status(200).json({products: resultat})
            console.log('products sent sucseessfully with brand')
        }
    })
})

router.get('/getlesmagazin', async (req,res)=>{
    console.log('we got somthing in getles magazin')
    const idmag = req.query.idmag;
    console.log(idmag)
    db.query('SELECT * FROM nexsus_drive.magazin where ID_Mag = ?', [idmag], (err, resultat)=>{
        console.table(resultat)
        if(err){
            console.log(err)
        }else{
            console.log('les magazin sent sucsussfuly')
            res.status(200).json({magazin: resultat})

        }
    })
})

router.post('/addproduct', async (req,res)=>{
    console.log("we got somthing in addproduct")
    db.query('INSERT INTO produit (Name, Categorie, Brand) VALUES (?,?,?)',[req.body.name, req.body.categorie,req.body.brand],(err,resulatt)=>{
        console.log(resulatt.insertId)
        if(err){
            console.log(err)
        }else{
            console.log(req.body.idmag, resulatt.insertId, req.body.price,req.body.QTE,req.body.imagename)
            db.query('INSERT INTO `nexsus_drive`.`stock` (`ID_magazin`, `ID_Produit`, `Price`, `QTE`, `Image_Url`) VALUES (?,?,?,?,?)',[req.body.idmag, resulatt.insertId, req.body.price,req.body.QTE,req.body.imagename],(err,resula)=>{
                console.table(resula)
                res.status(200).send({message:"product added sucsussfully"})
            })
        }

    })
    
})
router.post('/modifyproduct', async (req, res) => {
    console.log("Request received to modify a product");

    // Updating the `produit` table
    db.query(
        'UPDATE produit SET Name = ?, Categorie = ?, Brand = ? WHERE ID_P = ?',
        [req.body.name, req.body.categorie, req.body.brand, req.body.idProduit],
        (err, result) => {
            if (err) {
                console.error("Error updating produit:", err);
                return res.status(500).send({ message: "Failed to update produit", error: err });
            }

            console.log("Produit updated successfully:", result);

            // Updating the `stock` table
            db.query(
                'UPDATE stock SET Price = ?, QTE = ?, Image_Url = ? WHERE ID_Produit = ? AND ID_stock = ?',
                [req.body.price, req.body.QTE, req.body.imagename, req.body.idProduit, req.body.idStock],
                (err, result) => {
                    if (err) {
                        console.error("Error updating stock:", err);
                        return res.status(500).send({ message: "Failed to update stock", error: err });
                    }

                    console.log("Stock updated successfully:", result);
                    res.send({ message: "Product and stock updated successfully" });
                }
            );
        }
    );
});
router.post('/getcomments', (req, res) => {
    const { stockId } = req.body; // Destructuring to extract stockId from body

    if (!stockId) {
        return res.status(400).send({ message: 'Stock ID is required' });
    }

    const query = `
        SELECT * FROM commentaire join utilisateur ON commentaire.ID_Utilisateur = utilisateur.ID_U
        WHERE ID_Stock = ?
    `;

    db.query(query, [stockId], (err, results) => {
        if (err) {
            console.error('Error retrieving comments:', err);
            return res.status(500).send({ message: 'Failed to retrieve comments', error: err });
        }
        res.status(200).send(results);
    });
});

router.post('/addComment', (req, res) => {
    console.log("we recived somthing in add comment")
    ID_Stock = req.body.ID_Stock
    ID_Client = req.body.ID_Client
    comment = req.body.comment
    console.log(ID_Client)

    // Validate the required fields
    if (!ID_Stock || !ID_Client || !comment) {
        console.log('there are empty')
        return res.status(400).send({ message: 'Missing required fields' });
    }

    const query = `
        INSERT INTO commentaire (ID_Stock, ID_Utilisateur, comment)
        VALUES (?, ?, ?)
    `;

    // Execute the query
    db.query(query, [ID_Stock, ID_Client, comment], (err, result) => {
        if (err) {
            console.error('Error adding comment:', err);
            return res.status(500).send({ message: 'Failed to add comment', error: err });
        }
        res.status(201).send({ message: 'Comment added successfully', id: result.insertId });
    });
}); 

router.delete('/deleteproductfromstock', async (req, res) => {
    // Log to console that a request was received
    console.log("Received delete request for product from stock");

    // Get product ID from request body
    const productId = req.body.id;

    // Execute the deletion query on the stock table
    db.query('DELETE FROM stock WHERE ID_stock = ?', [productId], (err, result) => {
        if (err) {
            console.error("Error deleting product from stock:", err);
            return res.status(500).send({ message: 'Failed to delete product from stock', error: err });
        }

        console.log("Deleted product from stock:", result);
        res.status(200).send({ message: 'Product successfully deleted from stock' });
    });
});




router.post('/deletemagzin', async (req,res)=>{
    console.log('we got somthing in delete magazin')
    const idmag = req.body.idmag;
    console.log(idmag)
    db.query('DELETE FROM `nexsus_drive`.`magazin` WHERE (`ID_magazin` =  ?)', [idmag], (err, resultat)=>{
        if(err){
            console.log(err)
        }else{
            console.log('les magazin sent sucsussfuly deleted')
            res.status(200).json({message: 'les magazin sent sucsussfuly deleted'})

        }
    })

})


router.post('/addmagazin', async (req, res) => {
  console.log('we got something in add magazin');
  const { name, idmag, couponCode, couponReduction } = req.body;

  // Insert magazin first
  db.query('INSERT INTO `nexsus_drive`.`magazin` (`PName`, `ID_Mag`) VALUES (?, ?)', [name, idmag], (err, resultMagazin) => {
      if (err) {
          console.log(err);
          res.status(500).json({ message: 'Error adding magazin', error: err });
      } else {
          console.log('Magazin added successfully');
          console.log(couponCode, couponReduction)
          
          // Check if coupon details are provided
          if (couponCode && couponReduction) {
              // Now insert coupon
              db.query('INSERT INTO `coupon` (`Code`, `Reduction`, `ID_Magasin`) VALUES (?, ?, ?)', [couponCode, couponReduction, resultMagazin.insertId], (err, resultCoupon) => {
                  if (err) {
                      console.log(err);
                      res.status(500).json({ message: 'Magazin added, but error adding coupon', error: err });
                  } else {
                      console.log('Coupon added successfully');
                      res.status(200).json({ message: 'Magazin and coupon successfully added' });
                  }
              });
          } else {
              // No coupon details provided, just respond with success for magazin
              res.status(200).json({ message: 'Magazin successfully added without coupon' });
          }
      }
  });
});


router.get('/getlesproduit', async (req,res)=>{
    console.log('we got somthing in get les produit')
    const idmag = req.query.idmag;
    const idmagazin =req.query.ID_magazin
    console.log(idmag,idmagazin)
    db.query('SELECT * FROM nexsus_drive.produit Join nexsus_drive.stock ON produit.ID_P = stock.ID_Produit JOIN nexsus_drive.magazin ON magazin.ID_magazin = stock.ID_magazin WHERE stock.ID_magazin = ?', [idmagazin], (err, resultat)=>{
        if(err){
            console.log(err)
        }else{
            console.log('les produit magazin sent sucsussfuly')
            res.status(200).json({produit: resultat})

        }
    })
})
router.post('/add_element', (req, res) => {
    console.log('we got somthing in addcart');
    const { ID_Stock, ID_Utilisateur } = req.body;
    if (!ID_Stock || !ID_Utilisateur) {
      return res.status(400).json({ message: 'ID_Stock and ID_Utilisateur are required' });
    }
  
    const checkQuery = 'SELECT * FROM élement WHERE ID_Stock = ? AND ID_Utilisateur = ?';
    db.query(checkQuery, [ID_Stock, ID_Utilisateur], (err, results) => {
      if (err) {
        console.error('Error checking element: ', err);
        return res.status(500).json({ message: 'Error checking for element in cart' });
      }
  
      // If element exists, send a message back
      if (results.length > 0) {
        return res.status(200).json({ message: 'Element already added to the cart' });
      }
  
      // If not, add the new element
      const insertQuery = 'INSERT INTO élement (ID_Stock, ID_Utilisateur) VALUES (?, ?)';
      db.query(insertQuery, [ID_Stock, ID_Utilisateur], (insertErr, insertResults) => {
        if (insertErr) {
          console.error('Error inserting data: ', insertErr);
          return res.status(500).json({ message: 'Failed to add element to the cart' });
        }
        res.status(200).json({ message: 'Element added successfully', data: insertResults });
      });
    });
  });
  
  router.get('/check_element', (req, res) => {
    

    const { ID_Stock, ID_Utilisateur } = req.query;
    if (!ID_Stock || !ID_Utilisateur) {
      return res.status(400).json({ message: 'ID_Stock and ID_Utilisateur are required' });
    }
  
    const query = 'SELECT * FROM élement WHERE ID_Stock = ? AND ID_Utilisateur = ?';
    db.query(query, [ID_Stock, ID_Utilisateur], (err, results) => {
      if (err) {
        return res.status(500).json({ message: 'Error querying for element' });
      }
      // Check if any row exists
      if (results.length > 0) {
        res.status(200).json({ is_in_cart: true });
      } else {
        res.status(200).json({ is_in_cart: false });
      }
    });
  });



  router.get('/cart-products/:userID', (req, res) => {
    const { userID } = req.params;
    const query = `
      SELECT p.Name, p.Categorie, p.brand, s.Price, s.Image_Url, e.ID_élement
      FROM élement e
      JOIN stock s ON e.ID_Stock = s.ID_stock
      JOIN produit p ON s.ID_Produit = p.ID_P
      WHERE e.ID_Utilisateur = ?;
    `;
  
    db.query(query, [userID], (error, results) => {
      if (error) {
        console.error('Error fetching cart products: ', error);
        return res.status(500).json({ message: 'Error fetching cart products' });
      }
      res.json(results);
    });
  });

  router.delete('/cart/:id', (req, res) => {
    const { id } = req.params;
    if (!id) {
      return res.status(400).send('ID_element is required');
    }
  
    const query = 'DELETE FROM élement WHERE ID_élement = ?';
  
    db.query(query, [id], (error, results) => {
      if (error) {
        console.error('Error deleting cart element: ', error);
        return res.status(500).send('Error deleting cart element');
      }
      if (results.affectedRows === 0) {
        return res.status(404).send('No cart element found with the given ID');
      }
      res.send('Cart element deleted successfully');
    });
  });
 
  



module.exports = router