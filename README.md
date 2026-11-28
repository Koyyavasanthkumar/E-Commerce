**E-Commerce Mobile Application**

A simple E-Commerce mobile application developed using Flutter and Dart. This project was created as part of a practical assignment to understand how an online shopping application works.

The app allows users to browse products, add items to their cart, place orders, and view their previous orders.

**Project Overview**

The application contains five main screens:

**1. Home Screen**
- Displays products with images, names, and prices.
- Allows users to add products to the cart.
- Shows the cart icon with the item count.

**2. Shopping Cart**
- Displays all added products.
- Allows users to increase or decrease product quantities.
- Provides an option to remove products.
- Shows the total order amount.

**3. Checkout Screen**
- Displays selected products and the order summary.
- Shows the total payable amount.
- Provides Cash on Delivery and simulated UPI Payment options.
- Allows users to confirm their orders.

**4. Order Success Screen**
- Displays an order confirmation message.
- Generates a unique Order ID.
- Shows order details and payment method.
- Provides an option to view previous orders.

**5. My Orders Screen**
- Displays previously placed orders.
- Shows Order ID, products, total amount, and payment method.
- Displays order status such as Placed, Processing, and Delivered.

**Technologies Used**

- Flutter – For building the application.
- Dart – For application logic.
- Provider – For state management.
- SharedPreferences – For storing order history locally.
- Material Design – For the user interface.

**Project Structure**

```text
lib/
├── main.dart
├── models/
│   ├── product.dart
│   └── order.dart
├── data/
│   └── dummy_products.dart
├── providers/
│   ├── cart_provider.dart
│   └── order_provider.dart
├── screens/
│   ├── home_screen.dart
│   ├── cart_screen.dart
│   ├── checkout_screen.dart
│   ├── order_success_screen.dart
│   └── my_orders_screen.dart
├── widgets/
│   ├── product_card.dart
│   ├── cart_item.dart
│   └── order_card.dart
└── services/
    └── storage_service.dart
```

**Main Features**

- Display products using sample data.
- Add products to the shopping cart.
- Increase, decrease, and remove cart items.
- Automatically calculate the total amount.
- Select Cash on Delivery or simulated UPI Payment.
- Generate a unique Order ID.
- View previously placed orders.
- Save order history using local storage.
- Use reusable widgets across the application.

**How to Run the Project**

**Prerequisites**

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code

**Step 1: Clone the repository**

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
```

**Step 2: Open the project folder**

```bash
cd Flutter-E-Commerce
```

**Step 3: Install dependencies**

```bash
flutter pub get
```

**Step 4: Check for errors**

```bash
flutter analyze
```

**Step 5: Run the application**

```bash
flutter run
```

**Generate Android APK**

Run the following command:

