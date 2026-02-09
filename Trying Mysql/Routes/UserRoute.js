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

router.post('/addCoupon', (req, res) => {
  const { code, reduction, magazinerId } = req.body;
 
  
  if (!code || !reduction || !magazinerId) {
      return res.status(400).send('Missing required fields');
  }

  const addCouponQuery = `
      INSERT INTO coupon (Code, Reduction, ID_Magaziner)
      VALUES (?, ?, ?)
  `;

  db.query(addCouponQuery, [code, reduction, magazinerId], (err, results) => {
      if (err) {
          console.error('Failed to add coupon:', err);
          return res.status(500).send('Error adding coupon');
      }
      console.log('Coupon added successfully:', results.insertId);
      res.status(201).send(`Coupon added with ID: ${results.insertId}`);
  });
});


router.put('/updateUser', async (req, res) => {
    console.log('we received something in /updateUser');
    console.table(req.body);
  
    const { ID_U, username, email, password } = req.body;
  
    if (!ID_U || !username || !email || !password) {
      return res.status(400).send('ID, username, email, and password are required.');
    }
  
    const sql = 'UPDATE utilisateur SET username = ?, email = ?, password = ? WHERE ID_U = ?';
    db.query(sql, [username, email, password, ID_U], (err, result) => {
      if (err) {
        console.error(err);
        return res.status(500).send('Error updating user: ' + err.message);
      }
  
      if (result.affectedRows === 0) {
        return res.status(404).send('User not found.');
      }
  
      console.log('User updated successfully');
      res.status(200).send('User updated successfully.');
    });
  });


router.delete('/deleteUser/:id', (req, res) => {
    let sql = `DELETE FROM utilisateur WHERE ID_U = ${req.params.id}`;
    db.query(sql, (err, result) => {
        if (err) throw err;
        console.log(result);
        res.send('User deleted');
    });
});

router.put('/activateUser/:id', (req, res) => {
    let sql = `UPDATE utilisateur SET Active = true WHERE ID_U = ${req.params.id}`;
    db.query(sql, (err, result) => {
        if (err) throw err;
        console.log(result);
        res.send('User activated');
    });
});
router.get('/usersnotactive', (req, res) => {
    console.log('We got something in get users');
  
    const query =
      'SELECT * FROM utilisateur WHERE active = 0 ORDER BY RAND() AND Type = ?';
  
    db.query(query,['Magaziner'], (err, results) => {
      if (err) {
        console.log('There was an error');
        console.log(err);
        res.status(500).json({ error: err.message });
      } else {
        console.table(results);
        res.status(200).json({ users: results });
        console.log('Users sent successfully');
      }
    });
  });
  



router.get('/users', (req, res) => {
    console.log('We got something in get users');
  
    const query = `
      SELECT * FROM utilisateur
    `;
  
    db.query(query, (err, results) => {
      if (err) {
        console.log('There was an error');
        console.log(err);
        res.status(500).json({ error: err.message });
      } else {
        console.table(results);
        res.status(200).json({ users: results });
        console.log('Users sent successfully');
      }
    });
  });

router.post('/register', async (req,res) =>{
    console.log("we recived somthing in /register")
    console.table(req.body)
    const sql = 'INSERT INTO utilisateur (username, type, email, password) VALUES (?, ?, ?, ?)';
    db.query(sql, [req.body.User_name, req.body.Type, req.body.Email, req.body.Password], (err, resultat) => {
        if (err) {
          // handle error
          console.error(err);
        } else {
            if(req.body.Type == "Magaziner") {
                db.query('INSERT INTO magaziner (ID_Utilis) VALUES (?)', [resultat.insertId] ,(err, resultat2) => {
                    if(err){
                        console.log(err)
                    }else{
                        console.log("magaziner added sucsessfuly")
                    }
                  })
            }
        res.status(200).send('Password updated successfully');  
          
        }
      });
})

router.post('/addComplaint', async (req, res) => {
    console.log("we received something in /addComplaint");
    console.table(req.body);
    
    const sql = 'INSERT INTO reclamation (Reclamations, ID_U) VALUES (?, ?)';
    db.query(sql, [req.body.Reclamations, req.body.ID_U], (err, result) => {
      if (err) {
        
        console.error(err);
        return res.status(500).send('Error adding complaint');
      } else {
        console.log("Complaint added successfully");
        return res.status(200).send('Complaint added successfully');
      }
    });
  });

  router.get('/getReclamations', async (req, res) => {
    console.log('we gotsomthing in reclamation get')
    const sql = `
      SELECT r.ID_Rec, r.Reclamations, u.username, u.email 
      FROM reclamation r
      JOIN utilisateur u ON r.ID_U = u.ID_U
    `;
  
    db.query(sql, (err, results) => {
      if (err) {
        // Handle error
        console.error(err);
        return res.status(500).send('Error retrieving reclamations');
      } else {
        return res.status(200).json(results);
      }
    });
  });
  

