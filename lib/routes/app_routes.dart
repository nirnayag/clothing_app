part of 'app_pages.dart';

abstract class Routes {
  // Splash Route
  static const SPLASH = '/splash';
  
  // Auth Routes
  static const LOGIN = '/login';
  static const OTP_VERIFICATION = '/otp-verification';
  static const REGISTER = '/register';
  static const TOKEN_TEST = '/token-test';
  
  // Home Routes
  static const HOME = '/home';
  
  // Product Routes
  static const PRODUCTS = '/products';
  static const PRODUCT_DETAILS = '/product-details';
  
  // Cart Routes
  static const CART = '/cart';
  
  // Wishlist Routes
  static const WISHLIST = '/wishlist';
  
  // Profile Routes
  static const PROFILE = '/profile';
  
  // Order Routes
  static const CHECKOUT = '/checkout';
  static const ORDERS = '/orders';
  static const ORDER_DETAILS = '/order-details';
}
