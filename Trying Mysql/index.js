const express = require('express')
const mysql = require('mysql')
require('dotenv').config();
let User_route = require('./Routes/UserRoute.js')
let Product_route = require('./Routes/Products.js')
const path = require('path');
const cors = require('cors');
const multer = require('multer');
const sharp = require('sharp');
const fs = require('fs');



const imagesDir = path.join(__dirname, 'images');
fs.mkdirSync(imagesDir, { recursive: true });

const storage = multer.memoryStorage();
// multer.diskStorage({
//     destination: function (req, file, cb) {
//       cb(null, 'images/');
//     },
//     filename: function (req, file, cb) {
//       cb(null, file.originalname);
//     }
//   });

  const upload = multer({ storage: storage });


const app = express()
  
app.post('/upload', upload.single('file'), async (req, res) => {
    if (req.file) {
        try {
            // Use sharp to compress and save the image
            const compressedBuffer = await sharp(req.file.buffer)
                .resize(600)
                .jpeg({ quality: 30 }) // change quality to desired level
                .toBuffer();

            // Create a filename for the compressed file
            const filename = req.file.originalname;
            const outputPath = path.join(imagesDir, filename);

            // Save the compressed image file
            await fs.promises.writeFile(outputPath, compressedBuffer);
            console.log('image compressed and saved sucsuffly') 

            res.json({ message: 'File uploaded successfully', fileName: filename });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: 'Error processing the image' });
        }
    } else {
        res.status(400).json({ message: 'File upload failed' });
    }
});
  const setCache = (req, res, next) => {
    const maxAge = 60 * 60 * 24 * 365; // Cache for one year (in seconds)
    res.set('Cache-Control', `public, max-age=${maxAge}`);
    next();
  };
app.use(cors());
//const BD_URL = process.env.BD_URL
app.use('/images',setCache, express.static(path.join(__dirname, 'images')));

const db = mysql.createConnection({
    host: process.env.host,
    user: process.env.user,
    password: 'Aezakmi',
    database: process.env.database
})

db.connect((err) => {
    if(err){
        console.log(err)
    }else{
        console.log("SQL DataBase connected sucsussfully")
    }

})
 
app.use(express.json()) 
app.use(express.urlencoded({ extended: true }));
app.use('/User', User_route)
app.use('/Products', Product_route)


app.listen(3000 ,'0.0.0.0', () => {
    console.log("server lisenting on port 3000")
})

