import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'login_page.dart';
import 'menu_page.dart';
import 'cart_page.dart';
import 'favorites_page.dart';
import 'search_page.dart';
import 'contact_page.dart';
import 'reservation_page.dart';
import 'services/cart_service.dart';
import 'models/menu_item.dart';
import 'about_page.dart';

class RestaurantHomePage extends StatefulWidget {
  const RestaurantHomePage({super.key});

  @override
  State<RestaurantHomePage> createState() => _RestaurantHomePageState();
}

class _RestaurantHomePageState extends State<RestaurantHomePage> {
  final List<String> imgList = [
    'https://picsum.photos/id/292/800/450',
    'https://picsum.photos/id/102/800/450',
    'https://picsum.photos/id/103/800/450',
    'https://picsum.photos/id/104/800/450',
    'https://picsum.photos/id/163/800/450',
  ];

  int _currentIndex = 0;
  late PageController _pageController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0, viewportFraction: 0.85);
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentIndex < imgList.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentIndex,
          duration: const Duration(milliseconds: 800),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchBar(),
                _buildBanner(),
                _buildCategories(),
                _buildSectionHeader("Special Offers"),
                _buildOffersList(),
                _buildSectionHeader("Popular Dishes"),
                _buildPopularDishes(),
                _buildFooter(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      floating: true,
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.white,
      expandedHeight: 80,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Livrer à",
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
          ),
          Row(
            children: [
              const Icon(Icons.location_on, color: Colors.orange, size: 16),
              const SizedBox(width: 4),
              Text(
                "Conakry, Guinée",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down, color: Colors.black),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.calendar_month_outlined, color: Colors.black),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ReservationPage()),
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.contact_support_outlined, color: Colors.black),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ContactPage()),
            );
          },
        ),
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.black),
              onPressed: () {},
            ),
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(minWidth: 8, minHeight: 8),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    // Liste de tous les plats pour la recherche
    final List<MenuItem> allMenuItems = [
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

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SearchPage(allMenuItems: allMenuItems),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: Colors.orange),
              const SizedBox(width: 12),
              Text(
                "Rechercher un plat, un restaurant...",
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
              const Spacer(),
              const Icon(Icons.tune, color: Colors.orange),
            ],
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1),
      ),
    );
  }

  Widget _buildBanner() {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: imgList.length,
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = _pageController.page! - index;
                    value = (1 - (value.abs() * 0.1)).clamp(0.0, 1.0);
                  }
                  return Transform.scale(
                    scale: Curves.easeInOut.transform(value),
                    child: child,
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: NetworkImage(imgList[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Offre spéciale !",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Jusqu'à 50% de réduction sur la première commande",
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: imgList.asMap().entries.map((entry) {
            return Container(
              width: _currentIndex == entry.key ? 20.0 : 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: _currentIndex == entry.key
                    ? Colors.orange
                    : Colors.grey.withOpacity(0.3),
              ),
            );
          }).toList(),
        ),
      ],
    ).animate().scale(delay: 200.ms, duration: 400.ms);
  }

  Widget _buildCategories() {
    final List<Map<String, dynamic>> categories = [
      {'name': 'Pizza', 'icon': Icons.local_pizza},
      {'name': 'Burger', 'icon': Icons.lunch_dining},
      {'name': 'Poulet', 'icon': Icons.kebab_dining},
      {'name': 'Salade', 'icon': Icons.eco},
      {'name': 'Boissons', 'icon': Icons.local_bar},
    ];

    return SizedBox(
      height: 120,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MenuPage()),
              );
            },
            child: Container(
              width: 80,
              margin: const EdgeInsets.only(right: 16),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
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
                    child: Icon(
                      categories[index]['icon'],
                      color: Colors.orange,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    categories[index]['name'],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: (100 * index).ms).slideY(begin: 0.2),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              "Voir tout",
              style: GoogleFonts.poppins(color: Colors.orange),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOffersList() {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Container(
            width: 250,
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: NetworkImage(imgList[(index + 2) % 5]),
                fit: BoxFit.cover,
                onError: (exception, stackTrace) =>
                    const Icon(Icons.broken_image),
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "Temps limité",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Livraison gratuite sur les burgers",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: 500.ms).slideX(begin: 0.2);
        },
      ),
    );
  }

  Widget _buildPopularDishes() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(12),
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
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  imgList[(index + 1) % 5],
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[200],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Burger Royal Gourmet",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "Avec du bœuf premium et sauce à la truffe",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        Text(
                          "\$14.99",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                            fontSize: 16,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.orange,
                                size: 14,
                              ),
                              Text(
                                " 4.8 (120+)",
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.orange,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ).animate().fadeIn(delay: (200 * index).ms).slideY(begin: 0.1);
      },
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 20),
      color: const Color(0xFF0F172A),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 600) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _buildBrandColumn()),
                    Expanded(child: _buildLinksColumn()),
                    Expanded(child: _buildHoursColumn()),
                    Expanded(flex: 2, child: _buildNewsletterColumn()),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBrandColumn(),
                    const SizedBox(height: 40),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildLinksColumn()),
                        Expanded(child: _buildHoursColumn()),
                      ],
                    ),
                    const SizedBox(height: 40),
                    _buildNewsletterColumn(),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 60),
          const Divider(color: Colors.white10),
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 20,
            runSpacing: 10,
            children: [
              _buildTrustBadges(),
              Text(
                "© 2026 FoodieExpress GN. Tous droits réservés.",
                style: GoogleFonts.poppins(color: Colors.white24, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBrandColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child:
                  const Icon(Icons.restaurant, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Text(
              "FoodieExpress",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ).animate().fadeIn(duration: 500.ms),
        const SizedBox(height: 20),
        Text(
          "L'excellence culinaire livrée chez vous avec passion et rapidité.",
          style: GoogleFonts.poppins(
              color: Colors.white60, fontSize: 13, height: 1.5),
        ),
        const SizedBox(height: 24),
        _buildContactRow(Icons.location_on_outlined,
            "Avenue de la République, Kaloum, Conakry"),
        _buildContactRow(Icons.phone_outlined, "+224 621 00 00 00"),
        _buildContactRow(Icons.email_outlined, "contact@foodieexpress.gn"),
        const SizedBox(height: 24),
        Row(
          children: [
            _buildSocialIcon(Icons.facebook),
            _buildSocialIcon(Icons.camera_alt),
            _buildSocialIcon(Icons.public),
          ],
        ),
      ],
    );
  }

  Widget _buildContactRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange, size: 16),
          const SizedBox(width: 12),
          Text(text,
              style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildLinksColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Exploration", style: _footerTitleStyle()),
        const SizedBox(height: 20),
        _buildFooterLink("À propos", onTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const AboutPage()));
        }),
        _buildFooterLink("Nos Menus"),
        _buildFooterLink("Réservations"),
        _buildFooterLink("Devenir Partenaire"),
        _buildFooterLink("FAQ"),
      ],
    );
  }

  Widget _buildHoursColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Horaires", style: _footerTitleStyle()),
        const SizedBox(height: 20),
        _buildHourRow("Lun - Ven", "09:00 - 23:00"),
        _buildHourRow("Samedi", "10:00 - 00:00"),
        _buildHourRow("Dimanche", "10:00 - 22:00"),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.green.withOpacity(0.3)),
          ),
          child: Text(
            "Ouvert Actuellement",
            style: GoogleFonts.poppins(
                color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildHourRow(String day, String hours) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(day,
              style: GoogleFonts.poppins(color: Colors.white38, fontSize: 11)),
          Text(hours,
              style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildNewsletterColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Newsletter", style: _footerTitleStyle()),
        const SizedBox(height: 20),
        Text(
          "Inscrivez-vous pour recevoir nos offres exclusives.",
          style: GoogleFonts.poppins(
              color: Colors.white60, fontSize: 13, height: 1.5),
        ),
        const SizedBox(height: 20),
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white10),
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Votre email",
                      hintStyle: GoogleFonts.poppins(
                          color: Colors.white24, fontSize: 13),
                      border: InputBorder.none,
                    ),
                    style:
                        GoogleFonts.poppins(color: Colors.white, fontSize: 13),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: const Icon(Icons.send, color: Colors.white, size: 18),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
        Row(
          children: [
            _buildDownloadBadge(Icons.apple, "App Store"),
            const SizedBox(width: 10),
            _buildDownloadBadge(Icons.android, "Google Play"),
          ],
        ),
      ],
    );
  }

  Widget _buildDownloadBadge(IconData icon, String store) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Text(store,
              style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildTrustBadges() {
    return Row(
      children: [
        _buildPaymentIcon(Icons.payment),
        _buildPaymentIcon(Icons.credit_card),
        _buildPaymentIcon(Icons.account_balance_wallet),
        const SizedBox(width: 10),
        Text(
          "Orange Money & Moov Money Acceptés",
          style: GoogleFonts.poppins(color: Colors.white38, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildPaymentIcon(IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Icon(icon, color: Colors.white12, size: 18),
    );
  }

  TextStyle _footerTitleStyle() {
    return GoogleFonts.poppins(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.5,
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white10),
      ),
      child: Icon(icon, color: Colors.white, size: 18),
    ).animate().scale(delay: 200.ms, duration: 300.ms);
  }

  Widget _buildFooterLink(String text, {VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: onTap != null ? Colors.white : Colors.white60,
            fontSize: 13,
            fontWeight: onTap != null ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FavoritesPage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            );
          }
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: "Accueil",
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favoris",
          ),
          BottomNavigationBarItem(
            icon: Consumer<CartService>(
              builder: (context, cart, child) {
                return Stack(
                  children: [
                    const Icon(Icons.shopping_bag_outlined),
                    if (cart.itemCount > 0)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Colors.orange,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 14,
                            minHeight: 14,
                          ),
                          child: Text(
                            '${cart.itemCount}',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            label: "Panier",
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}
