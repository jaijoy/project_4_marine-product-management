// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class WishlistPage extends StatefulWidget {
//   const WishlistPage({super.key});
//
//   @override
//   State<WishlistPage> createState() => _WishlistPageState();
// }
//
// class _WishlistPageState extends State<WishlistPage> {
//   List<dynamic> wishlist = [];
//   String? baseUrl;
//   String? lid;
//   bool loading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadPrefsAndFetchWishlist();
//   }
//
//   Future<void> _loadPrefsAndFetchWishlist() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     baseUrl = sh.getString('url') ?? '';
//     lid = sh.getString('lid');
//     await fetchWishlist();
//   }
//
//   // Fetches the current wishlist items from the server
//   Future<void> fetchWishlist() async {
//     // Prevent fetching if dependencies aren't set up (e.g., during initial load)
//     if (baseUrl == null || lid == null) {
//       setState(() => loading = false);
//       return;
//     }
//
//     try {
//       var url = Uri.parse("$baseUrl/myapp/view_wishlist/");
//       var response = await http.post(url, body: {'lid': lid ?? ''});
//
//       if (response.statusCode == 200) {
//         var data = json.decode(response.body);
//         if (data['status'] == 'ok' && mounted) {
//           setState(() {
//             wishlist = data['data'] ?? []; // Ensure it's a list even if 'data' is null
//             loading = false;
//           });
//         }
//       }
//     } catch (e) {
//       print("Error fetching wishlist: $e");
//       if(mounted) setState(() => loading = false);
//     }
//   }
//
//   // Removes an item and returns the new count to the calling page
//   Future<void> removeFromWishlist(String pid) async {
//     try {
//       var url = Uri.parse("$baseUrl/myapp/remove_from_wishlist/");
//       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
//
//       if (response.statusCode == 200) {
//         var data = json.decode(response.body);
//         if (data['status'] == 'ok') {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("❌ Removed from wishlist"), backgroundColor: Colors.red),
//           );
//
//           // 1. Update the local list on this page
//           await fetchWishlist();
//
//           // 2. Return the new wishlist count to the previous page
//           // Use addPostFrameCallback to ensure pop happens after setState completes.
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             // wishlist.length is the new, correct count
//             // Navigator.pop(context, wishlist.length);
//           });
//
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("⚠️ Failed to remove"), backgroundColor: Colors.grey),
//           );
//         }
//       }
//     } catch (e) {
//       print("Error removing wishlist item: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("❤️ Wishlist"), backgroundColor: Colors.redAccent),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : wishlist.isEmpty
//           ? const Center(child: Text("No items in wishlist"))
//           : ListView.builder(
//         itemCount: wishlist.length,
//         itemBuilder: (context, index) {
//           final item = wishlist[index];
//           // Ensure item['id'] is available before calling toString()
//           final itemId = item['id']?.toString() ?? '';
//
//           return Card(
//             margin: const EdgeInsets.all(8),
//             child: ListTile(
//               leading: Image.network(
//                 "$baseUrl${item['photo']}",
//                 width: 50,
//                 height: 50,
//                 fit: BoxFit.cover,
//               ),
//               title: Text(item['name'] ?? 'Unknown Item'),
//               subtitle: Text("Price: ₹${item['price'] ?? 'N/A'}"),
//               trailing: IconButton(
//                 icon: const Icon(Icons.delete, color: Colors.red),
//                 // Pass the item ID to the removal function
//                 onPressed: itemId.isNotEmpty
//                     ? () => removeFromWishlist(itemId)
//                     : null,
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }




