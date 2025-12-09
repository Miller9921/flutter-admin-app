import 'package:flutter/material.dart';
import '../../features/products/pages/products_page.dart';
import '../../features/products/pages/product_form_page.dart';

/// App router configuration
class AppRouter {
  static const String products = '/products';
  static const String productForm = '/products/form';

  /// Generate routes for the app
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case products:
        return MaterialPageRoute(
          builder: (_) => const ProductsPage(),
        );

      case productForm:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => ProductFormPage(
            product: args?['product'] as Map<String, dynamic>?,
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Route not found'),
            ),
          ),
        );
    }
  }

  /// Navigate to products page
  static void toProducts(BuildContext context) {
    Navigator.of(context).pushNamed(products);
  }

  /// Navigate to product form page
  static void toProductForm(BuildContext context, {String? productId}) {
    Navigator.of(context).pushNamed(
      productForm,
      arguments: {'productId': productId},
    );
  }
}
