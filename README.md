# UK Local — Multi-Store Click & Collect

A Flutter mobile app for UK convenience stores and off-licences. Customers browse nearby participating stores, add items to a cart, and place Click & Collect orders for 15-minute pickup. Shopkeepers manage incoming orders, mark them ready for collection, and maintain their product inventory — all from the same app via a role-based login.

---

## Features

### Customer
- **Store discovery** — Browse nearby participating stores with ratings, distances, and open/closed status.
- **Product browsing** — Shop by category: Groceries, Liquor & Wine, Tobacco & Vapes, Lottery & Scratch Cards, Soft Drinks & Snacks.
- **Age-restricted items** — 18+ products (alcohol, tobacco, vapes, lottery) require an in-app confirmation before being added to cart.
- **Cart & checkout** — Adjust quantities, choose "Pay Online" or "Pay at Store on Collection", and place an order.
- **Order tracking** — Four-step status timeline: Order Received → Being Prepared → Ready for Collection → Collected.
- **Saved addresses** — Manage multiple UK collection addresses from home screen and profile.
- **Notifications & Chat** — Stubs present for future push notification and customer-shopkeeper messaging.

### Shopkeeper
- **Order management** — Incoming orders tab (sub-tabbed as Incoming / Ready) with per-order actions: Start Packing, Mark Ready, Print Receipt (thermal printer via Bluetooth/USB).
- **Order history** — Searchable list of completed orders with reprint support.
- **Inventory management** — View, edit, and add products with barcode, price, stock count, category, and age-restriction flag. Low-stock items are highlighted with a Restock shortcut.

