class AppConstants {
  // API Base URL
  static const String baseUrl = 'https://0a5c4d256b3a.ngrok-free.app/api/v1';

  // API Endpoints
  static const String sendOtp = '/auth/send-otp';
  static const String verifyOtp = '/auth/verify-otp';
  static const String register = '/auth/register';
  static const String profile = '/auth/profile';
  static const String logout = '/auth/logout';

  // Categories
  static const String categories = '/categories';

  // Products
  static const String products = '/products';

  // Cart
  static const String cart = '/cart';
  static const String addToCart = '/cart/add';
  static const String updateCart = '/cart/update';
  static const String removeFromCart = '/cart/remove';
  static const String clearCart = '/cart/clear';

  // Wishlist
  static const String wishlist = '/wishlist';
  static const String addToWishlist = '/wishlist/add';
  static const String toggleWishlist = '/wishlist/toggle';
  static const String removeFromWishlist = '/wishlist/remove';
  static const String clearWishlist = '/wishlist/clear';

  // Orders
  static const String orders = '/orders';

  // Reviews
  static const String reviews = '/reviews';

  // Payments
  static const String createPayment = '/payments/create';
  static const String verifyPayment = '/payments/verify';
  static const String paymentHistory = '/payments/history';

  // Search
  static const String search = '/search';
  static const String searchSuggestions = '/search/suggestions';
  static const String trendingSearches = '/search/trending';

  // Banners
  static const String banners = '/banners';
  static const String bannerView = '/banners/:id/view';
  static const String bannerClick = '/banners/:id/click';

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String isLoggedInKey = 'is_logged_in';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';

  // App Settings
  static const String appName = 'TechExpreso Clothing';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  static const String appPackageName = 'com.techexpreso.clothing_app';
  static const String appStoreUrl = 'https://apps.apple.com/app/id123456789';
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=com.techexpreso.clothing_app';
  static const String privacyPolicyUrl =
      'https://techexpreso.com/privacy-policy';
  static const String termsOfServiceUrl =
      'https://techexpreso.com/terms-of-service';
  static const String supportEmail = 'support@techexpreso.com';
  static const String supportPhone = '+1234567890';
}
