# E-Commerce Mobile Application (Flutter & Dart)

A clean, modern, and production-ready E-Commerce mobile application built using **Flutter** and **Dart**. This project demonstrates solid mobile architecture, reactive state management using **Provider**, persistent local storage with **SharedPreferences**, and a human-centered, minimalist UI/UX inspired by modern mobile commerce standards.

---

## 📱 Project Overview

The objective of this project is to build an intuitive, end-to-end shopping experience across five distinct application screens without relying on heavy external UI frameworks:

1. **Home / Product Listing Screen**: Product catalog presented in a 2-column responsive grid with category filter chips, live cart badge count, and quick navigation.
2. **Shopping Cart Screen**: Real-time cart state allowing item quantity increments, decrements, item deletion, live subtotal calculations, and free delivery estimation.
3. **Checkout & Payment Screen**: Comprehensive order summary, delivery details card, and selectable payment methods (**Cash on Delivery** and simulated **UPI Payment**).
4. **Order Confirmation / Success Screen**: Celebratory confirmation message displaying a uniquely generated Order ID (`ORD<timestamp>`), payment method, status pill, and direct navigation options.
5. **My Orders Screen**: Complete history of placed orders persisted locally via device storage, displaying order IDs, status badges (*Placed*, *Processing*, *Delivered*), ordered item previews, and total amounts.

---

## 🏗️ Architecture & Engineering Approach

### 1. State Management (Provider)
We selected **Provider** (`ChangeNotifier`) as the state management solution because:
- **Separation of Concerns**: Business logic is decoupled from presentation widgets.
- **Predictable Data Flow**: 
  - `CartProvider`: Manages in-memory shopping cart state (`Map<int, int> items`), real-time item count computations, and total price reductions.
  - `OrderProvider`: Handles order placement, timestamped Order ID generation, and asynchronous local storage synchronization.
- **Optimized Rebuilds**: Consumer and selector widgets (`context.watch`, `context.read`) ensure only affected UI components re-render during state mutations.

### 2. Local Storage & Persistence
- Built a modular `StorageService` leveraging `shared_preferences`.
- Orders are serialized into JSON representations (`toJson()`) and restored into strongly typed Dart model instances (`fromJson()`) on application startup.
- Even if the app process terminates or restarts, historical customer orders remain fully preserved.

### 3. Reusability & Component Design
- Custom reusable widgets ([ProductCard](lib/widgets/product_card.dart), [CartItem](lib/widgets/cart_item.dart), [OrderCard](lib/widgets/order_card.dart)) encapsulate styling, interaction feedback, and defensive error fallbacks (e.g. image loading indicators and graceful placeholders).
- A centralized Material 3 theme in [main.dart](lib/main.dart) enforces uniform color tokens, typography scales, elevation removal, and rounded corner radiuses across all screens.

---

## 📁 Project Folder Structure

```text
lib/
├── main.dart                   # Application entry point & centralized ThemeData
├── models/
│   ├── product.dart            # Strongly typed Product data model
│   └── order.dart              # Order data model with JSON serialization (toJson/fromJson)
├── data/
│   └── dummy_products.dart     # Curated static catalog data across categories
├── providers/
│   ├── cart_provider.dart      # Cart state, quantities, and price calculations
│   └── order_provider.dart     # Order management & persistent storage orchestrator
├── screens/
│   ├── home_screen.dart        # Screen 1: Product catalog, category chips, live cart badge
│   ├── cart_screen.dart        # Screen 2: Shopping cart, quantity steppers, empty states
│   ├── checkout_screen.dart    # Screen 3: Order review, address card, COD/UPI options
│   ├── order_success_screen.dart # Screen 4: Confirmation receipt with unique Order ID
│   └── my_orders_screen.dart   # Screen 5: Persistent order history & status tracking
├── widgets/
│   ├── product_card.dart       # Reusable 2-column catalog product card
│   ├── cart_item.dart          # Reusable cart row with pill quantity stepper
│   └── order_card.dart         # Reusable order card with product preview & status chips
└── services/
    └── storage_service.dart    # Local persistence service (SharedPreferences + JSON)
```

---

## 🛠️ Technology Stack & Dependencies

- **Language**: Dart (3.x)
- **Framework**: Flutter (3.x)
- **Dependencies**:
  - `provider` (`^6.1.2`): Lightweight, testable reactive state management.
  - `shared_preferences` (`^2.3.5`): Native key-value persistent storage for order history.
  - `flutter/material.dart`: Modern Material 3 UI design.

*(No external UI libraries or unnecessary dependencies were added to keep the codebase clean, lean, and easily maintainable).*

---

## 🚀 Setup & Execution Instructions

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and configured in your `PATH`.
- Chrome browser or an Android emulator / physical device.

### Step-by-Step Run Guide

1. **Clone the repository**:
   ```bash
   git clone <YOUR_GITHUB_REPO_URL>
   cd Flutter-E-Commerece
   ```

2. **Install project dependencies**:
   ```bash
   flutter pub get
   ```

3. **Verify analyzer status**:
   ```bash
   flutter analyze
   ```
   *(Ensure 0 errors and clean static analysis).*

4. **Launch the application**:
   - **In Chrome (Web Browser)**:
     ```bash
     flutter run -d chrome
     ```
   - **In Web Server Mode (Localhost)**:
     ```bash
     flutter run -d web-server --web-port 8080
     # Open http://localhost:8080 in your browser
     ```
   - **On Android Device / Emulator**:
     ```bash
     flutter run
     ```

5. **Generate Release APK (Optional for Android testing)**:
   ```bash
   flutter build apk --release
   # Output: build/app/outputs/flutter-apk/app-release.apk
   ```

---

## ⚖️ Engineering Decisions & Limitations

- **Simulated Payments**: As per the assignment guidelines, payment processing for UPI and Cash on Delivery is simulated directly in the client layer without external gateway SDKs (such as Razorpay or Stripe).
- **Static Catalog Data**: Product information is held in an immutable static data set ([dummy_products.dart](lib/data/dummy_products.dart)) to ensure consistent demo performance without server dependencies. In a production environment, this would be backed by a REST/GraphQL API with pagination and search indexing.
- **Local Persistence Scope**: Order history is persisted locally using `SharedPreferences`. In a multi-user enterprise setting, orders would synchronize with a cloud database (e.g. Firebase or PostgreSQL) with user authentication tokens.

---

## 👨‍💻 Developer Notes
This project was developed with a strong focus on clean coding practices, human-centered UI/UX design, proper widget decomposition, and robust edge-case handling (e.g. empty carts, image loading errors, responsive mobile constraints).
