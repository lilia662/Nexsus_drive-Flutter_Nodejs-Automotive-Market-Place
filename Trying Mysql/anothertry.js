const axios = require('axios');
const download = require('image-downloader');
const mysql = require('mysql');
const options = {
    method: 'GET',
    url: 'https://porn-gallery.p.rapidapi.com/pornos/pussy',
    headers: {
      'X-RapidAPI-Key': '06e2fa8abcmsh6b3168c8e673be2p129b96jsne2bbbc5b3ad4',
      'X-RapidAPI-Host': 'porn-gallery.p.rapidapi.com'
    }
  };
  function getRandomNumber(min, max) {
    return Math.floor(Math.random() * (max - min + 1)) + min;
}
  const db = mysql.createConnection({
    host: "localhost",
    user: "root",
    password: "Aezakmi",
    database: "nexsus_drive"
});
var search = 'porn'
var brand = 'nissan'
async function makeRequest() {
    try {
      const response = await axios.request(options).then(response => {
        response.data.results.forEach((pornstar,index)=>{
         
          // Generate a unique filename
          const filename = `deletethis_${Date.now()}_${index}.jpg`;
          const filePath = `D:/Memoire/Trying Mysql/images/${filename}`;
          
          
          // Download the image and save it in the Fetchedimages folder
          download.image({ url: pornstar.images[3], dest: filePath })
              .then(() => {
                  console.log('Saved to', filePath);
                  
                  db.query('INSERT INTO produit (Name, Categorie, Brand) VALUES (?,?,?)',[search, "parts", brand],(err,resulatt)=>{
                      console.table(resulatt)
                      if(err){
                          console.log(err)
                      }else{
                          
                          console.log(37, resulatt.insertId, getRandomNumber(1000, 10000),getRandomNumber(1, 10),filename)
                          db.query('INSERT INTO `nexsus_drive`.`stock` (`ID_magazin`, `ID_Produit`, `Price`, `QTE`, `Image_Url`) VALUES (?,?,?,?,?)',[22, resulatt.insertId, getRandomNumber(1000, 10000),getRandomNumber(1, 10),filename],(err,resula)=>{
                              console.table(resula)
                          })
                      }
              
                  })
              })
              .catch((err) => console.error(err));
      

        })
        
        
        
        
      
    })
    .catch(error => {
        console.error('Error fetching images:', error);
    });
      console.log('it happend');
      console.log(response.data.results[0].images);
    } catch (error) {
      console.error(error);
    }
  }

  
  
  makeRequest();