**1. E-Commerce Mobile Application**

A clean, straightforward shopping app built with Flutter and Dart. Users can browse through products, filter them by category, manage their shopping cart, place orders, and keep track of their order history—all locally on the device.

---

**2. Project Overview**

This application was developed as a Flutter mobile app assignment to practice clean UI design, state management, and local data storage.

The app lets users go through a basic shopping flow:
- Browse available products on the home screen and filter them by category.
- Add items to the shopping cart and adjust quantities.
- Review the order summary and pick a payment method at checkout.
- Confirm the order and view the order receipt.
- Check previously placed orders anytime in the My Orders screen.

---

**3. Features**

**Home / Product Listing (`home_screen.dart`)**
- Displays 8 products in a responsive grid layout (2 columns on mobile, 3 on tablet, and 4 on desktop).
- Includes category filter chips (`All`, `Bags`, `Audio`, `Wear`, `Home`).
- Each product card shows its image, name, price in `₹`, and an `Add to cart` button.
- Shows a snackbar notification when an item is added to the cart.
- Top-right profile icon opens a simple account dialog with quick links to `My Orders` and `Shopping Cart`.
- Bottom navigation bar lets you switch between `Home`, `Cart` (with a live item count badge), and `My Orders`.

**Shopping Cart (`cart_screen.dart`)**
- Lists all products added to the cart with thumbnail, unit price, and item total.
- Allows increasing or decreasing item quantity using the stepper buttons, or removing an item with the delete icon.
- Displays an empty state message with a `Start Shopping` button when the cart has no items.
- Shows total item count, free delivery, total payable amount, and a `Proceed to Checkout` button.

**Checkout / Payment (`checkout_screen.dart`)**
- Displays the `Order Summary` with product thumbnails, quantities, and prices.
- Shows `Delivery Details` (`Standard Delivery across India`, 2-3 business days, `FREE`).
- Lets the user select between `Cash on Delivery` and `UPI Payment` (simulated).
- Shows subtotal, shipping fee, total payable, and a `Confirm Order` button that creates the order and clears the cart.

**Order Success (`order_success_screen.dart`)**
- Shows an `Order Confirmed!` message with a checkmark icon.
- Displays an order receipt card containing the generated Order ID (`ORD<timestamp>`), date, payment method, status (`Placed`), and total amount.
- Provides `View My Orders` and `Continue Shopping` buttons.

**My Orders (`my_orders_screen.dart`)**
- Lists all placed orders using `OrderCard`, ordered from newest to oldest.
- Each order card shows the Order ID, date, payment method, status badge, ordered items with quantities and prices, and the total amount.
- Displays an empty state message when no orders have been placed yet.
- Orders remain saved even after restarting the app.

---

**4. Screenshots**

**Home Screen**

<img src="screenshots/home_screen.jpg" width="250" alt="Home Screen" />

**Cart Screen**

<img src="screenshots/cart_screen.jpg" width="250" alt="Cart Screen" />

**Checkout Screen**

<img src="screenshots/checkout_screen.jpg" width="250" alt="Checkout Screen" />

**Order Success Screen**

<img src="screenshots/order_success_screen.jpg" width="250" alt="Order Success Screen" />

**My Orders Screen**

<img src="screenshots/my_orders_screen.jpg" width="250" alt="My Orders Screen" />

---

**5. Technologies Used**

- **Flutter** (Material 3 UI)
- **Dart** (SDK `^3.5.0`)
- **Provider** (`provider: ^6.1.2`) for managing cart and order state
- **SharedPreferences** (`shared_preferences: ^2.3.5`) for saving orders locally as JSON
- **Material Design** for icons, buttons, dialogs, and navigation

---

**6. Project Architecture**

- **models** (`lib/models/`): Defines `Product` (`product.dart`) and `Order` (`order.dart`) data classes, including JSON conversion methods for saving and loading orders.
- **data** (`lib/data/`): Holds the static list of 8 sample products in `dummy_products.dart`.
- **providers** (`lib/providers/`): Contains `CartProvider` (`cart_provider.dart`) for cart actions and totals, and `OrderProvider` (`order_provider.dart`) for placing and loading orders.
- **screens** (`lib/screens/`): Contains the five app screens (`home_screen.dart`, `cart_screen.dart`, `checkout_screen.dart`, `order_success_screen.dart`, and `my_orders_screen.dart`).
- **widgets** (`lib/widgets/`): Contains reusable UI components (`product_card.dart`, `cart_item.dart`, and `order_card.dart`).
- **services** (`lib/services/`): Contains `StorageService` (`storage_service.dart`) to store and read order history using `SharedPreferences`.

---

**7. Folder Structure**

```text
Flutter-E-Commerece/
├── .github/
│   └── workflows/
│       └── build-apk.yml
├── android/
├── assets/
│   └── images/
│       ├── product_1.jpg
│       ├── product_2.jpg
│       ├── product_3.jpg
│       ├── product_4.jpg
│       ├── product_5.jpg
│       ├── product_6.jpg
│       ├── product_7.jpg
│       └── product_8.jpg
├── screenshots/
│   ├── cart_screen.jpg
│   ├── checkout_screen.jpg
│   ├── home_screen.jpg
│   ├── my_orders_screen.jpg
│   └── order_success_screen.jpg
├── lib/
│   ├── data/
│   │   └── dummy_products.dart
│   ├── models/
│   │   ├── order.dart
│   │   └── product.dart
│   ├── providers/
│   │   ├── cart_provider.dart
│   │   └── order_provider.dart
│   ├── screens/
│   │   ├── cart_screen.dart
│   │   ├── checkout_screen.dart
│   │   ├── home_screen.dart
│   │   ├── my_orders_screen.dart
│   │   └── order_success_screen.dart
│   ├── services/
│   │   └── storage_service.dart
│   ├── widgets/
│   │   ├── cart_item.dart
│   │   ├── order_card.dart
│   │   └── product_card.dart
│   └── main.dart
├── analysis_options.yaml
├── pubspec.lock
├── pubspec.yaml
└── README.md
```

---

**8. Installation and Setup**

**Requirements**
- Flutter SDK installed (compatible with Dart SDK `^3.5.0`)
- An Android emulator, physical Android device, or supported Flutter target

**Steps**

1. Clone the repository:
```bash
git clone https://github.com/Koyyavasanthkumar/E-Commerce.git
cd E-Commerce
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run
```

---

**9. Build APK**

To generate a release APK file, run:
```bash
flutter build apk --release
```

The generated APK will be saved at:
```text
build/app/outputs/flutter-apk/app-release.apk
```

---

**10. Limitations / Notes**

- **Static product data**: All 8 products and their prices are stored in a fixed local list (`dummyProducts`) with bundled images in `assets/images/`.
- **No backend integration**: There is no server or database connection; the account dialog also shows static sample user details (`customer@ecommerce.com`).
- **Simulated UPI payment**: Selecting UPI Payment simulates the order placement without connecting to any real payment gateway.
- **Local order storage**: Orders are saved only on the device using `SharedPreferences`, so clearing app data will remove saved orders.
