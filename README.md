# 🚍 OpenTransit

A real-time public transportation tracking application built using **Flutter**, **Node.js**, **Express.js**, **PostgreSQL**, and **Socket.IO**.

OpenTransit helps users track buses in real time, view route information, check crowd status, save favorite buses, and receive live updates.

---

# 📱 Features

### 👤 Authentication
- User Registration
- User Login
- JWT Authentication
- Secure Password Storage

### 🚌 Bus Services
- View Nearby Buses
- Search Bus by Number
- View Route Details
- Live ETA
- Favorite Buses

### 📍 Live Tracking
- Real-time Bus Location
- Socket.IO Integration
- Automatic Location Updates
- Live Route Progress

### 👥 Crowd Status
- Seats Available
- Standing Only
- Full Bus
- Live Crowd Updates

### ⭐ Favorites
- Add Favorite Bus
- Remove Favorite Bus
- Quick Access

### 👤 User Profile
- View User Profile
- Update Profile Information

---

# 🏗 Tech Stack

## Frontend

- Flutter
- Dart
- Google Maps Flutter
- Socket.IO Client
- HTTP Package

## Backend

- Node.js
- Express.js
- Socket.IO
- JWT
- bcrypt

## Database

- PostgreSQL

---

# 🏛 System Architecture

```
                Flutter App
                      │
      REST API + Socket.IO
                      │
             Node.js + Express
                      │
                PostgreSQL
```

---

# 📂 Project Structure

```
OpenTransit
│
├── backend
│   ├── src
│   │   ├── config
│   │   ├── controllers
│   │   ├── repositories
│   │   ├── routes
│   │   ├── services
│   │   ├── socket
│   │   └── utils
│   │
│   └── server.js
│
├── lib
│   ├── models
│   ├── services
│   ├── repositories
│   ├── routes
│   ├── screens
│   ├── widgets
│   └── theme
│
└── README.md
```

---

# 📸 Screenshots

## Splash Screen

assets/screenshots/
├── splash.png
├── login.png
├── register.png
├── home.png
├── route_details.png
├── live_tracking.png
├── live_map.png
├── favorites.png
└── profile.png

---

# 📸 Screenshots

## Splash Screen

![Splash Screen](assets/screenshots/splash.png)

---

## Login Screen

![Login](assets/screenshots/login.png)

---

## Register Screen

![Register](assets/screenshots/register.png)

---

## Home Screen

![Home](assets/screenshots/home.png)

---

## Route Details

![Route Details](assets/screenshots/route_details.png)

---

## Live Tracking

![Live Tracking](assets/screenshots/live_tracking.png)

---

## Live Map

![Live Map](assets/screenshots/live_map.png)

---

## Favorites

![Favorites](assets/screenshots/favorites.png)

---

## Profile

![Profile](assets/screenshots/profile.png)
---

# 🔌 API Endpoints

## Authentication

```
POST /auth/register

POST /auth/login
```

## Bus

```
GET /buses
```

## Routes

```
GET /routes/:id
```

## Live Location

```
GET /locations
```

## Crowd

```
POST /crowd/report

GET /crowd/:busId
```

## Favorites

```
GET /favorites/:userId

POST /favorites

DELETE /favorites/:id
```

---

# ⚙ Installation

## Clone Repository

```bash
git clone https://github.com/Niranjan-G-K/OpenTransit.git
```

## Flutter

```bash
flutter pub get

flutter run
```

## Backend

```bash
cd backend

npm install

npm run dev
```

---

# 🚀 Future Enhancements

- AI-based ETA Prediction
- Bus Delay Prediction
- Push Notifications
- QR Ticket Booking
- Offline Maps
- Voice Search
- Driver Dashboard
- Admin Dashboard

---

# 👨‍💻 Developed By

**Niranjan G K**

Computer Science Engineering Student

Bangalore Institute of Technology

---

# ⭐ Support

If you like this project, please consider giving it a ⭐ on GitHub.