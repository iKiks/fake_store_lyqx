import 'package:fake_store_lyqx/features/home/presentation/screens/home_screen.dart';
import 'package:fake_store_lyqx/features/home/presentation/screens/product_details_screen.dart';
import 'package:fake_store_lyqx/features/login/presentation/screens/login_screen.dart';
import 'package:fake_store_lyqx/features/splash/presentation/splash_screen.dart';
import 'package:fake_store_lyqx/features/wishlist/presentation/screens/wishlist_screen.dart';
import 'package:fake_store_lyqx/features/cart/presentation/screens/cart_screen.dart';
import 'package:fake_store_lyqx/lyqx_core.dart';

class AppRouter {
  /// Routes
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      ShellRoute(
        builder: (context, state, child) => RootShell(child: child),
        routes: [
          GoRoute(
            name: 'home',
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            name: 'wishlist',
            path: '/wishlist',
            builder: (context, state) => const WishlistScreen(),
          ),
          GoRoute(
            name: 'cart',
            path: '/cart',
            builder: (context, state) => const CartScreen(),
          ),
        ],
      ),

      GoRoute(
        name: 'splash',
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        name: 'login',
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        name: 'productDetails',
        path: '/product/:id',
        builder: (context, state) {
          final productId = int.parse(state.pathParameters['id']!);
          return ProductDetailsScreen(productId: productId);
        },
      ),
    ],
  );
}
