// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home 2 industry.dart';
//
// class ProductCategoriesPage extends StatefulWidget {
//   const ProductCategoriesPage({Key? key}) : super(key: key);
//
//   @override
//   State<ProductCategoriesPage> createState() => _ProductCategoriesPageState();
// }
//
// class _ProductCategoriesPageState extends State<ProductCategoriesPage> {
//   List<dynamic> categories = [];
//   bool isLoading = true;
//   String baseUrl = '';
//
//   @override
//   void initState() {
//     super.initState();
//     _loadBaseUrlAndFetchCategories();
//   }
//
//   Future<void> _loadBaseUrlAndFetchCategories() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       baseUrl = sh.getString('url') ?? 'http://192.168.1.100:8000'; // fallback URL
//     });
//     fetchCategories();
//   }
//
//   Future<void> fetchCategories() async {
//     try {
//       var url = Uri.parse('$baseUrl/myapp/user_view_product_categories/');
//       var response = await http.get(url);
//
//       if (response.statusCode == 200) {
//         var jsonResponse = json.decode(response.body);
//         if (jsonResponse['status'] == 'ok') {
//           setState(() {
//             categories = jsonResponse['data'];
//             isLoading = false;
//           });
//         } else {
//           _showError('Failed to load categories');
//         }
//       } else {
//         _showError('Server error: ${response.statusCode}');
//       }
//     } catch (e) {
//       print('Error fetching categories: $e');
//       _showError('Network error. Please check your connection.');
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   void _showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Product Categories"),
//         backgroundColor: Colors.blue[700],
//         elevation: 0,
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF0D47A1), Color(0xFF2196F3)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: isLoading
//             ? const Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CircularProgressIndicator(color: Colors.white),
//               SizedBox(height: 16),
//               Text(
//                 "Loading categories...",
//                 style: TextStyle(color: Colors.white, fontSize: 16),
//               ),
//             ],
//           ),
//         )
//             : categories.isEmpty
//             ? Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 Icons.category_outlined,
//                 size: 80,
//                 color: Colors.white.withOpacity(0.5),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 "No categories available",
//                 style: TextStyle(color: Colors.white, fontSize: 18),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 "Pull down to refresh",
//                 style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14),
//               ),
//             ],
//           ),
//         )
//             : RefreshIndicator(
//           onRefresh: fetchCategories,
//           color: Colors.blue[700],
//           backgroundColor: Colors.white,
//           child: ListView.builder(
//             padding: const EdgeInsets.all(16),
//             itemCount: categories.length,
//             itemBuilder: (context, index) {
//               var category = categories[index];
//               return Card(
//                 elevation: 4,
//                 margin: const EdgeInsets.only(bottom: 16),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: ListTile(
//                   contentPadding: const EdgeInsets.all(16),
//                   leading: CircleAvatar(
//                     backgroundColor: Colors.blue[100],
//                     child: Text(
//                       category['category_name'][0].toUpperCase(),
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: Colors.blue,
//                         fontSize: 20,
//                       ),
//                     ),
//                   ),
//                   title: Text(
//                     category['category_name'],
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   subtitle: Padding(
//                     padding: const EdgeInsets.only(top: 4),
//                     child: Text(
//                       category['description'] ?? 'No description available',
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         color: Colors.grey[600],
//                         fontSize: 14,
//                       ),
//                     ),
//                   ),
//                   trailing: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.blue[50],
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Icon(
//                       Icons.arrow_forward_ios,
//                       size: 16,
//                       color: Colors.blue,
//                     ),
//                   ),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => IndustriesPage(
//                           categoryId: category['id'],
//                           categoryName: category['category_name'],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'home 2 industry.dart';
import 'home.dart';
import 'wishlist.dart';
import 'view_cart.dart';
import 'view user order details.dart';

class ProductCategoriesPage extends StatefulWidget {
  const ProductCategoriesPage({Key? key}) : super(key: key);

  @override
  State<ProductCategoriesPage> createState() => _ProductCategoriesPageState();
}

class _ProductCategoriesPageState extends State<ProductCategoriesPage> with SingleTickerProviderStateMixin {
  List<dynamic> categories = [];
  bool isLoading = true;
  String baseUrl = '';
  String? lid;
  int wishlistCount = 0;
  int cartCount = 0;

  // Animation Controller
  late AnimationController _animationController;

  // Search functionality
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _filteredCategories = [];
  bool _isSearching = false;

  // Bottom Navigation Bar Variables
  int _currentIndex = 1; // 1 = Categories (since we're in categories page)

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _loadBaseUrlAndFetchCategories();
    _searchController.addListener(_filterCategories);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _filterCategories() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredCategories = categories;
        _isSearching = false;
      } else {
        _filteredCategories = categories.where((category) {
          return category['category_name'].toLowerCase().contains(query) ||
              (category['description']?.toLowerCase() ?? '').contains(query);
        }).toList();
        _isSearching = true;
      }
    });
  }

  Future<void> _loadBaseUrlAndFetchCategories() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      baseUrl = sh.getString('url') ?? 'http://192.168.1.100:8000';
      lid = sh.getString('lid');
    });
    await Future.wait([
      fetchCategories(),
      fetchWishlistCount(),
      fetchCartCount(),
    ]);
  }

  Future<void> fetchCategories() async {
    try {
      var url = Uri.parse('$baseUrl/myapp/user_view_product_categories/');
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == 'ok') {
          setState(() {
            categories = jsonResponse['data'];
            _filteredCategories = categories;
            isLoading = false;
          });
        } else {
          _showError('Failed to load categories');
        }
      } else {
        _showError('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching categories: $e');
      _showError('Network error. Please check your connection.');
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> fetchWishlistCount() async {
    if (baseUrl.isEmpty || lid == null) return;
    try {
      var url = Uri.parse("$baseUrl/myapp/view_wishlist/");
      var response = await http.post(url, body: {'lid': lid ?? ''});
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            wishlistCount = data['data'].length;
          });
        }
      }
    } catch (e) {
      print("Error fetching wishlist count: $e");
    }
  }

  Future<void> fetchCartCount() async {
    if (baseUrl.isEmpty || lid == null) return;
    try {
      var url = Uri.parse("$baseUrl/myapp/view_cart_count/");
      var response = await http.post(url, body: {'lid': lid ?? ''});
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            cartCount = data['count'] ?? 0;
          });
        }
      }
    } catch (e) {
      print("Error fetching cart count: $e");
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 8),
            Text(message),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Handle bottom navigation tap
  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0: // Home
        // Navigator.popUntil(context, (route) => route.isFirst);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
        break;
      case 1: // Categories - already here
        break;
      case 2: // Wishlist
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WishlistPage()),
        ).then((newCount) {
          if (newCount != null) {
            setState(() {
              wishlistCount = newCount;
            });
          }
        });
        break;
      case 3: // Cart
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ViewCartPage()),
        ).then((_) {
          fetchCartCount();
        });
        break;
      case 4: // Order Status
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MyOrdersPage()),
        );
        break;
    }
  }

  // Generate gradient colors based on index
  List<Color> _getGradientForIndex(int index) {
    final gradients = [
      [const Color(0xFF43A047), const Color(0xFF66BB6A)], // Green
      [const Color(0xFF7B1FA2), const Color(0xFF9C27B0)], // Purple
      [const Color(0xFFE53935), const Color(0xFFEF5350)], // Red
      [const Color(0xFF1565C0), const Color(0xFF42A5F5)], // Blue
      [const Color(0xFFFF8F00), const Color(0xFFFFB300)], // Orange
      [const Color(0xFF00838F), const Color(0xFF00ACC1)], // Cyan
      [const Color(0xFF6A1B9A), const Color(0xFF8E24AA)], // Deep Purple
      [const Color(0xFF2E7D32), const Color(0xFF4CAF50)], // Dark Green
    ];
    return gradients[index % gradients.length];
  }

  // Get icon based on category name
  IconData _getCategoryIcon(String categoryName) {
    String name = categoryName.toLowerCase();
    if (name.contains('fish') || name.contains('seafood')) {
      return Icons.set_meal;
    } else if (name.contains('boat') || name.contains('ship')) {
      return Icons.directions_boat;
    } else if (name.contains('equipment') || name.contains('gear')) {
      return Icons.build;
    } else if (name.contains('electronics')) {
      return Icons.electrical_services;
    } else if (name.contains('clothing') || name.contains('apparel')) {
      return Icons.checkroom;
    } else if (name.contains('food')) {
      return Icons.restaurant;
    } else if (name.contains('service')) {
      return Icons.support_agent;
    } else {
      return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.green.shade700,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.category, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              const Text(
                "Product Categories",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search categories...',
                    prefixIcon: Icon(Icons.search, color: Colors.green.shade700),
                    suffixIcon: _isSearching
                        ? IconButton(
                      icon: const Icon(Icons.clear, color: Colors.grey),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _isSearching = false;
                          _filteredCategories = categories;
                        });
                      },
                    )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
            ),

            // Results count
            if (!isLoading && _filteredCategories.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    Text(
                      _isSearching
                          ? 'Found ${_filteredCategories.length} categories'
                          : '${_filteredCategories.length} categories available',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

            // Main content
            Expanded(
              child: isLoading
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.green.shade700),
                    const SizedBox(height: 16),
                    Text(
                      "Loading categories...",
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                    ),
                  ],
                ),
              )
                  : _filteredCategories.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isSearching ? Icons.search_off : Icons.category_outlined,
                      size: 80,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _isSearching ? "No matching categories" : "No categories available",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (_isSearching) ...[
                      const SizedBox(height: 8),
                      Text(
                        "Try different keywords",
                        style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                      ),
                    ],
                  ],
                ),
              )
                  : RefreshIndicator(
                onRefresh: fetchCategories,
                color: Colors.green.shade700,
                backgroundColor: Colors.white,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredCategories.length,
                  itemBuilder: (context, index) {
                    var category = _filteredCategories[index];
                    final gradient = _getGradientForIndex(index);
                    final icon = _getCategoryIcon(category['category_name']);

                    return AnimatedContainer(
                      duration: Duration(milliseconds: 300 + (index * 50)),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Card(
                        elevation: 4,
                        shadowColor: gradient[0].withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => IndustriesPage(
                                  categoryId: category['id'],
                                  categoryName: category['category_name'],
                                ),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                // Category Icon with gradient background
                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [gradient[0], gradient[1]],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: gradient[0].withOpacity(0.3),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    icon,
                                    color: Colors.white,
                                    size: 35,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // Category Details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        category['category_name'],
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        category['description'] ?? 'No description available',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      // Industry count chip (if available in your API)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.green.shade50,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          '${category['industry_count'] ?? 'Multiple'} Industries',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.green.shade700,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Arrow button with gradient
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [gradient[0], gradient[1]],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.arrow_forward,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),

        // Bottom Navigation Bar (same as HomePage)
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.green.shade700,
          unselectedItemColor: Colors.grey.shade600,
          currentIndex: _currentIndex,
          onTap: _onBottomNavTap,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: 'Categories',
            ),
            BottomNavigationBarItem(
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.favorite),
                  if (wishlistCount > 0)
                    Positioned(
                      right: -6,
                      top: -6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          wishlistCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              label: 'Wishlist',
            ),
            BottomNavigationBarItem(
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.shopping_cart),
                  if (cartCount > 0)
                    Positioned(
                      right: -6,
                      top: -6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          cartCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              label: 'Cart',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.list_alt),
              label: 'Orders',
            ),
          ],
        ),
      ),
    );
  }
}