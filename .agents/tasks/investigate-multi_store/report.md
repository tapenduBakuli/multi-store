# Investigation Report: multi_store

## Summary

`multi_store` is a Flutter mobile app targeting UK convenience stores and off-licences. It implements a **Click & Collect** ordering platform under the brand name **"UK Local – 15-Min Click & Collect"**, connecting two distinct user roles: **customers** who browse nearby participating stores and place orders, and **shopkeepers** who manage incoming orders and inventory. The app is currently a prototype: all data is hard-coded in-memory (no backend integration), but the architecture and URL constants are structured for a future REST API at `https://api.multistore-uk.example.com/v1`.

---

## Evidence

### Tech Stack

**File: `pubspec.yaml`**
- Flutter SDK (`^3.13.5`, which requires Dart `^3.13.5`)
- **GetX** (`get: ^4.6.6`) — state management, navigation/routing, and dependency injection
- `image_picker: ^1.1.2` — camera/gallery capture for registration photo uploads
- `cupertino_icons: ^1.0.8` — iOS-style icon set
- Custom font: **Plus Jakarta Sans** (four weights: 400, 500, 600, 700), bundled under `assets/fonts/`
- One app icon asset: `assets/images/UK_Local_App_Icon.png`
- Dev: `flutter_lints ^6.0.0`, `flutter_test`

### Architecture

The project follows **GetX's MVC/module pattern** strictly:

```
lib/
  main.dart                      # App entry point, GetMaterialApp setup
  routes/
    routes.dart                  # Route name constants
    app_pages.dart               # GetPage registrations (page + binding pairs)
  modules/
    auth/                        # Shared auth screens (both roles)
      splash/   login/   register/   forgot_password/
      otp_verification/   reset_password/   settings/
    customer/                    # Customer-role screens
      home/   store/   product_details/   cart/
      orders/   order_tracking/   profile/   notification/   chat/
    shopkeeper/                  # Shopkeeper-role screens
      (binding/, controller/, views/ flat — no sub-module folders)
  device_manager/
    device_manager.dart          # isTablet/isDesktop breakpoint helpers
    screen_constants.dart        # MediaQuery snapshot + spacing constants
    urls.dart                    # API endpoint constants (unused at runtime)
  languages/
    localization_service.dart    # GetX Translations wrapper
    en_us.dart  fr_fr.dart  ko_kr.dart
  utils/
    app_snackbar.dart            # Centralised GetX snackbar helper
    colors/app_colors.dart       # Brand colour palette (light + dark)
    theme/app_theme.dart         # Material 3 light + dark ThemeData
    common_button.dart
    common_text_form_field.dart
    image_utils/image_utils.dart # Unsplash URL constants for product images
    text_utils/text_utils.dart
```

Each module uses the GetX triad:
- `views/` — `GetView<Controller>` widgets (purely presentational)
- `controller/` — `GetxController` subclasses (all logic and reactive state)
- `binding/` — `Bindings` subclasses (lazy-inject controllers via `Get.lazyPut`)

**File: `lib/main.dart`**  
Entry point wraps the entire tree in `LayoutBuilder` to call `ScreenConstants.init(context)` before `GetMaterialApp`. Splash route is the initial route; the splash controller redirects to login after 2 seconds.

### Routing

**File: `lib/routes/routes.dart`** — 19 named routes.  
**File: `lib/routes/app_pages.dart`** — 19 `GetPage` registrations.

Navigation is entirely name-based via `Get.toNamed` / `Get.offAllNamed`. Arguments are passed through `Get.arguments` (typed with `is` checks in `onInit`).

### Data Models

**File: `lib/modules/customer/home/model/store_model.dart`**  
Four models live here:
- `StoreModel` — id, name, address, distance, rating, imageUrl, isOpen
- `ProductModel` — id, storeId, name, category, price, imageUrl, isAgeRestricted, description, stockCount
- `CartItem` — wraps ProductModel + quantity; computes `total`
- `OrderModel` — orderId, storeName, items, totalAmount, paymentMethod, mutable `status`, timestamp

No persistence layer exists; instances are constructed inline in controllers.

### User Roles & Flows

**File: `lib/modules/auth/login/controller/login_controller.dart`**  
Login has a `isShopkeeperMode` toggle. Two pre-filled credential sets exist for demo purposes:
- Customer: `oliver.bennett@example.co.uk` → navigates to `/home`
- Shopkeeper: `shopkeeper@ukstore.com` → navigates to `/shopkeeper-dashboard`

**Customer flow:**  
Splash → Login/Register → Home (store list) → Store Details (product browsing) → Product Details (age-verification gate) → Cart → Orders → Order Tracking → (Chat stub)

**Shopkeeper flow:**  
Login → Shopkeeper Dashboard (3 tabs: Incoming Orders, Order History, Inventory) → Edit/Add Inventory

