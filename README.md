# 🚗 Nexsus Drive — Automotive Marketplace (Flutter + Node.js)

Nexsus Drive is an automotive marketplace application built with **Flutter** (mobile frontend) and **Node.js** (backend).  
It allows users to browse car listings, explore vehicle details, and search through available cars with a clean and modern UI.

---

## ✨ Features

- 🚘 Browse car listings
- 🔎 Search and filter vehicles (brand, model, price, year, etc.)
- 📄 View full car details (images, specs, description)
- ⭐ Save favorite listings
- 📱 Responsive and smooth Flutter UI
- 🌐 Backend API with Node.js for managing listings

---

## 🛠️ Tech Stack

### Frontend
- **Flutter**
- **Dart**

### Backend
- **Node.js**
- **Express.js** (recommended)
- **REST API**

---

## 🚀 Getting Started

### 1) Clone the repository
```bash
git clone https://github.com/your-username/nexsus_drive.git
cd nexsus_drive
```

---

## 📱 Run the Flutter App

### Install dependencies
```bash
flutter pub get
```

### Run the app
```bash
flutter run
```

---

## 🖥️ Run the Node.js Backend

> If your backend is inside a folder like `server/` or `backend/`, go into it first.

### Install dependencies
```bash
npm install
```

### Start the server
```bash
npm start
```

---

## 📂 Project Structure (Example)

```
nexsus_drive/
 ├── lib/                # Flutter app code
 ├── assets/             # Images, icons, etc.
 ├── backend/            # Node.js backend (API)
 └── README.md
```

---

## 🔌 API Integration

The Flutter app communicates with the Node.js backend using HTTP requests.

You can configure the API URL in a constants file such as:

```
lib/config/api_config.dart
```

Example:
```dart
const String baseUrl = "http://localhost:3000";
```

---

## 📸 Screenshots

Add screenshots inside a folder like:

```
assets/screenshots/
```

Then include them here:

```md
![Home Screen](assets/screenshots/home.png)
![Car Details](assets/screenshots/details.png)
```

---

## 📌 Future Improvements (Ideas)

- User authentication (JWT)
- Post car listing feature
- Messaging between buyer & seller
- Admin dashboard
- Payment integration
- Google Maps for car location

---

## 📄 License

This project is open-source and available under the **MIT License**.