import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trawldoor/view_cart.dart';
import 'package:trawldoor/view user order details.dart';
import 'package:trawldoor/view product category 1.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> with SingleTickerProviderStateMixin {
  List<dynamic> wishlist = [];
  String? baseUrl;
  String? imgBaseUrl;
  String? lid;
  bool loading = true;
  int cartCount = 0;

  // Animation Controller
  late AnimationController _animationController;

  // Bottom Navigation Bar Variables
  int _currentIndex = 2; // 2 = Wishlist

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _loadPrefsAndFetchWishlist();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadPrefsAndFetchWishlist() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      baseUrl = sh.getString('url') ?? 'http://192.168.1.100:8000';
      imgBaseUrl = sh.getString('imgurl') ?? 'http://192.168.1.100:8000';
      lid = sh.getString('lid');
    });
    await Future.wait([
      fetchWishlist(),
      fetchCartCount(),
    ]);
  }

  // Fetches the current wishlist items from the server
  Future<void> fetchWishlist() async {
    if (baseUrl == null || lid == null) {
      setState(() => loading = false);
      return;
    }

    try {
      var url = Uri.parse("$baseUrl/myapp/view_wishlist/");
      var response = await http.post(url, body: {'lid': lid ?? ''});

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['status'] == 'ok' && mounted) {
          setState(() {
            wishlist = data['data'] ?? [];
            loading = false;
          });
        }
      }
    } catch (e) {
      print("Error fetching wishlist: $e");
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> fetchCartCount() async {
    if (baseUrl == null || lid == null) return;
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

  // Removes an item and returns the new count to the calling page
  Future<void> removeFromWishlist(String pid) async {
    try {
      var url = Uri.parse("$baseUrl/myapp/remove_from_wishlist/");
      var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['status'] == 'ok') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: const [
                  Icon(Icons.delete, color: Colors.white),
                  SizedBox(width: 8),
                  Text("Removed from wishlist"),
                ],
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          );

          await fetchWishlist();

          // Return the new count to previous page
          Navigator.pop(context, wishlist.length);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: const [
                  Icon(Icons.error_outline, color: Colors.white),
                  SizedBox(width: 8),
                  Text("Failed to remove"),
                ],
              ),
              backgroundColor: Colors.grey,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          );
        }
      }
    } catch (e) {
      print("Error removing wishlist item: $e");
    }
  }

  // Add to cart from wishlist
  Future<void> addToCartFromWishlist(String pid, String name) async {
    try {
      var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
      var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': '1'});
      var data = json.decode(response.body);

      if (data['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 8),
                Text("$name added to cart!"),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
        await fetchCartCount();
        await fetchWishlist();
      } else if (data['status'] == 'no_stock') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Row(
                children: const [
                  Icon(Icons.warning, color: Colors.white),
                  SizedBox(width: 8),
                  Text("Out of stock!"),
                ],
              ),
              backgroundColor: Colors.orange,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(),
        ),
    );
    }
    } catch (e) {
    print("Error adding to cart: $e");
    }
  }

  // Handle bottom navigation tap
  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0: // Home
        Navigator.popUntil(context, (route) => route.isFirst);
        break;
      case 1: // Categories
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProductCategoriesPage()),
        );
        break;
      case 2: // Wishlist - already here
        break;
      case 3: // Cart
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ViewCartPage()),
        ).then((_) => fetchCartCount());
        break;
      case 4: // Order Status
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MyOrdersPage()),
        );
        break;
    }
  }

  // Generate gradient based on index
  List<Color> _getGradientForIndex(int index) {
    final gradients = [
      [const Color(0xFFE91E63), const Color(0xFFFF4081)], // Pink
      [const Color(0xFF9C27B0), const Color(0xFFBA68C8)], // Purple
      [const Color(0xFF2196F3), const Color(0xFF64B5F6)], // Blue
      [const Color(0xFFFF9800), const Color(0xFFFFB74D)], // Orange
    ];
    return gradients[index % gradients.length];
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, wishlist.length);
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.pink.shade700,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context, wishlist.length),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.favorite, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              const Text(
                "My Wishlist",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          actions: [
            // Cart Icon with Badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ViewCartPage()),
                    ).then((_) => fetchCartCount());
                  },
                ),
                if (cartCount > 0)
                  Positioned(
                    right: 8,
                    top: 8,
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
            const SizedBox(width: 4),
          ],
        ),
        body: loading
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: Colors.pink.shade700),
              const SizedBox(height: 16),
              Text(
                "Loading wishlist...",
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        )
            : wishlist.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.favorite_border,
                size: 100,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 16),
              Text(
                "Your wishlist is empty",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Save your favorite items here",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade500,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProductCategoriesPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "Browse Products",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        )
            : RefreshIndicator(
          onRefresh: fetchWishlist,
          color: Colors.pink.shade700,
          backgroundColor: Colors.white,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: wishlist.length,
            itemBuilder: (context, index) {
              final item = wishlist[index];
              final itemId = item['id']?.toString() ?? '';
              final gradient = _getGradientForIndex(index);
              final imageUrl = (imgBaseUrl != null && item['photo'] != null)
                  ? "$imgBaseUrl${item['photo']}"
                  : null;

              return AnimatedContainer(
                duration: Duration(milliseconds: 300 + (index * 50)),
                curve: Curves.easeOut,
                margin: const EdgeInsets.only(bottom: 16),
                child: Card(
                  elevation: 4,
                  shadowColor: Colors.pink.withOpacity(0.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        // Product Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: imageUrl != null
                              ? Image.network(
                            imageUrl,
                            height: 90,
                            width: 90,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  height: 90,
                                  width: 90,
                                  color: Colors.grey.shade200,
                                  child: Icon(Icons.image_not_supported, color: Colors.grey.shade400),
                                ),
                          )
                              : Container(
                            height: 90,
                            width: 90,
                            color: Colors.grey.shade200,
                            child: Icon(Icons.image, color: Colors.grey.shade400),
                          ),
                        ),
                        const SizedBox(width: 16),

                        // Product Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'] ?? 'Unknown Item',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(
                                    "₹${item['price'] ?? 'N/A'}",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.pink.shade700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  // Add to Cart Button
                                  Expanded(
                                    child: SizedBox(
                                      height: 36,
                                      child: ElevatedButton(
                                        onPressed: () => addToCartFromWishlist(itemId, item['name'] ?? 'Item'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green.shade700,
                                          foregroundColor: Colors.white,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          padding: EdgeInsets.zero,
                                        ),
                                        child: const Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.shopping_cart, size: 14),
                                            SizedBox(width: 4),
                                            Text("Add", style: TextStyle(fontSize: 12)),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  // Delete Button
                                  Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey.shade300),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red, size: 18),
                                      onPressed: itemId.isNotEmpty
                                          ? () => removeFromWishlist(itemId)
                                          : null,
                                      padding: const EdgeInsets.all(8),
                                      constraints: const BoxConstraints(),
                                    ),
                                  ),
                                ],
                              ),
                            ],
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

        // Bottom Navigation Bar
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.pink.shade700,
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
                  Icon(Icons.favorite, color: Colors.pink.shade700),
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