**File: `lib/modules/auth/register/controller/register_controller.dart`**  
Registration captures different fields depending on the role toggle (Customer vs Shopkeeper). Image capture (camera or gallery) is used for ID photo, shopfront photo, and premises licence photo. After submission, navigates to OTP verification.

**File: `lib/modules/auth/otp_verification/controller/otp_verification_controller.dart`**  
4-digit OTP with a 30-second resend timer. Accepts `flow` argument (`register` or `forgot_password`) and routes accordingly.

### Key Feature Implementations

**Cart & Orders** (`cart_controller.dart`, `orders_controller.dart`)  
Cart items are passed as route arguments from `StoreController`. Quantity increment/decrement with auto-remove at zero. Two payment methods: `online` or `pay_at_store`. `placeOrder()` currently shows a snackbar and navigates to orders (no real API call).

**Age-Restricted Items** (`product_controller.dart`, `store_controller.dart`)  
`ProductModel.isAgeRestricted` flags alcohol, tobacco, vapes, and lottery items. On the store listing, tapping `+` on an age-restricted product navigates to Product Details instead of adding directly to cart. The Product Details screen shows an 18+ confirmation checkbox. Shopkeeper order cards show a "Verify 18+ Photo ID at collection" banner.

**Shopkeeper Dashboard** (`shopkeeper_controller.dart`, `shopkeeper_dashboard_view.dart`)  
Three-tab UI: Orders (sub-tabbed as Incoming/Ready), History, Inventory. All data is static. Supports print receipt (shows snackbar simulating Bluetooth/USB thermal printer), mark ready, start packing, and restock actions.

**Inventory Management** (`add_inventory_controller.dart`, `edit_inventory_controller.dart`)  
Add/edit product forms with category dropdown (Groceries, Liquor, Tobacco & Vapes, Lottery, Soft Drinks & Snacks) and age-restriction toggle.

**Localisation** (`localization_service.dart`, `en_us.dart`, `fr_fr.dart`, `ko_kr.dart`)  
GetX `Translations` with English (default), French, and Korean. Settings screen can switch locale at runtime.

**Theming** (`app_theme.dart`, `app_colors.dart`)  
Material 3, system-aware light/dark. Brand primary is `#15803D` (green). Settings screen exposes a dark mode toggle. Font family is Plus Jakarta Sans throughout.

**Responsive Layout** (`device_manager.dart`, `home_tablet_view.dart`)  
`DeviceManager.isTablet(width)` returns true for `width >= 600`. Home screen renders a separate `HomeTabletView` on tablets. No other screens have tablet variants.

### Platform Support

**Files: `android/`, `ios/`, `linux/`, `macos/`, `web/`, `windows/`**  
Standard Flutter multi-platform scaffold is present. iOS uses CocoaPods (Podfile.lock present). Android uses Gradle KTS. No platform-specific code beyond generated boilerplate.

### API Constants (Unused)

**File: `lib/device_manager/urls.dart`**  
Declares a base URL and 10 endpoint constants for a future backend (`/auth/login`, `/auth/register`, `/stores`, `/products`, `/categories`, `/orders`, `/user/profile`, `/payment/process`, `/admin/stats`, `/shopkeeper/inventory`). None are called at runtime.

### Tests

**File: `test/widget_test.dart`**  
Single auto-generated widget smoke test from `flutter create`. No feature-level tests exist.

---

## Conclusions

The project is a well-structured **UI prototype** of a UK Click & Collect convenience store app. The architecture is clean and consistent: GetX bindings/controllers/views everywhere, a clear module boundary between customer and shopkeeper roles, and a sensible route graph.

### Gaps / Recommendations

1. **No backend integration.** All data is hard-coded. The URL constants in `urls.dart` are defined but never used. Connecting the app to a real API is the largest outstanding task.
2. **No persistence.** Cart state is passed through route arguments and lost on navigation. User session, saved addresses, and order history are all in-memory.
3. **Chat and Notification stubs.** `ChatController` and `NotificationController` have empty bodies — these features are UI shells only.
4. **Single widget test.** The test suite covers nothing real. Unit tests for controllers and integration tests for the checkout flow would be high value.
5. **Validation commented out.** `RegisterController.register()` has its input validation commented out, meaning the form accepts empty submissions in the prototype.
6. **Age-verification is UI-only.** The `isAgeConfirmed` checkbox exists but doesn't connect to any real ID verification service.
7. **Tablet responsiveness is partial.** Only `HomeView` has a tablet layout. All other screens use the phone layout on tablets.
8. **Admin role present in strings but not in UI.** `en_us.dart` defines `role_admin` and `admin_dashboard` keys; `urls.dart` has an `adminDashboardEndpoint`; but no admin module or route exists.
