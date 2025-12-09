import 'package:flutter/material.dart';
import '../extensions/context_extensions.dart';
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
          builder: (context) => Scaffold(
            body: Center(
              child: Text(context.l10n.error),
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
  static void toProductForm(BuildContext context, {Map<String, dynamic>? product}) {
    Navigator.of(context).pushNamed(
      productForm,
      arguments: {'product': product},
    );
  }
}
