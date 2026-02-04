import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'models/menu_item.dart';
import 'services/cart_service.dart';
import 'cart_page.dart';
import 'product_detail_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedCategory = 'Tous';

  final List<String> _categories = [
    'Tous',
    'Pizza',
    'Burger',
    'Poulet',
    'Salade',
    'Boissons',
  ];

  final List<MenuItem> _menuItems = [
    // Pizzas
    MenuItem(
      id: '1',
      name: 'Pizza Margherita',
      description: 'Sauce tomate, mozzarella, basilic frais',
      price: 12.99,
      imageUrl: 'https://picsum.photos/id/326/400/300',
      category: 'Pizza',
    ),
    MenuItem(
      id: '2',
      name: 'Pizza Quatre Fromages',
      description: 'Mozzarella, gorgonzola, parmesan, chèvre',
      price: 14.99,
      imageUrl: 'https://picsum.photos/id/365/400/300',
      category: 'Pizza',
    ),
    MenuItem(
      id: '3',
      name: 'Pizza Pepperoni',
      description: 'Sauce tomate, mozzarella, pepperoni épicé',
      price: 13.99,
      imageUrl: 'https://picsum.photos/id/431/400/300',
      category: 'Pizza',
    ),
    // Burgers
    MenuItem(
      id: '4',
      name: 'Burger Royal Gourmet',
      description: 'Avec du bœuf premium et sauce à la truffe',
      price: 14.99,
      imageUrl: 'https://picsum.photos/id/292/400/300',
      category: 'Burger',
    ),
    MenuItem(
      id: '5',
      name: 'Burger Classique',
      description: 'Bœuf, salade, tomate, oignon, sauce maison',
      price: 11.99,
      imageUrl: 'https://picsum.photos/id/102/400/300',
      category: 'Burger',
    ),
    MenuItem(
      id: '6',
      name: 'Burger Bacon',
      description: 'Double bœuf, bacon croustillant, cheddar',
      price: 15.99,
      imageUrl: 'https://picsum.photos/id/103/400/300',
      category: 'Burger',
    ),
    // Poulet
    MenuItem(
      id: '7',
      name: 'Poulet Grillé',
      description: 'Poulet mariné aux herbes, légumes grillés',
      price: 13.99,
      imageUrl: 'https://picsum.photos/id/104/400/300',
      category: 'Poulet',
    ),
    MenuItem(
      id: '8',
      name: 'Nuggets de Poulet',
      description: '10 pièces avec sauce au choix',
      price: 8.99,
      imageUrl: 'https://picsum.photos/id/163/400/300',
      category: 'Poulet',
    ),
    MenuItem(
      id: '9',
      name: 'Wrap Poulet César',
      description: 'Poulet grillé, salade césar, parmesan',
      price: 10.99,
      imageUrl: 'https://picsum.photos/id/225/400/300',
      category: 'Poulet',
    ),
    // Salades
    MenuItem(
      id: '10',
      name: 'Salade César',
      description: 'Laitue romaine, poulet, croûtons, parmesan',
      price: 9.99,
      imageUrl: 'https://picsum.photos/id/429/400/300',
      category: 'Salade',
    ),
    MenuItem(
      id: '11',
      name: 'Salade Grecque',
      description: 'Tomates, concombre, feta, olives, oignon',
      price: 8.99,
      imageUrl: 'https://picsum.photos/id/488/400/300',
      category: 'Salade',
    ),
    // Boissons
    MenuItem(
      id: '12',
      name: 'Coca-Cola',
      description: '33cl',
      price: 2.50,
      imageUrl: 'https://picsum.photos/id/225/400/300',
      category: 'Boissons',
    ),
    MenuItem(
      id: '13',
      name: 'Jus d\'Orange Frais',
      description: 'Pressé à la minute, 25cl',
      price: 4.50,
      imageUrl: 'https://picsum.photos/id/312/400/300',
      category: 'Boissons',
    ),
    MenuItem(
      id: '14',
      name: 'Eau Minérale',
      description: '50cl',
      price: 1.50,
      imageUrl: 'https://picsum.photos/id/395/400/300',
      category: 'Boissons',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<MenuItem> get _filteredItems {
    if (_selectedCategory == 'Tous') {
      return _menuItems;
    }
    return _menuItems
        .where((item) => item.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Menu',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Consumer<CartService>(
            builder: (context, cart, child) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.shopping_bag_outlined,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartPage(),
                        ),
                      );
                    },
                  ),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          '${cart.itemCount}',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ).animate().scale(duration: 200.ms),
                    ),
                ],
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.orange,
          labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          unselectedLabelStyle: GoogleFonts.poppins(),
          onTap: (index) {
            setState(() {
              _selectedCategory = _categories[index];
            });
          },
          tabs: _categories.map((category) => Tab(text: category)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _categories.map((category) {
          return _buildMenuList();
        }).toList(),
      ),
    );
  }

  Widget _buildMenuList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _filteredItems.length,
      itemBuilder: (context, index) {
        return _buildMenuItem(_filteredItems[index], index);
      },
    );
  }

  Widget _buildMenuItem(MenuItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailPage(menuItem: item),
                ),
              );
            },
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              child: Stack(
                children: [
                  Image.network(
                    item.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 180,
                      color: Colors.grey[200],
                      child: const Icon(
                        Icons.broken_image,
                        size: 50,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.info_outline,
                        color: Colors.orange,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.category,
                        style: GoogleFonts.poppins(
                          color: Colors.orange,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  item.description,
                  style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${item.price.toStringAsFixed(2)} €',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                    Consumer<CartService>(
                      builder: (context, cart, child) {
                        final isInCart = cart.isInCart(item.id);
                        final quantity = cart.getQuantity(item.id);

                        return isInCart
                            ? Container(
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.remove,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        cart.updateQuantity(
                                          item.id,
                                          quantity - 1,
                                        );
                                      },
                                    ),
                                    Text(
                                      '$quantity',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.add,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        cart.updateQuantity(
                                          item.id,
                                          quantity + 1,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ).animate().scale(duration: 200.ms)
                            : ElevatedButton.icon(
                                onPressed: () {
                                  cart.addItem(item);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '${item.name} ajouté au panier',
                                        style: GoogleFonts.poppins(),
                                      ),
                                      duration: const Duration(seconds: 1),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 12,
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.add_shopping_cart,
                                  size: 20,
                                ),
                                label: Text(
                                  'Ajouter',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (100 * index).ms).slideY(begin: 0.1);
  }
}
