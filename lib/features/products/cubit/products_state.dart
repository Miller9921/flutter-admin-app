import 'package:equatable/equatable.dart';

/// Base class for products states
abstract class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object?> get props => [];
}

/// Initial state when cubit is created
class ProductsInitial extends ProductsState {
  const ProductsInitial();
}

/// State when loading products
class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

/// State when products are loaded successfully
class ProductsLoaded extends ProductsState {
  final Map<String, dynamic> products;

  const ProductsLoaded(this.products);

  @override
  List<Object?> get props => [products];
}

/// State when an error occurs
class ProductsError extends ProductsState {
  final String message;

  const ProductsError(this.message);

  @override
  List<Object?> get props => [message];
}

/// State when a product is being created
class ProductCreating extends ProductsState {
  const ProductCreating();
}

/// State when a product is created successfully
class ProductCreated extends ProductsState {
  const ProductCreated();
}

/// State when a product is being updated
class ProductUpdating extends ProductsState {
  const ProductUpdating();
}

/// State when a product is updated successfully
class ProductUpdated extends ProductsState {
  const ProductUpdated();
}

/// State when a product is being deleted
class ProductDeleting extends ProductsState {
  const ProductDeleting();
}

/// State when a product is deleted successfully
class ProductDeleted extends ProductsState {
  const ProductDeleted();
}
