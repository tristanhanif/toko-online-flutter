class AppRoutes {
  // Nama route (untuk goNamed/pushNamed)
  static const String login = 'login';
  static const String register = 'register';
  static const String products = 'products';
  static const String productsDetailName = 'products-detail';
  static const String profile = 'profile';
  static const String productData = 'data-product';
  static const String addProduct = 'add';
  static const String editProduct = 'edit';
  static const String cart = 'cart';
  static const String checkoutName = 'checkout';

  // Path route (hindari hardcode di banyak tempat)
  static const String loginPath = '/login';
  static const String registerPath = '/register';
  static const String productsPath = '/products';
  static const String productsDetailPath = ':id';
  static const String profilePath = '/profile';
  static const String productDataPath = '/data-product';
  static const String addProductPath = 'add';
  static const String editProductPath = 'edit/:id';
  static const String cartPath = '/cart';
  static const String checkoutPath = '/checkout';
}
