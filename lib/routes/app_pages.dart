import 'package:get/get.dart';
import 'routes.dart';

import '../modules/auth/splash/views/splash_view.dart';
import '../modules/auth/splash/binding/splash_binding.dart';
import '../modules/auth/login/views/login_view.dart';
import '../modules/auth/login/binding/login_binding.dart';
import '../modules/auth/register/views/register_view.dart';
import '../modules/auth/register/binding/register_binding.dart';
import '../modules/auth/forgot_password/views/forgot_password_view.dart';
import '../modules/auth/forgot_password/binding/forgot_password_binding.dart';
import '../modules/auth/otp_verification/views/otp_verification_view.dart';
import '../modules/auth/otp_verification/binding/otp_verification_binding.dart';
import '../modules/auth/reset_password/views/reset_password_view.dart';
import '../modules/auth/reset_password/binding/reset_password_binding.dart';
import '../modules/customer/home/views/home_view.dart';
import '../modules/customer/home/binding/home_binding.dart';
import '../modules/customer/store/views/store_details_view.dart';
import '../modules/customer/store/binding/store_binding.dart';
import '../modules/customer/product_details/views/product_details_view.dart';
import '../modules/customer/product_details/binding/product_binding.dart';
import '../modules/customer/cart/views/cart_view.dart';
import '../modules/customer/cart/binding/cart_binding.dart';
import '../modules/customer/orders/views/orders_view.dart';
import '../modules/customer/orders/binding/orders_binding.dart';
import '../modules/customer/order_tracking/views/order_tracking_view.dart';
import '../modules/customer/order_tracking/binding/order_tracking_binding.dart';
import '../modules/shopkeeper/views/shopkeeper_dashboard_view.dart';
import '../modules/shopkeeper/binding/shopkeeper_binding.dart';
import '../modules/shopkeeper/views/edit_inventory_view.dart';
import '../modules/shopkeeper/views/add_inventory_view.dart';
import '../modules/auth/settings/views/settings_view.dart';
import '../modules/auth/settings/binding/settings_binding.dart';
import '../modules/customer/profile/views/profile_view.dart';
import '../modules/customer/profile/binding/profile_binding.dart';
import '../modules/customer/notification/views/notification_view.dart';
import '../modules/customer/notification/binding/notification_binding.dart';
import '../modules/customer/chat/views/chat_view.dart';
import '../modules/customer/chat/binding/chat_binding.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: Routes.forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: Routes.otpVerification,
      page: () => const OtpVerificationView(),
      binding: OtpVerificationBinding(),
    ),
    GetPage(
      name: Routes.resetPassword,
      page: () => const ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.storeDetails,
      page: () => const StoreDetailsView(),
      binding: StoreBinding(),
    ),
    GetPage(
      name: Routes.productDetails,
      page: () => const ProductDetailsView(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: Routes.cart,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: Routes.orders,
      page: () => const OrdersView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: Routes.orderTracking,
      page: () => const OrderTrackingView(),
      binding: OrderTrackingBinding(),
    ),
    GetPage(
      name: Routes.shopkeeperDashboard,
      page: () => const ShopkeeperDashboardView(),
      binding: ShopkeeperBinding(),
    ),
    GetPage(
      name: Routes.editInventory,
      page: () => const EditInventoryView(),
      binding: ShopkeeperBinding(),
    ),
    GetPage(
      name: Routes.addInventory,
      page: () => const AddInventoryView(),
      binding: ShopkeeperBinding(),
    ),
    GetPage(
      name: Routes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: Routes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: Routes.notification,
      page: () => const NotificationView(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: Routes.chat,
      page: () => const ChatView(),
      binding: ChatBinding(),
    ),
  ];
}
