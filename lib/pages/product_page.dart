import 'package:flutter/material.dart';
import '../data/product_data.dart';
import '../models/product_model.dart';
import '../widgets/category_button.dart';
import '../widgets/product_card.dart';
import 'checkout_page.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  int selectedIndex = 0;
  int currentNavIndex = 0;

  Set<Product> favorites = {};
  List<Product> cart = [];

  List<Product> get filteredProducts {
    if (selectedIndex == 1) {
      return products.where((p) => p.category == 'Motherboard').toList();
    }
    if (selectedIndex == 2) {
      return products.where((p) => p.category == 'Processor').toList();
    }
    if (selectedIndex == 3) {
      return products.where((p) => p.category == 'Memory').toList();
    }
    if (selectedIndex == 4) {
      return products.where((p) => p.category == 'Storage').toList();
    }
    if (selectedIndex == 5) {
      return products.where((p) => p.category == 'Graphics Card').toList();
    }
    if (selectedIndex == 6) {
      return products.where((p) => p.category == 'Power Supply').toList();
    }
    if (selectedIndex == 7) {
      return products.where((p) => p.category == 'Case').toList();
    }

    return products;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Page'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CheckoutPage(cartItems: cart),
                    ),
                  );
                },
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${cart.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),

      body: currentNavIndex == 0 ? buildHome() : buildFavorites(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentNavIndex,
        onTap: (index) {
          setState(() {
            currentNavIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }

  Widget buildHome() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CategoryButton(
              title: 'All',
              isSelected: selectedIndex == 0,
              onTap: () {
                setState(() {
                  selectedIndex = 0;
                });
              },
            ),
            CategoryButton(
              title: 'Motherboard',
              isSelected: selectedIndex == 1,
              onTap: () {
                setState(() {
                  selectedIndex = 1;
                });
              },
            ),
            CategoryButton(
              title: 'Processor',
              isSelected: selectedIndex == 2,
              onTap: () {
                setState(() {
                  selectedIndex = 2;
                });
              },
            ),
            CategoryButton(
              title: 'Memory',
              isSelected: selectedIndex == 3,
              onTap: () {
                setState(() {
                  selectedIndex = 3;
                });
              },
            ),
            CategoryButton(
              title: 'Storage',
              isSelected: selectedIndex == 4,
              onTap: () {
                setState(() {
                  selectedIndex = 4;
                });
              },
            ),
            CategoryButton(
              title: 'Graphics Card',
              isSelected: selectedIndex == 5,
              onTap: () {
                setState(() {
                  selectedIndex = 5;
                });
              },
            ),
            CategoryButton(
              title: 'Power Supply',
              isSelected: selectedIndex == 6,
              onTap: () {
                setState(() {
                  selectedIndex = 6;
                });
              },
            ),
            CategoryButton(
              title: 'Case',
              isSelected: selectedIndex == 7,
              onTap: () {
                setState(() {
                  selectedIndex = 7;
                });
              },
            ),
          ],
        ),
        Expanded(
          child: GridView.builder(
            itemCount: filteredProducts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              Product product = filteredProducts[index];
              return ProductCard(
                product: product,
                isFavorite: favorites.contains(product),
                onFavorite: () {
                  setState(() {
                    if (favorites.contains(product)) {
                      favorites.remove(product);
                    } else {
                      favorites.add(product);
                    }
                  });
                },
                onAddToCart: () {
                  setState(() {
                    cart.add(product);
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${product.name} added to cart'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget buildFavorites() {
    // 1. Check if the favorites set is empty
    if (favorites.isEmpty) {
      // 2. Return a clean, centered empty state UI
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No favorites yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the heart on a product to save it here.',
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }

    // 3. If not empty, return the existing GridView
    return GridView.builder(
      itemCount: favorites.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        Product product = favorites.elementAt(index);
        return ProductCard(
          product: product,
          isFavorite: true,
          onFavorite: () {
            setState(() {
              favorites.remove(product);
            });
          },
          onAddToCart: () {
            setState(() {
              cart.add(product);
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${product.name} added to cart'),
                duration: const Duration(seconds: 1),
              ),
            );
          },
        );
      },
    );
  }
}
