import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/products_cubit.dart';

/// Page for creating or editing a product
class ProductFormPage extends StatefulWidget {
  final Map<String, dynamic>? product;

  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _priceController;
  late final TextEditingController _stockController;

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.product?['name'] as String?,
    );
    _descriptionController = TextEditingController(
      text: widget.product?['description'] as String?,
    );
    _priceController = TextEditingController(
      text: widget.product?['price']?.toString(),
    );
    _stockController = TextEditingController(
      text: widget.product?['stock']?.toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: Use context.l10n when localization is configured
    // final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing
              ? 'Editar Producto' // TODO: l10n.editProduct
              : 'Nuevo Producto', // TODO: l10n.newProduct
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nombre', // TODO: l10n.name
                hintText: 'Ingrese el nombre del producto', // TODO: l10n.nameHint
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'El nombre es requerido'; // TODO: l10n.nameRequired
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Descripción', // TODO: l10n.description
                hintText: 'Ingrese la descripción', // TODO: l10n.descriptionHint
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'La descripción es requerida'; // TODO: l10n.descriptionRequired
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Precio', // TODO: l10n.price
                hintText: '0.00',
                prefixText: '\$ ',
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'El precio es requerido'; // TODO: l10n.priceRequired
                }
                final price = double.tryParse(value);
                if (price == null || price < 0) {
                  return 'Ingrese un precio válido'; // TODO: l10n.priceInvalid
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _stockController,
              decoration: const InputDecoration(
                labelText: 'Stock', // TODO: l10n.stock
                hintText: '0',
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'El stock es requerido'; // TODO: l10n.stockRequired
                }
                final stock = int.tryParse(value);
                if (stock == null || stock < 0) {
                  return 'Ingrese un stock válido'; // TODO: l10n.stockInvalid
                }
                return null;
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _handleSubmit,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  _isEditing
                      ? 'Actualizar' // TODO: l10n.update
                      : 'Crear', // TODO: l10n.create
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final productData = {
      'name': _nameController.text.trim(),
      'description': _descriptionController.text.trim(),
      'price': double.parse(_priceController.text.trim()),
      'stock': int.parse(_stockController.text.trim()),
    };

    final cubit = context.read<ProductsCubit>();

    if (_isEditing) {
      final productId = widget.product!['id'] as String;
      cubit.updateProduct(productId, productData);
    } else {
      cubit.createProduct(productData);
    }

    Navigator.of(context).pop();
  }
}
