import 'package:go_router/go_router.dart';
import 'package:smk_product_app/pages/cart_pages.dart';
import 'package:smk_product_app/pages/checkout_page.dart';
import 'package:smk_product_app/pages/dataProduct.dart';
import 'package:smk_product_app/pages/formProduct.dart';
import 'package:smk_product_app/pages/login.dart';
import 'package:smk_product_app/pages/register.dart';
import 'package:smk_product_app/services/auth_service.dart';
// import 'package:smk_product_app/services/auth_service.dart';
import '../pages/home_page.dart';
import '../pages/detail_page.dart';
import '../pages/profile_page.dart';
import 'app_routes.dart';
import '../pages/not_found_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.productsPath,
  errorBuilder: (context, state) => const NotFoundPage(),
  redirect: (context, state) {
    final isLoggedIn = AuthService.getCurrentUserEmail() != null;
    final isLoggingIn = state.matchedLocation == AppRoutes.loginPath;
    final isRegistering = state.matchedLocation == AppRoutes.registerPath;

    // Jika user belum login dan mencoba akses halaman selain login/register
    if (!isLoggedIn && !isLoggingIn && !isRegistering) {
      return AppRoutes.loginPath;
    }

    // // Jika user sudah login dan mencoba akses login/register, redirect ke products
    if (isLoggedIn && (isLoggingIn || isRegistering)) {
      return AppRoutes.productsPath;
    }

    // Jika tidak ada kondisi di atas, biarkan tetap di halaman saat ini
    return null;
  },
  routes: [
    // Login Route
    GoRoute(
      name: AppRoutes.login,
      path: AppRoutes.loginPath,
      builder: (context, state) => const LoginPage(),
    ),

    // Register Route
    GoRoute(
      name: AppRoutes.register,
      path: AppRoutes.registerPath,
      builder: (context, state) => const RegisterPage(),
    ),

    // Home/Products Routes
    GoRoute(
      name: AppRoutes.products,
      path: AppRoutes.productsPath,
      builder: (context, state) => const HomePage(),
      routes: [
        GoRoute(
          name: AppRoutes.productsDetailName,
          path: AppRoutes.productsDetailPath, // ':id'
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return DetailPage(productId: id);
          },
        ),
      ],
    ),

    // Profile Route
    GoRoute(
      name: AppRoutes.profile,
      path: AppRoutes.profilePath,
      builder: (context, state) => const ProfilePage(),
    ),

    // Product Data Management Routes
    GoRoute(
      path: AppRoutes.productDataPath,
      name: AppRoutes.productData,
      builder: (context, state) => DataProductPage(),
      routes: [
        GoRoute(
          path: AppRoutes.addProductPath,
          name: AppRoutes.addProduct,
          builder: (context, state) => FormProductPage(),
        ),
        GoRoute(
          path: AppRoutes.editProductPath,
          name: AppRoutes.editProduct,
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return FormProductPage(productId: id);
          },
        ),
      ],
    ),

    // Cart Route
    GoRoute(
      path: AppRoutes.cartPath,
      name: AppRoutes.cart,
      builder: (context, state) => CartPage(),
    ),
    GoRoute(
      name: AppRoutes.checkoutName,
      path: AppRoutes.checkoutPath,
      builder: (context, state) => const CheckoutPage(), // Placeholder
    ),
  ],
);