router.post('/login', async (req,res) => {
    var userElement
    var magazinerelemnt
    var expectedpassword
    var nouserfound = false
    var isactive = 0;
    console.log("we recevied login")
    console.log(req.body.User_email);
    db.query('SELECT * FROM nexsus_drive.utilisateur WHERE email = ?', [req.body.User_email] ,(err,resultat)=>{
        if(err){
            console.log('there was an error')
            console.log(err)
        }else{
            console.log("ther was no error")
            if(resultat.length < 1){
                console.log("the expectED PASSOWRD IS null");
                res.status(202).json({password: "No user found"})
                nouserfound = true
                
                
            }else{
                isactive = resultat[0].Active;
                userElement = resultat[0];
                expectedpassword = userElement.password;
                console.log("the expeCTED PASSOWRD IS ", expectedpassword);
            }
            console.table(resultat);
            if(expectedpassword == req.body.User_Password && !nouserfound){


                console.log("usere name is", userElement.username)
                console.log("usere pasword is", userElement.password)
                if(userElement.type == "Magaziner"){

                    db.query('SELECT * FROM nexsus_drive.magaziner WHERE ID_Utilis = ?', [userElement.ID_U], (err, resultat3)=>{
                        console.table(resultat3[0].ID_Mag)
                        const token = jwt.sign({userId: userElement.ID_U}, 'KEY' , {expiresIn: '1h'})
                        console.log(token)
                        res.status(200).json({token: token, username: userElement.username, Type: userElement.type, id_magaziner: resultat3[0].ID_Mag,userid: userElement.ID_U})
                    })
                }else{
                    const token = jwt.sign({userId: userElement.ID_U}, 'KEY' , {expiresIn: '1h'})
                    console.log(token)
                    res.status(200).json({token: token, username: userElement.username, Type: userElement.type, userid: userElement.ID_U})
                }
            }else if(!(expectedpassword == req.body.User_Password) && !nouserfound){
                console.log("password incorrect")
                res.status(201).json({password: "password incoreect"})
            }else if(isactive == 0 && !nouserfound && userElement.type == "Magaziner"){
                console.log("the magaziner is not active")
                res.status(201).json({password: "the magaziner is not active"})
            }
        
        }
    })
    
    
    
})

router.post('/validateToken', async (req, res) => {
    var magazinerelemnt
    var userElement
    console.log('we recevied somthing')
    const token = req.body.token;
    if (!token) {
        console.log('No token provided')
      return res.status(400).json({ valid: false, message: 'No token provided' });
    }
  
    try {
        console.log("the token is" ,token)
        console.log("its passing by here")
      const decoded = jwt.verify(token, 'KEY');
      console.log("after verification", decoded.userId)
      db.query('SELECT * FROM nexsus_drive.utilisateur WHERE ID_U = ?',[decoded.userId], (err,resultat)=>{
      if(resultat == []){
        console.log('invalid token')
           return res.status(401).json({ valid: false, message: 'Invalid token' });

      }else{
        userElement = resultat[0];
        if(userElement.type == "Magaziner"){
            db.query('SELECT * FROM nexsus_drive.magaziner WHERE ID_Utilis = ?', [decoded.userId], (err, resultat2)=>{
                magazinerelemnt = resultat2[0]
                userElement = resultat[0];
            console.log(userElement.type)
             console.log("the user name will be sending is" , userElement.username)
            res.json({ userid: userElement.ID_U ,valid: true, username: userElement.username, Type: userElement.type, id_magaziner: magazinerelemnt.ID_Mag});
            })
        }else{
                userElement = resultat[0];
            console.log('valid token')
             console.log("the user name will be sending is" , userElement.ID_U)
        res.json({ valid: true, username: userElement.username, Type: userElement.type, userid: userElement.ID_U});
        }
      }
      })
    } catch (error) {
         console.log(error.message)
       res.status(401).json({ valid: false, message: 'Invalid token' });
    }
  });

module.exports = router