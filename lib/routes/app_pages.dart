import 'package:get/get.dart';

import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/login_screen.dart';
import '../modules/auth/views/otp_verification_screen.dart';
import '../modules/auth/views/register_screen.dart';
import '../modules/auth/views/token_test_screen.dart';
import '../modules/cart/bindings/cart_binding.dart';
import '../modules/cart/views/cart_screen.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_screen.dart';
import '../modules/product/bindings/product_binding.dart';
import '../modules/product/views/product_details_screen.dart';
import '../modules/product/views/products_screen.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_screen.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_screen.dart';
import '../modules/wishlist/bindings/wishlist_binding.dart';
import '../modules/wishlist/views/wishlist_screen.dart';
import '../modules/order/bindings/order_binding.dart';
import '../modules/order/views/checkout_screen.dart';
import '../modules/order/views/order_details_screen.dart';
import '../modules/order/views/orders_screen.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    // Splash Route
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    
    // Auth Routes
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.OTP_VERIFICATION,
      page: () => const OtpVerificationScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.REGISTER,
      page: () => const RegisterScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.TOKEN_TEST,
      page: () => const TokenTestScreen(),
      binding: AuthBinding(),
    ),
    
    // Home Routes
    GetPage(
      name: Routes.HOME,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    
    // Product Routes
    GetPage(
      name: Routes.PRODUCTS,
      page: () => const ProductsScreen(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: Routes.PRODUCT_DETAILS,
      page: () => const ProductDetailsScreen(),
      binding: ProductBinding(),
    ),
    
    // Cart Routes
    GetPage(
      name: Routes.CART,
      page: () => const CartScreen(),
      binding: CartBinding(),
    ),
    
    // Wishlist Routes
    GetPage(
      name: Routes.WISHLIST,
      page: () => const WishlistScreen(),
      binding: WishlistBinding(),
    ),
    
    // Profile Routes
    GetPage(
      name: Routes.PROFILE,
      page: () => const ProfileScreen(),
      binding: ProfileBinding(),
    ),
    
    // Order Routes
    GetPage(
      name: Routes.CHECKOUT,
      page: () => const CheckoutScreen(),
      binding: OrderBinding(),
    ),
    GetPage(
      name: Routes.ORDERS,
      page: () => const OrdersScreen(),
      binding: OrderBinding(),
    ),
    GetPage(
      name: Routes.ORDER_DETAILS,
      page: () => const OrderDetailsScreen(),
      binding: OrderBinding(),
    ),
  ];
}
