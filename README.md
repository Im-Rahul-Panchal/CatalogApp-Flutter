# Flutter Catalogue App

A beautiful and clean Flutter application showcasing a catalogue of various products with a modern UI and dummy checkout functionality.

---

## 📱 App Features

- Clean and intuitive UI for seamless browsing
- Multiple product categories with detailed views
- Cart system with dummy checkout simulation
- Modular folder structure for easy maintenance and scalability
- Uses Provider for state management
- Supports Flutter’s core platforms: iOS, Android, macOS, Linux, Web

---

## 🗂 Folder Structure

```
lib/
├── core/
│ └── theme/ # App-wide themes and styling
├── features/
│ ├── cart/
│ │ ├── presentation/
│ │ │ ├── pages/ # Cart related UI pages
│ │ │ │ ├── checkout_page.dart
│ │ │ │ └── view_cart_page.dart
│ │ │ └── providers/ # Cart providers/state management
│ │ │ └── cart_provider.dart
│ ├── catalog/
│ │ ├── data/
│ │ │ ├── models/ # Data models for catalog items
│ │ │ └── services/ # API or dummy data services
│ │ ├── presentation/
│ │ │ ├── pages/ # Catalog UI pages
│ │ │ │ ├── catalog_list_page.dart
│ │ │ │ └── product_detail_page.dart
│ │ │ └── providers/ # Catalog providers/state management
│ │ │ ├── catalog_provider.dart
│ │ │ └── favorites_provider.dart
├── pages/ # General app-wide pages
│ ├── home_page.dart
│ ├── login_page.dart
│ ├── profile_page.dart
│ └── settings_page.dart
├── shared/ # Shared widgets, utilities, etc.
├── main.dart # App entry point


```

## 📸 Screenshots

| Home Page | Drawer | Login Page | Cart Page | Profile Page |
| --------- | ------------ | -------------- | --------- | ------------- |
| ![home_page](assets/screenshots/home.png) | ![drawer](assets/screenshots/drawer.png) | ![login](assets/screenshots/login.png) | ![cart](assets/screenshots/cart.png) | ![profile](assets/screenshots/profile.png) |

---

##  How to Run

1. Clone the repository:

   ```bash
   git clone https://github.com/your-username/your-repo.git
   cd your-repo
   flutter pub get
   flutter run
   
2. Dependencies
    - provider — state management
    - Flutter SDK (latest stable)

## 📝 Notes
- Dummy checkout/payment implemented for demo purposes.
- Designed with modularity for easy expansion.

## 🤝 Contributing
## Made with ❤️ in Flutter
