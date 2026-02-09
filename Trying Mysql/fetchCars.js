const axios = require('axios');
const download = require('image-downloader');
const mysql = require('mysql');

const accessKey = 'Nc5gzvtyociWc_RBa9rzTTjWvw4vChQ8wzacifRlm7c'; // Replace with your Unsplash access key
const url = 'https://api.unsplash.com/search/photos';

// Configure your MySQL connection
const db = mysql.createConnection({
    host: "localhost",
    user: "root",
    password: "Aezakmi",
    database: "nexsus_drive"
});
function getRandomNumber(min, max) {
    return Math.floor(Math.random() * (max - min + 1)) + min;
}


// Open MySQL connection
db.connect(err => {
    if (err) throw err;
    console.log("Connected to database!");
});
var search = 'Transmition'
var brand = 'BMW'
axios.get(url, {
    params: {
        query: search,
        client_id: accessKey,
        per_page: 10 // Number of images to fetch
    }
})
.then(response => {
    response.data.results.forEach((photo, index) => {
        // Generate a unique filename
        const filename = `car_${Date.now()}_${index}.jpg`;
        const filePath = `D:/Memoire/Trying Mysql/images/${filename}`;
        
        
        // Download the image and save it in the Fetchedimages folder
        download.image({ url: photo.urls.regular, dest: filePath })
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
    });
})
.catch(error => {
    console.error('Error fetching images:', error);
});