### App-wide
- **Dual-role login** — Single login screen toggles between Customer mode and Shopkeeper mode.
- **OTP verification** — 4-digit code flow for registration and forgot-password, with a 30-second resend timer.
- **Localisation** — English (default), French, and Korean, switchable at runtime from Settings.
- **Light / Dark theme** — Material 3, system-aware, with an in-app toggle in Settings.
- **Responsive layout** — Tablet-aware home screen (breakpoint: 600 px width).

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Dart `^3.13.5`) |
| State management / DI / routing | [GetX](https://pub.dev/packages/get) `^4.6.6` |
| Image capture | [image_picker](https://pub.dev/packages/image_picker) `^1.1.2` |
| Font | Plus Jakarta Sans (Regular 400, Medium 500, SemiBold 600, Bold 700) |
| Icons | Material Icons + cupertino_icons `^1.0.8` |
| Linting | flutter_lints `^6.0.0` |

---

## Architecture

The app follows the GetX module pattern. Every feature is a self-contained directory under `lib/modules/` with three layers:

```
modules/<feature>/
  views/        # GetView<Controller> — presentational only
  controller/   # GetxController — reactive state and business logic
  binding/      # Bindings — lazy-injects controllers via Get.lazyPut
```

Navigation is name-based (`Get.toNamed` / `Get.offAllNamed`). Route arguments are typed objects passed through `Get.arguments`.

---

## Project Structure

```
multi_store/
├── lib/
│   ├── main.dart                        # App entry, GetMaterialApp setup
│   ├── routes/
│   │   ├── routes.dart                  # Named route constants
│   │   └── app_pages.dart               # GetPage registrations
│   ├── modules/
│   │   ├── auth/                        # Shared auth screens
│   │   │   ├── splash/
│   │   │   ├── login/
│   │   │   ├── register/
│   │   │   ├── forgot_password/
│   │   │   ├── otp_verification/
│   │   │   ├── reset_password/
│   │   │   └── settings/
│   │   ├── customer/                    # Customer-role screens
│   │   │   ├── home/                    # Store list + address picker
│   │   │   ├── store/                   # Store product listing
│   │   │   ├── product_details/         # Product detail + age gate
│   │   │   ├── cart/
│   │   │   ├── orders/
│   │   │   ├── order_tracking/
│   │   │   ├── profile/
│   │   │   ├── notification/            # Stub
│   │   │   └── chat/                    # Stub
│   │   └── shopkeeper/                  # Shopkeeper-role screens
│   │       ├── views/                   # Dashboard, Add/Edit Inventory
│   │       ├── controller/
│   │       └── binding/
│   ├── device_manager/
│   │   ├── device_manager.dart          # Tablet/desktop breakpoints
│   │   ├── screen_constants.dart        # MediaQuery snapshot + spacing
│   │   └── urls.dart                    # API endpoint constants
│   ├── languages/
│   │   ├── localization_service.dart
│   │   ├── en_us.dart
│   │   ├── fr_fr.dart
│   │   └── ko_kr.dart
│   └── utils/
│       ├── app_snackbar.dart            # Centralised GetX snackbar
│       ├── colors/app_colors.dart       # Brand colour palette
│       ├── theme/app_theme.dart         # Light + dark ThemeData
│       ├── image_utils/image_utils.dart # Product image URL constants
│       ├── common_button.dart
│       └── common_text_form_field.dart
├── assets/
│   ├── images/UK_Local_App_Icon.png
│   └── fonts/PlusJakartaSans/          # Four font weight files
├── android/
├── ios/
├── macos/
├── linux/
├── windows/
├── web/
├── test/
│   └── widget_test.dart
└── pubspec.yaml
```

---

## Setup & Installation

### Prerequisites

- Flutter SDK `>=3.13.5` — [install guide](https://docs.flutter.dev/get-started/install)
- Dart SDK (bundled with Flutter)
- Xcode (for iOS/macOS builds)
- Android Studio or the Android command-line tools (for Android builds)

### Install dependencies

```bash
flutter pub get
```

### Run on a connected device or emulator

```bash
# Check available devices
flutter devices

# Run (defaults to the first available device)
flutter run

# Run on a specific platform
flutter run -d android
flutter run -d ios
flutter run -d macos
flutter run -d chrome   # web
```

### Build a release

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS (requires a provisioning profile)
flutter build ios --release

# macOS
flutter build macos --release
```

### Run tests

```bash
flutter test
```

---

## Demo Credentials

The login screen is pre-filled with demo accounts. Use the role toggle on the login screen to switch between them, or select an account from the email suggestion dropdown.

| Role | Email | Password |
|---|---|---|
| Customer | `oliver.bennett@example.co.uk` | `password123` |
| Shopkeeper | `shopkeeper@ukstore.com` | `password123` |

No authentication backend exists — pressing Login navigates directly to the appropriate dashboard.

---

## Data Model

| Model | Key fields |
|---|---|
| `StoreModel` | id, name, address, distance, rating, imageUrl, isOpen |
| `ProductModel` | id, storeId, name, category, price, imageUrl, **isAgeRestricted**, description, stockCount |
| `CartItem` | product, quantity; computed `total` |
| `OrderModel` | orderId, storeName, items, totalAmount, paymentMethod, **status**, timestamp |

Product categories: Groceries, Liquor, Tobacco & Vapes, Lottery, Soft Drinks & Snacks.  
Order status lifecycle: `Received` → `Being Prepared` → `Ready for Collection` → `Collected`.

---

## API Integration (Planned)

The app defines endpoint constants in `lib/device_manager/urls.dart` pointing to `https://api.multistore-uk.example.com/v1`. No HTTP client is wired up yet; all data is in-memory. Planned endpoints include:

- `POST /auth/login`, `POST /auth/register`
- `GET /stores`, `GET /products`
- `POST /orders`, `GET /orders`
- `GET /user/profile`
- `POST /payment/process`
- `GET /admin/stats`
- `GET /shopkeeper/inventory`

---

## Localisation

Supported languages (switchable from **Settings → Language**):

| Language | Locale |
|---|---|
| English | `en_US` (default) |
| Français | `fr_FR` |
| 한국어 | `ko_KR` |

Translation strings live in `lib/languages/`. Add a new language by creating a `Map<String, String>` file and registering it in `LocalizationService`.
