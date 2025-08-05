# NGO Volunteer App 🙌

A cross-platform **Flutter app** built for NGOs to manage volunteer registrations and display a list of registered volunteers. This app uses **Firebase** for backend services and **GetX** for efficient state management and navigation.

---

## 🚀 Features

- 🏠 **Home Screen**: Display basic info about the NGO.
- 📝 **Volunteer Form**: Users can register as a volunteer (name, phone, city).
- 📃 **Volunteer List**: Admins can view a real-time list of registered volunteers.
- 📲 **Bottom Navigation**: Easy navigation between Home, Form, and List.
- ☁️ **Firebase Integration**: Real-time database for storing volunteer data.
- ⚡️ **GetX State Management**: Fast and reactive data flow.

---

## 📱 Screenshots


> *(Add your screenshots here)*  
> Example: Home Screen | Volunteer Form | Volunteer List

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| Flutter | Cross-platform UI |
| Firebase Firestore | Cloud data storage |
| Firebase Core | App initialization |
| GetX | State management & navigation |
| Dart | Programming language |

---

## 📂 Folder Structure
NGOApp/
├── controller/
│ └── navigation_controller.dart
├── models/
│ └── volunteer_model.dart
├── screens/
│ ├── home_screen.dart
│ ├── volunteer_screen.dart
│ ├── volunteer_list.dart
│ └── bottomnav.dart
├── services/
│ └── volunteer_service.dart
