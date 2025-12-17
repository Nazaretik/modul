import 'package:flutter/material.dart';

void main() {
  runApp(const ShopApp());
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Магазин',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ShopScreen(),
    );
  }
}

class Product {
  final String name;
  final String description;
  final String imageUrl;
  final double price;

  Product({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
  });
}

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final List<Product> _products = [
    Product(
      name: 'Смартфон',
      description: 'Флагманський смартфон з потрійною камерою',
      imageUrl: 'https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?w=400',
      price: 24999.99,
    ),
    Product(
      name: 'Ноутбук',
      description: 'Ігровий ноутбук з RTX 4060',
      imageUrl: 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w-400',
      price: 45999.99,
    ),
    Product(
      name: 'Навушники',
      description: 'Бездротові навушники з шумозаглушенням',
      imageUrl: 'https://images.unsplash.com/photo-1585298723688-9c6e5dc9e9f0?w=400',
      price: 6999.99,
    ),
    Product(
      name: 'Смарт-годинник',
      description: 'Смарт-годинник з моніторингом здоров\'я',
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
      price: 12999.99,
    ),
    Product(
      name: 'Планшет',
      description: 'Планшет з дисплеєм 11 дюймів',
      imageUrl: 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=400',
      price: 18999.99,
    ),
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageUrlController = TextEditingController();

  final Set<int> _selectedItems = {};

  void _addProduct() {
    if (_formKey.currentState!.validate()) {
      final newProduct = Product(
        name: _nameController.text,
        description: _descriptionController.text,
        imageUrl: _imageUrlController.text.isNotEmpty
            ? _imageUrlController.text
            : 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
        price: double.tryParse(_priceController.text) ?? 0.0,
      );

      setState(() {
        _products.add(newProduct);
        _nameController.clear();
        _descriptionController.clear();
        _priceController.clear();
        _imageUrlController.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Товар "${newProduct.name}" додано!'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _toggleSelection(int index) {
    setState(() {
      if (_selectedItems.contains(index)) {
        _selectedItems.remove(index);
      } else {
        _selectedItems.add(index);
      }
    });
  }

  void _removeSelected() {
    setState(() {
      // Видаляємо в зворотньому порядку, щоб уникнути проблем з індексами
      final indicesToRemove = _selectedItems.toList()..sort((a, b) => b.compareTo(a));
      for (final index in indicesToRemove) {
        _products.removeAt(index);
      }
      _selectedItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Магазин'),
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
        actions: [
          if (_selectedItems.isNotEmpty)
            IconButton(
              onPressed: _removeSelected,
              icon: const Icon(Icons.delete),
              tooltip: 'Видалити обрані',
            ),
        ],
      ),
      body: Column(
        children: [
          // Форма для додавання нового товару
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              border: Border.all(color: Colors.blue[100]!),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(16),
              ),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Text(
                    'Додати новий товар',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.blue[900],
                        ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Назва товару',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.shopping_bag),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Введіть назву товару';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Опис товару',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.description),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Введіть опис товару';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _priceController,
                          decoration: const InputDecoration(
                            labelText: 'Ціна',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.attach_money),
                          ),
                          keyboardType:
                              const TextInputType.numberWithOptions(decimal: true),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Введіть ціну';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Введіть коректне число';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextFormField(
                          controller: _imageUrlController,
                          decoration: const InputDecoration(
                            labelText: 'URL зображення (опційно)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.image),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: _addProduct,
                    icon: const Icon(Icons.add),
                    label: const Text('Додати товар'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Список товарів
          Expanded(
            child: ListView.separated(
              itemCount: _products.length,
              separatorBuilder: (context, index) => Divider(
                height: 2,
                thickness: 2,
                color: Colors.grey[300],
                indent: 16,
                endIndent: 16,
              ),
              itemBuilder: (context, index) {
                final product = _products[index];
                final isSelected = _selectedItems.contains(index);

                return ListTile(
                  onTap: () => _toggleSelection(index),
                  selected: isSelected,
                  selectedTileColor: Colors.blue[50],
                  leading: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: NetworkImage(product.imageUrl),
                        fit: BoxFit.cover,
                      ),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    // Віджет перед основним вмістом (зліва)
                    child: isSelected
                        ? Container(
                            color: Colors.blue.withOpacity(0.6),
                            child: const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 30,
                            ),
                          )
                        : null,
                  ),
                  title: Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.description),
                      const SizedBox(height: 4),
                      Text(
                        '${product.price.toStringAsFixed(2)} грн',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  // Віджет після основного вмісту (справа)
                  trailing: Container(
                    width: 80,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.red[50] : Colors.grey[50],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? Colors.red : Colors.grey[300]!,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber[600],
                          size: 20,
                        ),
                        Text(
                          '${4.5 + (index % 5) * 0.1}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.red : Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Панель інформації про вибір
          if (_selectedItems.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.blue[100],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Обрано товарів: ${_selectedItems.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'Сума: ${_calculateTotalPrice()} грн',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  String _calculateTotalPrice() {
    double total = 0;
    for (final index in _selectedItems) {
      total += _products[index].price;
    }
    return total.toStringAsFixed(2);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }
}

