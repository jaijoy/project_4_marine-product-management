// // // // import 'package:flutter/material.dart';
// // // // import 'package:http/http.dart' as http;
// // // // import 'dart:convert';
// // // // import 'package:shared_preferences/shared_preferences.dart';
// // // //
// // // // class ProductsByIndustryPage extends StatefulWidget {
// // // //   final int industryId;
// // // //   final int categoryId;
// // // //   final String industryName;
// // // //   final String categoryName;
// // // //
// // // //   const ProductsByIndustryPage({
// // // //     Key? key,
// // // //     required this.industryId,
// // // //     required this.categoryId,
// // // //     required this.industryName,
// // // //     required this.categoryName,
// // // //   }) : super(key: key);
// // // //
// // // //   @override
// // // //   State<ProductsByIndustryPage> createState() => _ProductsByIndustryPageState();
// // // // }
// // // //
// // // // class _ProductsByIndustryPageState extends State<ProductsByIndustryPage> {
// // // //   List<dynamic> products = [];
// // // //   bool isLoading = true;
// // // //   String baseUrl = '';
// // // //   String imgBaseUrl = '';
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _loadBaseUrlAndFetchProducts();
// // // //   }
// // // //
// // // //   Future<void> _loadBaseUrlAndFetchProducts() async {
// // // //     SharedPreferences sh = await SharedPreferences.getInstance();
// // // //     setState(() {
// // // //       baseUrl = sh.getString('url') ?? 'http://192.168.1.100:8000';
// // // //       imgBaseUrl = sh.getString('imgurl') ?? 'http://192.168.1.100:8000';
// // // //     });
// // // //     fetchProducts();
// // // //   }
// // // //
// // // //   Future<void> fetchProducts() async {
// // // //     try {
// // // //       var url = Uri.parse('$baseUrl/myapp/user_view_products_by_industry/');
// // // //       var response = await http.post(
// // // //         url,
// // // //         body: {
// // // //           'iid': widget.industryId.toString(),
// // // //           'cid': widget.categoryId.toString(),
// // // //         },
// // // //       );
// // // //
// // // //       if (response.statusCode == 200) {
// // // //         var jsonResponse = json.decode(response.body);
// // // //         if (jsonResponse['status'] == 'ok') {
// // // //           setState(() {
// // // //             products = jsonResponse['data'];
// // // //             isLoading = false;
// // // //           });
// // // //         } else {
// // // //           _showError('Failed to load products');
// // // //         }
// // // //       } else {
// // // //         _showError('Server error: ${response.statusCode}');
// // // //       }
// // // //     } catch (e) {
// // // //       print('Error fetching products: $e');
// // // //       _showError('Network error. Please check your connection.');
// // // //       setState(() {
// // // //         isLoading = false;
// // // //       });
// // // //     }
// // // //   }
// // // //
// // // //   void _showError(String message) {
// // // //     ScaffoldMessenger.of(context).showSnackBar(
// // // //       SnackBar(
// // // //         content: Text(message),
// // // //         backgroundColor: Colors.red,
// // // //         duration: const Duration(seconds: 3),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   void _addToCart(Map<String, dynamic> product) {
// // // //     // TODO: Implement actual cart functionality
// // // //     ScaffoldMessenger.of(context).showSnackBar(
// // // //       SnackBar(
// // // //         content: Text('${product['name']} added to cart'),
// // // //         backgroundColor: Colors.green,
// // // //         duration: const Duration(seconds: 2),
// // // //         action: SnackBarAction(
// // // //           label: 'VIEW CART',
// // // //           textColor: Colors.white,
// // // //           onPressed: () {
// // // //             // Navigate to cart page
// // // //             // Navigator.push(context, MaterialPageRoute(builder: (context) => ViewCartPage()));
// // // //           },
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       appBar: AppBar(
// // // //         title: Column(
// // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // //           children: [
// // // //             Text(
// // // //               widget.industryName,
// // // //               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
// // // //             ),
// // // //             Text(
// // // //               widget.categoryName,
// // // //               style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //         backgroundColor: Colors.blue[700],
// // // //         elevation: 0,
// // // //         actions: [
// // // //           IconButton(
// // // //             icon: const Icon(Icons.shopping_cart),
// // // //             onPressed: () {
// // // //               // Navigate to cart
// // // //               // Navigator.push(context, MaterialPageRoute(builder: (context) => ViewCartPage()));
// // // //             },
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       body: Container(
// // // //         decoration: const BoxDecoration(
// // // //           gradient: LinearGradient(
// // // //             colors: [Color(0xFF0D47A1), Color(0xFF2196F3)],
// // // //             begin: Alignment.topCenter,
// // // //             end: Alignment.bottomCenter,
// // // //           ),
// // // //         ),
// // // //         child: isLoading
// // // //             ? const Center(
// // // //           child: Column(
// // // //             mainAxisAlignment: MainAxisAlignment.center,
// // // //             children: [
// // // //               CircularProgressIndicator(color: Colors.white),
// // // //               SizedBox(height: 16),
// // // //               Text(
// // // //                 "Loading products...",
// // // //                 style: TextStyle(color: Colors.white, fontSize: 16),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         )
// // // //             : products.isEmpty
// // // //             ? Center(
// // // //           child: Column(
// // // //             mainAxisAlignment: MainAxisAlignment.center,
// // // //             children: [
// // // //               Icon(
// // // //                 Icons.inventory_2_outlined,
// // // //                 size: 80,
// // // //                 color: Colors.white.withOpacity(0.5),
// // // //               ),
// // // //               const SizedBox(height: 16),
// // // //               Text(
// // // //                 "No products available",
// // // //                 style: TextStyle(color: Colors.white, fontSize: 18),
// // // //               ),
// // // //               const SizedBox(height: 8),
// // // //               Text(
// // // //                 "in this category",
// // // //                 style: TextStyle(
// // // //                   color: Colors.white.withOpacity(0.7),
// // // //                   fontSize: 16,
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         )
// // // //             : RefreshIndicator(
// // // //           onRefresh: fetchProducts,
// // // //           color: Colors.blue[700],
// // // //           backgroundColor: Colors.white,
// // // //           child: GridView.builder(
// // // //             padding: const EdgeInsets.all(16),
// // // //             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// // // //               crossAxisCount: 2,
// // // //               childAspectRatio: 0.65,
// // // //               crossAxisSpacing: 16,
// // // //               mainAxisSpacing: 16,
// // // //             ),
// // // //             itemCount: products.length,
// // // //             itemBuilder: (context, index) {
// // // //               var product = products[index];
// // // //               return Card(
// // // //                 elevation: 4,
// // // //                 shape: RoundedRectangleBorder(
// // // //                   borderRadius: BorderRadius.circular(12),
// // // //                 ),
// // // //                 child: Column(
// // // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // // //                   children: [
// // // //                     // Product Image
// // // //                     ClipRRect(
// // // //                       borderRadius: const BorderRadius.vertical(
// // // //                         top: Radius.circular(12),
// // // //                       ),
// // // //                       child: product['photo'] != null && product['photo'].toString().isNotEmpty
// // // //                           ? Image.network(
// // // //                         '$imgBaseUrl${product['photo']}',
// // // //                         height: 120,
// // // //                         width: double.infinity,
// // // //                         fit: BoxFit.cover,
// // // //                         errorBuilder: (context, error, stackTrace) {
// // // //                           return Container(
// // // //                             height: 120,
// // // //                             color: Colors.grey[300],
// // // //                             child: Column(
// // // //                               mainAxisAlignment: MainAxisAlignment.center,
// // // //                               children: [
// // // //                                 Icon(
// // // //                                   Icons.broken_image,
// // // //                                   size: 40,
// // // //                                   color: Colors.grey[600],
// // // //                                 ),
// // // //                                 const SizedBox(height: 4),
// // // //                                 Text(
// // // //                                   'Image',
// // // //                                   style: TextStyle(
// // // //                                     fontSize: 10,
// // // //                                     color: Colors.grey[600],
// // // //                                   ),
// // // //                                 ),
// // // //                               ],
// // // //                             ),
// // // //                           );
// // // //                         },
// // // //                       )
// // // //                           : Container(
// // // //                         height: 120,
// // // //                         color: Colors.grey[300],
// // // //                         child: Column(
// // // //                           mainAxisAlignment: MainAxisAlignment.center,
// // // //                           children: [
// // // //                             Icon(
// // // //                               Icons.image,
// // // //                               size: 40,
// // // //                               color: Colors.grey[600],
// // // //                             ),
// // // //                             const SizedBox(height: 4),
// // // //                             Text(
// // // //                               'No Image',
// // // //                               style: TextStyle(
// // // //                                 fontSize: 10,
// // // //                                 color: Colors.grey[600],
// // // //                               ),
// // // //                             ),
// // // //                           ],
// // // //                         ),
// // // //                       ),
// // // //                     ),
// // // //
// // // //                     // Product Details
// // // //                     Expanded(
// // // //                       child: Padding(
// // // //                         padding: const EdgeInsets.all(8.0),
// // // //                         child: Column(
// // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // //                           children: [
// // // //                             Text(
// // // //                               product['name'] ?? 'Unnamed Product',
// // // //                               style: const TextStyle(
// // // //                                 fontWeight: FontWeight.bold,
// // // //                                 fontSize: 14,
// // // //                               ),
// // // //                               maxLines: 2,
// // // //                               overflow: TextOverflow.ellipsis,
// // // //                             ),
// // // //                             const SizedBox(height: 4),
// // // //                             Text(
// // // //                               '₹ ${product['price'] ?? '0'}',
// // // //                               style: TextStyle(
// // // //                                 color: Colors.blue[700],
// // // //                                 fontWeight: FontWeight.bold,
// // // //                                 fontSize: 16,
// // // //                               ),
// // // //                             ),
// // // //                             const SizedBox(height: 4),
// // // //                             Container(
// // // //                               padding: const EdgeInsets.symmetric(
// // // //                                 horizontal: 6,
// // // //                                 vertical: 2,
// // // //                               ),
// // // //                               decoration: BoxDecoration(
// // // //                                 color: (product['stock'] ?? 0) > 0
// // // //                                     ? Colors.green[50]
// // // //                                     : Colors.red[50],
// // // //                                 borderRadius: BorderRadius.circular(4),
// // // //                               ),
// // // //                               child: Text(
// // // //                                 (product['stock'] ?? 0) > 0
// // // //                                     ? 'In Stock: ${product['stock']}'
// // // //                                     : 'Out of Stock',
// // // //                                 style: TextStyle(
// // // //                                   fontSize: 10,
// // // //                                   color: (product['stock'] ?? 0) > 0
// // // //                                       ? Colors.green[700]
// // // //                                       : Colors.red[700],
// // // //                                   fontWeight: FontWeight.w500,
// // // //                                 ),
// // // //                               ),
// // // //                             ),
// // // //                             const Spacer(),
// // // //                             SizedBox(
// // // //                               width: double.infinity,
// // // //                               child: ElevatedButton(
// // // //                                 onPressed: (product['stock'] ?? 0) > 0
// // // //                                     ? () => _addToCart(product)
// // // //                                     : null,
// // // //                                 style: ElevatedButton.styleFrom(
// // // //                                   backgroundColor: (product['stock'] ?? 0) > 0
// // // //                                       ? Colors.blue[700]
// // // //                                       : Colors.grey,
// // // //                                   foregroundColor: Colors.white,
// // // //                                   shape: RoundedRectangleBorder(
// // // //                                     borderRadius: BorderRadius.circular(8),
// // // //                                   ),
// // // //                                   padding: const EdgeInsets.symmetric(vertical: 8),
// // // //                                   elevation: (product['stock'] ?? 0) > 0 ? 2 : 0,
// // // //                                 ),
// // // //                                 child: Text(
// // // //                                   (product['stock'] ?? 0) > 0
// // // //                                       ? 'Add to Cart'
// // // //                                       : 'Out of Stock',
// // // //                                   style: const TextStyle(fontSize: 12),
// // // //                                 ),
// // // //                               ),
// // // //                             ),
// // // //                           ],
// // // //                         ),
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // //
// // //
// // //
// // //
// // //
// // // import 'package:flutter/material.dart';
// // // import 'package:http/http.dart' as http;
// // // import 'dart:convert';
// // // import 'package:shared_preferences/shared_preferences.dart';
// // // import 'package:trawldoor/wishlist.dart'; // Add this import
// // //
// // // class ProductsByIndustryPage extends StatefulWidget {
// // //   final int industryId;
// // //   final int categoryId;
// // //   final String industryName;
// // //   final String categoryName;
// // //
// // //   const ProductsByIndustryPage({
// // //     Key? key,
// // //     required this.industryId,
// // //     required this.categoryId,
// // //     required this.industryName,
// // //     required this.categoryName,
// // //   }) : super(key: key);
// // //
// // //   @override
// // //   State<ProductsByIndustryPage> createState() => _ProductsByIndustryPageState();
// // // }
// // //
// // // class _ProductsByIndustryPageState extends State<ProductsByIndustryPage> {
// // //   List<dynamic> products = [];
// // //   bool isLoading = true;
// // //   String baseUrl = '';
// // //   String? lid;
// // //   double totalPrice = 0.0;
// // //   int wishlistCount = 0;
// // //
// // //   // Add controllers for quantity inputs
// // //   final Map<int, TextEditingController> _qtyControllers = {};
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _loadPrefsAndFetchProducts();
// // //   }
// // //
// // //   @override
// // //   void dispose() {
// // //     // Dispose all controllers
// // //     for (var controller in _qtyControllers.values) {
// // //       controller.dispose();
// // //     }
// // //     super.dispose();
// // //   }
// // //
// // //   Future<void> _loadPrefsAndFetchProducts() async {
// // //     SharedPreferences sh = await SharedPreferences.getInstance();
// // //     setState(() {
// // //       baseUrl = sh.getString('url') ?? 'http://192.168.1.100:8000';
// // //       lid = sh.getString('lid');
// // //     });
// // //     await fetchProducts();
// // //     await fetchTotalAmount();
// // //     await fetchWishlistCount();
// // //   }
// // //
// // //   Future<void> fetchProducts() async {
// // //     try {
// // //       var url = Uri.parse('$baseUrl/myapp/user_view_products_by_industry/');
// // //       var response = await http.post(
// // //         url,
// // //         body: {
// // //           'iid': widget.industryId.toString(),
// // //           'cid': widget.categoryId.toString(),
// // //         },
// // //       );
// // //
// // //       if (response.statusCode == 200) {
// // //         var jsonResponse = json.decode(response.body);
// // //         if (jsonResponse['status'] == 'ok') {
// // //           setState(() {
// // //             products = jsonResponse['data'];
// // //             isLoading = false;
// // //           });
// // //           // Initialize quantity controllers for each product
// // //           for (var product in products) {
// // //             int pid = int.tryParse(product['id'].toString()) ?? 0;
// // //             _qtyControllers[pid] = TextEditingController(text: "1");
// // //           }
// // //         } else {
// // //           _showError('Failed to load products');
// // //           setState(() => isLoading = false);
// // //         }
// // //       } else {
// // //         _showError('Server error: ${response.statusCode}');
// // //         setState(() => isLoading = false);
// // //       }
// // //     } catch (e) {
// // //       print('Error fetching products: $e');
// // //       _showError('Network error. Please check your connection.');
// // //       setState(() => isLoading = false);
// // //     }
// // //   }
// // //
// // //   Future<void> fetchTotalAmount() async {
// // //     try {
// // //       var url = Uri.parse("$baseUrl/myapp/user_view_total_amount/");
// // //       var response = await http.post(url, body: {'lid': lid ?? ''});
// // //
// // //       if (response.statusCode == 200) {
// // //         var jsonData = json.decode(response.body);
// // //         if (jsonData['status'] == 'ok') {
// // //           setState(() {
// // //             totalPrice = double.tryParse(jsonData['totalprice'].toString()) ?? 0.0;
// // //           });
// // //         }
// // //       }
// // //     } catch (e) {
// // //       print("Error fetching total: $e");
// // //     }
// // //   }
// // //
// // //   Future<void> fetchWishlistCount() async {
// // //     try {
// // //       var url = Uri.parse("$baseUrl/myapp/view_wishlist/");
// // //       var response = await http.post(url, body: {'lid': lid ?? ''});
// // //       if (response.statusCode == 200) {
// // //         var data = json.decode(response.body);
// // //         if (data['status'] == 'ok') {
// // //           setState(() {
// // //             wishlistCount = data['data'].length;
// // //           });
// // //         }
// // //       }
// // //     } catch (e) {
// // //       print("Error fetching wishlist count: $e");
// // //     }
// // //   }
// // //
// // //   Future<void> addToCart(String pid, String qty) async {
// // //     try {
// // //       var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
// // //       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': qty});
// // //       var data = json.decode(response.body);
// // //
// // //       if (data['status'] == 'ok') {
// // //         double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
// // //         setState(() => totalPrice = newTotal);
// // //
// // //         // Show success message
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           SnackBar(
// // //             content: Text('✅ Product added to cart!'),
// // //             backgroundColor: Colors.green,
// // //             duration: const Duration(seconds: 2),
// // //             action: SnackBarAction(
// // //               label: 'VIEW CART',
// // //               textColor: Colors.white,
// // //               onPressed: () {
// // //                 // Navigate to cart page
// // //                 // Navigator.push(context, MaterialPageRoute(builder: (context) => ViewCartPage()));
// // //               },
// // //             ),
// // //           ),
// // //         );
// // //
// // //         // Refresh product list to update stock if needed
// // //         await fetchProducts();
// // //       } else if (data['status'] == 'no_stock') {
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           const SnackBar(
// // //             content: Text("⚠️ Not enough stock available!"),
// // //             backgroundColor: Colors.orange,
// // //           ),
// // //         );
// // //       }
// // //     } catch (e) {
// // //       print("Error adding to cart: $e");
// // //       _showError('Failed to add to cart');
// // //     }
// // //   }
// // //
// // //   Future<void> addToWishlist(String pid) async {
// // //     try {
// // //       var url = Uri.parse("$baseUrl/myapp/add_to_wishlist/");
// // //       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
// // //       var data = json.decode(response.body);
// // //
// // //       if (data['status'] == 'ok') {
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           const SnackBar(
// // //             content: Text("⭐ Added to wishlist!"),
// // //             backgroundColor: Colors.orange,
// // //           ),
// // //         );
// // //         await fetchWishlistCount();
// // //       } else if (data['status'] == 'exists') {
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           const SnackBar(
// // //             content: Text("⚠️ Already in wishlist!"),
// // //             backgroundColor: Colors.grey,
// // //           ),
// // //         );
// // //       }
// // //     } catch (e) {
// // //       print("Error adding to wishlist: $e");
// // //       _showError('Failed to add to wishlist');
// // //     }
// // //   }
// // //
// // //   void _showError(String message) {
// // //     ScaffoldMessenger.of(context).showSnackBar(
// // //       SnackBar(
// // //         content: Text(message),
// // //         backgroundColor: Colors.red,
// // //         duration: const Duration(seconds: 3),
// // //       ),
// // //     );
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //             Text(
// // //               widget.industryName,
// // //               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
// // //             ),
// // //             Text(
// // //               widget.categoryName,
// // //               style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
// // //             ),
// // //           ],
// // //         ),
// // //         backgroundColor: Colors.blue[700],
// // //         elevation: 0,
// // //         actions: [
// // //           // Wishlist icon with count
// // //           Stack(
// // //             alignment: Alignment.topRight,
// // //             children: [
// // //               IconButton(
// // //                 icon: const Icon(Icons.favorite, color: Colors.red),
// // //                 onPressed: () async {
// // //                   final newCount = await Navigator.push(
// // //                     context,
// // //                     MaterialPageRoute(builder: (context) => const WishlistPage()),
// // //                   );
// // //                   if (newCount != null) {
// // //                     setState(() => wishlistCount = newCount);
// // //                   }
// // //                 },
// // //               ),
// // //               if (wishlistCount > 0)
// // //                 Positioned(
// // //                   right: 6,
// // //                   top: 6,
// // //                   child: Container(
// // //                     padding: const EdgeInsets.all(2),
// // //                     decoration: const BoxDecoration(
// // //                         color: Colors.white,
// // //                         shape: BoxShape.circle
// // //                     ),
// // //                     child: Text(
// // //                       wishlistCount.toString(),
// // //                       style: const TextStyle(
// // //                           fontSize: 12,
// // //                           color: Colors.red,
// // //                           fontWeight: FontWeight.bold
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ),
// // //             ],
// // //           ),
// // //           // Cart icon
// // //           IconButton(
// // //             icon: const Icon(Icons.shopping_cart),
// // //             onPressed: () {
// // //               // Navigate to cart
// // //               // Navigator.push(context, MaterialPageRoute(builder: (context) => ViewCartPage()));
// // //             },
// // //           ),
// // //         ],
// // //       ),
// // //       body: Container(
// // //         decoration: const BoxDecoration(
// // //           gradient: LinearGradient(
// // //             colors: [Color(0xFF0D47A1), Color(0xFF2196F3)],
// // //             begin: Alignment.topCenter,
// // //             end: Alignment.bottomCenter,
// // //           ),
// // //         ),
// // //         child: isLoading
// // //             ? const Center(
// // //           child: Column(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             children: [
// // //               CircularProgressIndicator(color: Colors.white),
// // //               SizedBox(height: 16),
// // //               Text(
// // //                 "Loading products...",
// // //                 style: TextStyle(color: Colors.white, fontSize: 16),
// // //               ),
// // //             ],
// // //           ),
// // //         )
// // //             : products.isEmpty
// // //             ? Center(
// // //           child: Column(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             children: [
// // //               Icon(
// // //                 Icons.inventory_2_outlined,
// // //                 size: 80,
// // //                 color: Colors.white.withOpacity(0.5),
// // //               ),
// // //               const SizedBox(height: 16),
// // //               Text(
// // //                 "No products available",
// // //                 style: TextStyle(color: Colors.white, fontSize: 18),
// // //               ),
// // //               const SizedBox(height: 8),
// // //               Text(
// // //                 "in this category",
// // //                 style: TextStyle(
// // //                   color: Colors.white.withOpacity(0.7),
// // //                   fontSize: 16,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         )
// // //             : RefreshIndicator(
// // //           onRefresh: fetchProducts,
// // //           color: Colors.blue[700],
// // //           backgroundColor: Colors.white,
// // //           child: Column(
// // //             children: [
// // //               Expanded(
// // //                 child: GridView.builder(
// // //                   padding: const EdgeInsets.all(16),
// // //                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// // //                     crossAxisCount: 2,
// // //                     childAspectRatio: 0.75, // Increased to accommodate quantity field
// // //                     crossAxisSpacing: 16,
// // //                     mainAxisSpacing: 16,
// // //                   ),
// // //                   itemCount: products.length,
// // //                   itemBuilder: (context, index) {
// // //                     var product = products[index];
// // //                     int pid = int.tryParse(product['id'].toString()) ?? 0;
// // //                     int stock = int.tryParse(product['stock'].toString()) ?? 0;
// // //
// // //                     // Get or create controller for this product
// // //                     _qtyControllers.putIfAbsent(pid, () => TextEditingController(text: "1"));
// // //                     TextEditingController qtyController = _qtyControllers[pid]!;
// // //
// // //                     return Card(
// // //                       elevation: 4,
// // //                       shape: RoundedRectangleBorder(
// // //                         borderRadius: BorderRadius.circular(12),
// // //                       ),
// // //                       child: Column(
// // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // //                         children: [
// // //                           // Product Image
// // //                           ClipRRect(
// // //                             borderRadius: const BorderRadius.vertical(
// // //                               top: Radius.circular(12),
// // //                             ),
// // //                             child: product['photo'] != null && product['photo'].toString().isNotEmpty
// // //                                 ? Image.network(
// // //                               '$baseUrl${product['photo']}',
// // //                               height: 120,
// // //                               width: double.infinity,
// // //                               fit: BoxFit.cover,
// // //                               errorBuilder: (context, error, stackTrace) {
// // //                                 return Container(
// // //                                   height: 120,
// // //                                   color: Colors.grey[300],
// // //                                   child: Column(
// // //                                     mainAxisAlignment: MainAxisAlignment.center,
// // //                                     children: [
// // //                                       Icon(
// // //                                         Icons.broken_image,
// // //                                         size: 40,
// // //                                         color: Colors.grey[600],
// // //                                       ),
// // //                                       const SizedBox(height: 4),
// // //                                       Text(
// // //                                         'Image',
// // //                                         style: TextStyle(
// // //                                           fontSize: 10,
// // //                                           color: Colors.grey[600],
// // //                                         ),
// // //                                       ),
// // //                                     ],
// // //                                   ),
// // //                                 );
// // //                               },
// // //                             )
// // //                                 : Container(
// // //                               height: 120,
// // //                               color: Colors.grey[300],
// // //                               child: Column(
// // //                                 mainAxisAlignment: MainAxisAlignment.center,
// // //                                 children: [
// // //                                   Icon(
// // //                                     Icons.image,
// // //                                     size: 40,
// // //                                     color: Colors.grey[600],
// // //                                   ),
// // //                                   const SizedBox(height: 4),
// // //                                   Text(
// // //                                     'No Image',
// // //                                     style: TextStyle(
// // //                                       fontSize: 10,
// // //                                       color: Colors.grey[600],
// // //                                     ),
// // //                                   ),
// // //                                 ],
// // //                               ),
// // //                             ),
// // //                           ),
// // //
// // //                           // Product Details
// // //                           Expanded(
// // //                             child: Padding(
// // //                               padding: const EdgeInsets.all(8.0),
// // //                               child: Column(
// // //                                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                                 children: [
// // //                                   Text(
// // //                                     product['name'] ?? 'Unnamed Product',
// // //                                     style: const TextStyle(
// // //                                       fontWeight: FontWeight.bold,
// // //                                       fontSize: 14,
// // //                                     ),
// // //                                     maxLines: 2,
// // //                                     overflow: TextOverflow.ellipsis,
// // //                                   ),
// // //                                   const SizedBox(height: 4),
// // //                                   Text(
// // //                                     '₹ ${product['price'] ?? '0'}',
// // //                                     style: TextStyle(
// // //                                       color: Colors.blue[700],
// // //                                       fontWeight: FontWeight.bold,
// // //                                       fontSize: 16,
// // //                                     ),
// // //                                   ),
// // //                                   const SizedBox(height: 4),
// // //                                   Container(
// // //                                     padding: const EdgeInsets.symmetric(
// // //                                       horizontal: 6,
// // //                                       vertical: 2,
// // //                                     ),
// // //                                     decoration: BoxDecoration(
// // //                                       color: stock > 0
// // //                                           ? Colors.green[50]
// // //                                           : Colors.red[50],
// // //                                       borderRadius: BorderRadius.circular(4),
// // //                                     ),
// // //                                     child: Text(
// // //                                       stock > 0
// // //                                           ? 'In Stock: $stock'
// // //                                           : 'Out of Stock',
// // //                                       style: TextStyle(
// // //                                         fontSize: 10,
// // //                                         color: stock > 0
// // //                                             ? Colors.green[700]
// // //                                             : Colors.red[700],
// // //                                         fontWeight: FontWeight.w500,
// // //                                       ),
// // //                                     ),
// // //                                   ),
// // //
// // //                                   // Quantity field
// // //                                   if (stock > 0) ...[
// // //                                     const SizedBox(height: 6),
// // //                                     Container(
// // //                                       height: 35,
// // //                                       child: TextField(
// // //                                         controller: qtyController,
// // //                                         keyboardType: TextInputType.number,
// // //                                         decoration: InputDecoration(
// // //                                           contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
// // //                                           labelText: "Qty",
// // //                                           border: OutlineInputBorder(
// // //                                             borderRadius: BorderRadius.circular(6),
// // //                                           ),
// // //                                         ),
// // //                                       ),
// // //                                     ),
// // //                                   ],
// // //
// // //                                   const Spacer(),
// // //
// // //                                   // Action buttons row
// // //                                   Row(
// // //                                     children: [
// // //                                       // Add to Cart button
// // //                                       Expanded(
// // //                                         child: SizedBox(
// // //                                           height: 35,
// // //                                           child: ElevatedButton(
// // //                                             onPressed: stock > 0
// // //                                                 ? () {
// // //                                               int qty = int.tryParse(qtyController.text) ?? 0;
// // //                                               if (qty <= 0) {
// // //                                                 _showError("Enter valid quantity");
// // //                                               } else if (qty > stock) {
// // //                                                 _showError("Only $stock in stock!");
// // //                                               } else {
// // //                                                 addToCart(product['id'].toString(), qty.toString());
// // //                                               }
// // //                                             }
// // //                                                 : null,
// // //                                             style: ElevatedButton.styleFrom(
// // //                                               backgroundColor: stock > 0
// // //                                                   ? Colors.blue[700]
// // //                                                   : Colors.grey,
// // //                                               foregroundColor: Colors.white,
// // //                                               shape: RoundedRectangleBorder(
// // //                                                 borderRadius: BorderRadius.circular(6),
// // //                                               ),
// // //                                               padding: const EdgeInsets.symmetric(vertical: 0),
// // //                                               elevation: stock > 0 ? 2 : 0,
// // //                                             ),
// // //                                             child: Text(
// // //                                               stock > 0 ? 'Cart' : 'Out',
// // //                                               style: const TextStyle(fontSize: 11),
// // //                                             ),
// // //                                           ),
// // //                                         ),
// // //                                       ),
// // //                                       const SizedBox(width: 4),
// // //                                       // Wishlist button
// // //                                       SizedBox(
// // //                                         height: 35,
// // //                                         child: IconButton(
// // //                                           icon: const Icon(Icons.favorite_border, color: Colors.red, size: 20),
// // //                                           onPressed: () => addToWishlist(product['id'].toString()),
// // //                                           style: IconButton.styleFrom(
// // //                                             backgroundColor: Colors.white,
// // //                                             shape: RoundedRectangleBorder(
// // //                                               borderRadius: BorderRadius.circular(6),
// // //                                             ),
// // //                                           ),
// // //                                         ),
// // //                                       ),
// // //                                     ],
// // //                                   ),
// // //                                 ],
// // //                               ),
// // //                             ),
// // //                           ),
// // //                         ],
// // //                       ),
// // //                     );
// // //                   },
// // //                 ),
// // //               ),
// // //               // Total amount footer
// // //               Container(
// // //                 color: Colors.blue.shade100,
// // //                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
// // //                 child: Row(
// // //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //                   children: [
// // //                     const Text(
// // //                       "Cart Total:",
// // //                       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// // //                     ),
// // //                     Text(
// // //                       "₹${totalPrice.toStringAsFixed(2)}",
// // //                       style: const TextStyle(
// // //                         fontSize: 16,
// // //                         fontWeight: FontWeight.bold,
// // //                         color: Colors.blue,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// //
// //
// //
// // //
// // //
// // // import 'dart:convert';
// // // import 'package:flutter/material.dart';
// // // import 'package:http/http.dart' as http;
// // // import 'package:shared_preferences/shared_preferences.dart';
// // // import 'package:trawldoor/wishlist.dart';
// // //
// // // class ViewProductsindustrybased extends StatefulWidget {
// // //   const ViewProductsindustrybased({Key? key}) : super(key: key);
// // //
// // //   @override
// // //   State<ViewProductsindustrybased> createState() => _ViewProductsPageState();
// // // }
// // //
// // // class _ViewProductsPageState extends State<ViewProductsindustrybased> {
// // //   List<dynamic> products = [];
// // //   String? lid;
// // //   String? baseUrl;
// // //   bool loading = true;
// // //   double totalPrice = 0.0;
// // //   int wishlistCount = 0;
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _loadPrefsAndFetchProducts();
// // //   }
// // //
// // //   Future<void> _loadPrefsAndFetchProducts() async {
// // //     SharedPreferences sh = await SharedPreferences.getInstance();
// // //     baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000";
// // //     lid = sh.getString('lid');
// // //     await fetchProducts();
// // //     await fetchTotalAmount();
// // //     await fetchWishlistCount();
// // //   }
// // //
// // //   Future<void> fetchProducts() async {
// // //     try {
// // //       var url = Uri.parse("$baseUrl/myapp/user_view_products_by_industry/");
// // //       var response = await http.get(url);
// // //
// // //       if (response.statusCode == 200) {
// // //         var jsonData = json.decode(response.body);
// // //         if (jsonData['status'] == 'ok') {
// // //           setState(() {
// // //             products = jsonData['data'];
// // //             loading = false;
// // //           });
// // //         } else {
// // //           setState(() => loading = false);
// // //         }
// // //       }
// // //     } catch (e) {
// // //       print("Error fetching products: $e");
// // //       setState(() => loading = false);
// // //     }
// // //   }
// // //
// // //   Future<void> fetchTotalAmount() async {
// // //     try {
// // //       var url = Uri.parse("$baseUrl/myapp/user_view_total_amount/");
// // //       var response = await http.post(url, body: {'lid': lid ?? ''});
// // //
// // //       if (response.statusCode == 200) {
// // //         var jsonData = json.decode(response.body);
// // //         if (jsonData['status'] == 'ok') {
// // //           setState(() {
// // //             totalPrice = double.tryParse(jsonData['totalprice'].toString()) ?? 0.0;
// // //           });
// // //         }
// // //       }
// // //     } catch (e) {
// // //       print("Error fetching total: $e");
// // //     }
// // //   }
// // //
// // //   Future<void> fetchWishlistCount() async {
// // //     try {
// // //       var url = Uri.parse("$baseUrl/myapp/view_wishlist/");
// // //       var response = await http.post(url, body: {'lid': lid ?? ''});
// // //       if (response.statusCode == 200) {
// // //         var data = json.decode(response.body);
// // //         if (data['status'] == 'ok') {
// // //           setState(() {
// // //             wishlistCount = data['data'].length;
// // //           });
// // //         }
// // //       }
// // //     } catch (e) {
// // //       print("Error fetching wishlist count: $e");
// // //     }
// // //   }
// // //
// // //   Future<void> addToCart(String pid, String qty) async {
// // //     try {
// // //       var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
// // //       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': qty});
// // //       var data = json.decode(response.body);
// // //
// // //       if (data['status'] == 'ok') {
// // //         double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
// // //         setState(() => totalPrice = newTotal);
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           const SnackBar(content: Text("✅ Added to cart!"), backgroundColor: Colors.green),
// // //         );
// // //         await fetchProducts();
// // //       } else if (data['status'] == 'no_stock') {
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           const SnackBar(content: Text("⚠️ Not enough stock available!")),
// // //         );
// // //       }
// // //     } catch (e) {
// // //       print("Error adding to cart: $e");
// // //     }
// // //   }
// // //
// // //   Future<void> addToWishlist(String pid) async {
// // //     try {
// // //       var url = Uri.parse("$baseUrl/myapp/add_to_wishlist/");
// // //       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
// // //       var data = json.decode(response.body);
// // //
// // //       if (data['status'] == 'ok') {
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           const SnackBar(content: Text("⭐ Added to wishlist!"), backgroundColor: Colors.orange),
// // //         );
// // //         await fetchWishlistCount();
// // //       } else if (data['status'] == 'exists') {
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           const SnackBar(content: Text("⚠️ Already in wishlist!"), backgroundColor: Colors.grey),
// // //         );
// // //       }
// // //     } catch (e) {
// // //       print("Error adding to wishlist: $e");
// // //     }
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: Colors.green.shade50,
// // //       appBar: AppBar(
// // //         backgroundColor: Colors.green.shade700,
// // //         title: const Text("🛍️ Available Products"),
// // //         actions: [
// // //           Stack(
// // //             alignment: Alignment.topRight,
// // //             children: [
// // //               IconButton(
// // //                 icon: const Icon(Icons.favorite, color: Colors.red),
// // //                 onPressed: () async {
// // //                   final newCount = await Navigator.push(
// // //                     context,
// // //                     MaterialPageRoute(builder: (context) => const WishlistPage()),
// // //                   );
// // //                   if (newCount != null) {
// // //                     setState(() => wishlistCount = newCount);
// // //                   }
// // //                 },
// // //               ),
// // //               if (wishlistCount > 0)
// // //                 Positioned(
// // //                   right: 6,
// // //                   top: 6,
// // //                   child: Container(
// // //                     padding: const EdgeInsets.all(2),
// // //                     decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
// // //                     child: Text(
// // //                       wishlistCount.toString(),
// // //                       style: const TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.bold),
// // //                     ),
// // //                   ),
// // //                 ),
// // //             ],
// // //           ),
// // //         ],
// // //       ),
// // //       body: loading
// // //           ? const Center(child: CircularProgressIndicator())
// // //           : products.isEmpty
// // //           ? const Center(child: Text("No products available"))
// // //           : Column(
// // //         children: [
// // //           Expanded(
// // //             child: ListView.builder(
// // //               padding: const EdgeInsets.all(12),
// // //               itemCount: products.length,
// // //               itemBuilder: (context, index) {
// // //                 final item = products[index];
// // //                 final TextEditingController qtyController = TextEditingController(text: "1");
// // //                 int stock = int.tryParse(item['stock'].toString()) ?? 0;
// // //
// // //                 return Card(
// // //                   elevation: 5,
// // //                   margin: const EdgeInsets.symmetric(vertical: 8),
// // //                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
// // //                   child: Padding(
// // //                     padding: const EdgeInsets.all(12),
// // //                     child: Column(
// // //                       crossAxisAlignment: CrossAxisAlignment.start,
// // //                       children: [
// // //                         Row(
// // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // //                           children: [
// // //                             ClipRRect(
// // //                               borderRadius: BorderRadius.circular(10),
// // //                               child: Image.network(
// // //                                 "$baseUrl${item['photo']}",
// // //                                 height: 90,
// // //                                 width: 90,
// // //                                 fit: BoxFit.cover,
// // //                                 errorBuilder: (context, error, stackTrace) =>
// // //                                 const Icon(Icons.image_not_supported, size: 80),
// // //                               ),
// // //                             ),
// // //                             const SizedBox(width: 12),
// // //                             Expanded(
// // //                               child: Column(
// // //                                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                                 children: [
// // //                                   Text(item['name'],
// // //                                       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// // //                                   const SizedBox(height: 4),
// // //                                   Text(item['description'],
// // //                                       maxLines: 2,
// // //                                       overflow: TextOverflow.ellipsis,
// // //                                       style: const TextStyle(color: Colors.black54)),
// // //                                   const SizedBox(height: 4),
// // //                                   Text("Price: ₹${item['price']}",
// // //                                       style: const TextStyle(color: Colors.black87)),
// // //                                   Text("Stock: ${item['stock']}",
// // //                                       style: TextStyle(color: stock > 0 ? Colors.green : Colors.red)),
// // //                                 ],
// // //                               ),
// // //                             ),
// // //                           ],
// // //                         ),
// // //                         const SizedBox(height: 10),
// // //                         Row(
// // //                           children: [
// // //                             Expanded(
// // //                               child: TextField(
// // //                                 controller: qtyController,
// // //                                 keyboardType: TextInputType.number,
// // //                                 decoration: InputDecoration(
// // //                                   labelText: "Quantity",
// // //                                   border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
// // //                                 ),
// // //                               ),
// // //                             ),
// // //                             const SizedBox(width: 8),
// // //                             stock > 0
// // //                                 ? ElevatedButton.icon(
// // //                               onPressed: () {
// // //                                 int qty = int.tryParse(qtyController.text) ?? 0;
// // //                                 if (qty <= 0) {
// // //                                   ScaffoldMessenger.of(context).showSnackBar(
// // //                                     const SnackBar(content: Text("⚠️ Enter valid quantity")),
// // //                                   );
// // //                                 } else if (qty > stock) {
// // //                                   ScaffoldMessenger.of(context).showSnackBar(
// // //                                     SnackBar(content: Text("Only $stock in stock! Reduce quantity.")),
// // //                                   );
// // //                                 } else {
// // //                                   addToCart(item['id'].toString(), qty.toString());
// // //                                 }
// // //                               },
// // //                               icon: const Icon(Icons.add_shopping_cart),
// // //                               label: const Text("Add to Cart"),
// // //                               style: ElevatedButton.styleFrom(
// // //                                 backgroundColor: Colors.green.shade700,
// // //                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
// // //                               ),
// // //                             )
// // //                                 : const Text(
// // //                               "Out of stock",
// // //                               style: TextStyle(color: Colors.red, fontSize: 16, fontWeight: FontWeight.bold),
// // //                             ),
// // //                             const SizedBox(width: 5),
// // //                             IconButton(
// // //                               icon: const Icon(Icons.favorite_border, color: Colors.red),
// // //                               onPressed: () => addToWishlist(item['id'].toString()),
// // //                             ),
// // //                           ],
// // //                         ),
// // //                       ],
// // //                     ),
// // //                   ),
// // //                 );
// // //               },
// // //             ),
// // //           ),
// // //           Container(
// // //             color: Colors.green.shade100,
// // //             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
// // //             child: Row(
// // //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //               children: [
// // //                 const Text("Total:",
// // //                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// // //                 Text("₹${totalPrice.toStringAsFixed(2)}",
// // //                     style: const TextStyle(
// // //                         fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
// // //               ],
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
// // //
// // //
// // //
// // //
// // //
// //
// //
// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:trawldoor/wishlist.dart';
// //
// // class ViewProductsindustrybased extends StatefulWidget {
// //   final int industryId;
// //   final int categoryId;
// //   final String industryName;
// //   final String categoryName;
// //
// //   const ViewProductsindustrybased({
// //     Key? key,
// //     required this.industryId,
// //     required this.categoryId,
// //     required this.industryName,
// //     required this.categoryName,
// //   }) : super(key: key);
// //
// //   @override
// //   State<ViewProductsindustrybased> createState() => _ViewProductsPageState();
// // }
// //
// // class _ViewProductsPageState extends State<ViewProductsindustrybased> {
// //   List<dynamic> products = [];
// //   String? lid;
// //   String? baseUrl;
// //   String? imgBaseUrl;
// //   bool loading = true;
// //   double totalPrice = 0.0;
// //   int wishlistCount = 0;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadPrefsAndFetchProducts();
// //   }
// //
// //   Future<void> _loadPrefsAndFetchProducts() async {
// //     SharedPreferences sh = await SharedPreferences.getInstance();
// //     setState(() {
// //       baseUrl = sh.getString('url') ?? "http://192.168.1.100:8000";
// //       imgBaseUrl = sh.getString('imgurl') ?? "http://192.168.1.100:8000";
// //       lid = sh.getString('lid');
// //     });
// //     await fetchProducts();
// //     await fetchTotalAmount();
// //     await fetchWishlistCount();
// //   }
// //
// //   Future<void> fetchProducts() async {
// //     try {
// //       var url = Uri.parse("$baseUrl/myapp/user_view_products_by_industry/");
// //       var response = await http.post(
// //         url,
// //         body: {
// //           'iid': widget.industryId.toString(),
// //           'cid': widget.categoryId.toString(),
// //         },
// //       );
// //
// //       if (response.statusCode == 200) {
// //         var jsonData = json.decode(response.body);
// //         if (jsonData['status'] == 'ok') {
// //           setState(() {
// //             products = jsonData['data'];
// //             loading = false;
// //           });
// //         } else {
// //           setState(() => loading = false);
// //           _showError('Failed to load products');
// //         }
// //       } else {
// //         setState(() => loading = false);
// //         _showError('Server error: ${response.statusCode}');
// //       }
// //     } catch (e) {
// //       print("Error fetching products: $e");
// //       setState(() => loading = false);
// //       _showError('Network error. Please check connection.');
// //     }
// //   }
// //
// //   Future<void> fetchTotalAmount() async {
// //     try {
// //       var url = Uri.parse("$baseUrl/myapp/user_view_total_amount/");
// //       var response = await http.post(url, body: {'lid': lid ?? ''});
// //
// //       if (response.statusCode == 200) {
// //         var jsonData = json.decode(response.body);
// //         if (jsonData['status'] == 'ok') {
// //           setState(() {
// //             totalPrice = double.tryParse(jsonData['totalprice'].toString()) ?? 0.0;
// //           });
// //         }
// //       }
// //     } catch (e) {
// //       print("Error fetching total: $e");
// //     }
// //   }
// //
// //   Future<void> fetchWishlistCount() async {
// //     try {
// //       var url = Uri.parse("$baseUrl/myapp/view_wishlist/");
// //       var response = await http.post(url, body: {'lid': lid ?? ''});
// //       if (response.statusCode == 200) {
// //         var data = json.decode(response.body);
// //         if (data['status'] == 'ok') {
// //           setState(() {
// //             wishlistCount = data['data'].length;
// //           });
// //         }
// //       }
// //     } catch (e) {
// //       print("Error fetching wishlist count: $e");
// //     }
// //   }
// //
// //   Future<void> addToCart(String pid, String qty) async {
// //     try {
// //       var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
// //       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': qty});
// //       var data = json.decode(response.body);
// //
// //       if (data['status'] == 'ok') {
// //         double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
// //         setState(() => totalPrice = newTotal);
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text("✅ Added to cart!"), backgroundColor: Colors.green),
// //         );
// //         await fetchProducts();
// //       } else if (data['status'] == 'no_stock') {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text("⚠️ Not enough stock available!")),
// //         );
// //       }
// //     } catch (e) {
// //       print("Error adding to cart: $e");
// //       _showError('Failed to add to cart');
// //     }
// //   }
// //
// //   Future<void> addToWishlist(String pid) async {
// //     try {
// //       var url = Uri.parse("$baseUrl/myapp/add_to_wishlist/");
// //       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
// //       var data = json.decode(response.body);
// //
// //       if (data['status'] == 'ok') {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text("⭐ Added to wishlist!"), backgroundColor: Colors.orange),
// //         );
// //         await fetchWishlistCount();
// //       } else if (data['status'] == 'exists') {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text("⚠️ Already in wishlist!"), backgroundColor: Colors.grey),
// //         );
// //       }
// //     } catch (e) {
// //       print("Error adding to wishlist: $e");
// //       _showError('Failed to add to wishlist');
// //     }
// //   }
// //
// //   void _showError(String message) {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text(message),
// //         backgroundColor: Colors.red,
// //         duration: const Duration(seconds: 3),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.green.shade50,
// //       appBar: AppBar(
// //         backgroundColor: Colors.green.shade700,
// //         title: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               widget.industryName,
// //               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
// //             ),
// //             Text(
// //               widget.categoryName,
// //               style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
// //             ),
// //           ],
// //         ),
// //         actions: [
// //           Stack(
// //             alignment: Alignment.topRight,
// //             children: [
// //               IconButton(
// //                 icon: const Icon(Icons.favorite, color: Colors.white),
// //                 onPressed: () async {
// //                   final newCount = await Navigator.push(
// //                     context,
// //                     MaterialPageRoute(builder: (context) => const WishlistPage()),
// //                   );
// //                   if (newCount != null) {
// //                     setState(() => wishlistCount = newCount);
// //                   }
// //                 },
// //               ),
// //               if (wishlistCount > 0)
// //                 Positioned(
// //                   right: 6,
// //                   top: 6,
// //                   child: Container(
// //                     padding: const EdgeInsets.all(2),
// //                     decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
// //                     child: Text(
// //                       wishlistCount.toString(),
// //                       style: const TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.bold),
// //                     ),
// //                   ),
// //                 ),
// //             ],
// //           ),
// //         ],
// //       ),
// //       body: loading
// //           ? const Center(child: CircularProgressIndicator())
// //           : products.isEmpty
// //           ? Center(
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Icon(
// //               Icons.inventory_2_outlined,
// //               size: 80,
// //               color: Colors.grey.shade400,
// //             ),
// //             const SizedBox(height: 16),
// //             Text(
// //               "No products available",
// //               style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
// //             ),
// //             const SizedBox(height: 8),
// //             Text(
// //               "in ${widget.industryName} - ${widget.categoryName}",
// //               style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
// //             ),
// //           ],
// //         ),
// //       )
// //           : Column(
// //         children: [
// //           Expanded(
// //             child: RefreshIndicator(
// //               onRefresh: fetchProducts,
// //               color: Colors.green.shade700,
// //               child: ListView.builder(
// //                 padding: const EdgeInsets.all(12),
// //                 itemCount: products.length,
// //                 itemBuilder: (context, index) {
// //                   final item = products[index];
// //                   final TextEditingController qtyController = TextEditingController(text: "1");
// //                   int stock = int.tryParse(item['stock'].toString()) ?? 0;
// //
// //                   return Card(
// //                     elevation: 5,
// //                     margin: const EdgeInsets.symmetric(vertical: 8),
// //                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
// //                     child: Padding(
// //                       padding: const EdgeInsets.all(12),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Row(
// //                             crossAxisAlignment: CrossAxisAlignment.start,
// //                             children: [
// //                               ClipRRect(
// //                                 borderRadius: BorderRadius.circular(10),
// //                                 child: item['photo'] != null && item['photo'].toString().isNotEmpty
// //                                     ? Image.network(
// //                                   "$imgBaseUrl${item['photo']}",
// //                                   height: 90,
// //                                   width: 90,
// //                                   fit: BoxFit.cover,
// //                                   errorBuilder: (context, error, stackTrace) =>
// //                                       Container(
// //                                         height: 90,
// //                                         width: 90,
// //                                         color: Colors.grey.shade200,
// //                                         child: const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
// //                                       ),
// //                                 )
// //                                     : Container(
// //                                   height: 90,
// //                                   width: 90,
// //                                   color: Colors.grey.shade200,
// //                                   child: const Icon(Icons.image, size: 40, color: Colors.grey),
// //                                 ),
// //                               ),
// //                               const SizedBox(width: 12),
// //                               Expanded(
// //                                 child: Column(
// //                                   crossAxisAlignment: CrossAxisAlignment.start,
// //                                   children: [
// //                                     Text(
// //                                       item['name'] ?? 'Unnamed Product',
// //                                       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                                     ),
// //                                     const SizedBox(height: 4),
// //                                     Text(
// //                                       item['description'] ?? 'No description',
// //                                       maxLines: 2,
// //                                       overflow: TextOverflow.ellipsis,
// //                                       style: const TextStyle(color: Colors.black54),
// //                                     ),
// //                                     const SizedBox(height: 4),
// //                                     Text(
// //                                       "Industry: ${item['INDUSTRY'] ?? 'N/A'}",
// //                                       style: const TextStyle(color: Colors.blue, fontSize: 12),
// //                                     ),
// //                                     const SizedBox(height: 4),
// //                                     Text(
// //                                       "Price: ₹${item['price'] ?? '0'}",
// //                                       style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
// //                                     ),
// //                                     Text(
// //                                       "Stock: ${item['stock'] ?? '0'}",
// //                                       style: TextStyle(
// //                                         color: stock > 0 ? Colors.green : Colors.red,
// //                                         fontWeight: FontWeight.w500,
// //                                       ),
// //                                     ),
// //                                   ],
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                           const SizedBox(height: 10),
// //                           Row(
// //                             children: [
// //                               Expanded(
// //                                 flex: 2,
// //                                 child: TextField(
// //                                   controller: qtyController,
// //                                   keyboardType: TextInputType.number,
// //                                   decoration: InputDecoration(
// //                                     labelText: "Quantity",
// //                                     border: OutlineInputBorder(
// //                                       borderRadius: BorderRadius.circular(10),
// //                                     ),
// //                                     contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
// //                                   ),
// //                                 ),
// //                               ),
// //                               const SizedBox(width: 8),
// //                               Expanded(
// //                                 flex: 3,
// //                                 child: stock > 0
// //                                     ? ElevatedButton.icon(
// //                                   onPressed: () {
// //                                     int qty = int.tryParse(qtyController.text) ?? 0;
// //                                     if (qty <= 0) {
// //                                       ScaffoldMessenger.of(context).showSnackBar(
// //                                         const SnackBar(content: Text("⚠️ Enter valid quantity")),
// //                                       );
// //                                     } else if (qty > stock) {
// //                                       ScaffoldMessenger.of(context).showSnackBar(
// //                                         SnackBar(content: Text("Only $stock in stock! Reduce quantity.")),
// //                                       );
// //                                     } else {
// //                                       addToCart(item['id'].toString(), qty.toString());
// //                                     }
// //                                   },
// //                                   icon: const Icon(Icons.add_shopping_cart, size: 18),
// //                                   label: const Text("Add", style: TextStyle(fontSize: 12)),
// //                                   style: ElevatedButton.styleFrom(
// //                                     backgroundColor: Colors.green.shade700,
// //                                     foregroundColor: Colors.white,
// //                                     shape: RoundedRectangleBorder(
// //                                       borderRadius: BorderRadius.circular(10),
// //                                     ),
// //                                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
// //                                   ),
// //                                 )
// //                                     : Container(
// //                                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
// //                                   decoration: BoxDecoration(
// //                                     color: Colors.grey.shade200,
// //                                     borderRadius: BorderRadius.circular(10),
// //                                   ),
// //                                   child: const Text(
// //                                     "Out of stock",
// //                                     style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold),
// //                                     textAlign: TextAlign.center,
// //                                   ),
// //                                 ),
// //                               ),
// //                               const SizedBox(width: 5),
// //                               IconButton(
// //                                 icon: const Icon(Icons.favorite_border, color: Colors.red),
// //                                 onPressed: () => addToWishlist(item['id'].toString()),
// //                                 constraints: const BoxConstraints(),
// //                                 padding: const EdgeInsets.all(8),
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   );
// //                 },
// //               ),
// //             ),
// //           ),
// //           Container(
// //             color: Colors.green.shade100,
// //             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
// //             child: Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //               children: [
// //                 const Text(
// //                   "Total:",
// //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                 ),
// //                 Text(
// //                   "₹${totalPrice.toStringAsFixed(2)}",
// //                   style: const TextStyle(
// //                     fontSize: 18,
// //                     fontWeight: FontWeight.bold,
// //                     color: Colors.green,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:trawldoor/wishlist.dart';
// import 'package:trawldoor/view_cart.dart';
// import 'package:trawldoor/view user order details.dart';
// import 'package:trawldoor/view product category 1.dart';
//
// class ViewProductsindustrybased extends StatefulWidget {
//   final int industryId;
//   final int categoryId;
//   final String industryName;
//   final String categoryName;
//
//   const ViewProductsindustrybased({
//     Key? key,
//     required this.industryId,
//     required this.categoryId,
//     required this.industryName,
//     required this.categoryName,
//   }) : super(key: key);
//
//   @override
//   State<ViewProductsindustrybased> createState() => _ViewProductsPageState();
// }
//
// class _ViewProductsPageState extends State<ViewProductsindustrybased> with SingleTickerProviderStateMixin {
//   List<dynamic> products = [];
//   String? lid;
//   String? baseUrl;
//   String? imgBaseUrl;
//   bool loading = true;
//   double totalPrice = 0.0;
//   int wishlistCount = 0;
//   int cartCount = 0;
//
//   // Animation Controller
//   late AnimationController _animationController;
//
//   // Search functionality
//   final TextEditingController _searchController = TextEditingController();
//   List<dynamic> _filteredProducts = [];
//   bool _isSearching = false;
//
//   // Bottom Navigation Bar Variables
//   int _currentIndex = 1; // 1 = Categories (since we're in products flow)
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );
//     _loadPrefsAndFetchProducts();
//     _searchController.addListener(_filterProducts);
//   }
//
//   @override
//   void dispose() {
//     _searchController.dispose();
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   void _filterProducts() {
//     String query = _searchController.text.toLowerCase();
//     setState(() {
//       if (query.isEmpty) {
//         _filteredProducts = products;
//         _isSearching = false;
//       } else {
//         _filteredProducts = products.where((product) {
//           return product['name'].toLowerCase().contains(query) ||
//               product['description'].toLowerCase().contains(query);
//         }).toList();
//         _isSearching = true;
//       }
//     });
//   }
//
//   Future<void> _loadPrefsAndFetchProducts() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       baseUrl = sh.getString('url') ?? "http://192.168.1.100:8000";
//       imgBaseUrl = sh.getString('imgurl') ?? "http://192.168.1.100:8000";
//       lid = sh.getString('lid');
//     });
//     await Future.wait([
//       fetchProducts(),
//       fetchTotalAmount(),
//       fetchWishlistCount(),
//       fetchCartCount(),
//     ]);
//   }
//
//   Future<void> fetchProducts() async {
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_view_products_by_industry/");
//       var response = await http.post(
//         url,
//         body: {
//           'iid': widget.industryId.toString(),
//           'cid': widget.categoryId.toString(),
//         },
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             products = jsonData['data'];
//             _filteredProducts = products;
//             loading = false;
//           });
//         } else {
//           setState(() => loading = false);
//           _showError('Failed to load products');
//         }
//       } else {
//         setState(() => loading = false);
//         _showError('Server error: ${response.statusCode}');
//       }
//     } catch (e) {
//       print("Error fetching products: $e");
//       setState(() => loading = false);
//       _showError('Network error. Please check connection.');
//     }
//   }
//
//   Future<void> fetchTotalAmount() async {
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_view_total_amount/");
//       var response = await http.post(url, body: {'lid': lid ?? ''});
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             totalPrice = double.tryParse(jsonData['totalprice'].toString()) ?? 0.0;
//           });
//         }
//       }
//     } catch (e) {
//       print("Error fetching total: $e");
//     }
//   }
//
//   Future<void> fetchWishlistCount() async {
//     try {
//       var url = Uri.parse("$baseUrl/myapp/view_wishlist/");
//       var response = await http.post(url, body: {'lid': lid ?? ''});
//       if (response.statusCode == 200) {
//         var data = json.decode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             wishlistCount = data['data'].length;
//           });
//         }
//       }
//     } catch (e) {
//       print("Error fetching wishlist count: $e");
//     }
//   }
//
//   Future<void> fetchCartCount() async {
//     try {
//       var url = Uri.parse("$baseUrl/myapp/view_cart_count/");
//       var response = await http.post(url, body: {'lid': lid ?? ''});
//       if (response.statusCode == 200) {
//         var data = json.decode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             cartCount = data['count'] ?? 0;
//           });
//         }
//       }
//     } catch (e) {
//       print("Error fetching cart count: $e");
//     }
//   }
//
//   Future<void> addToCart(String pid, String qty) async {
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
//       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': qty});
//       var data = json.decode(response.body);
//
//       if (data['status'] == 'ok') {
//         double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
//         setState(() => totalPrice = newTotal);
//
//         // Animate the addition
//         _animationController.forward().then((_) => _animationController.reverse());
//
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: const [
//                 Icon(Icons.check_circle, color: Colors.white),
//                 SizedBox(width: 8),
//                 Text("✅ Added to cart!"),
//               ],
//             ),
//             backgroundColor: Colors.green,
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//             duration: const Duration(seconds: 2),
//           ),
//         );
//         await fetchProducts();
//         await fetchTotalAmount();
//         await fetchCartCount();
//       } else if (data['status'] == 'no_stock') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: const [
//                 Icon(Icons.warning, color: Colors.white),
//                 SizedBox(width: 8),
//                 Text("⚠️ Not enough stock available!"),
//               ],
//             ),
//             backgroundColor: Colors.orange,
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//           ),
//         );
//       }
//     } catch (e) {
//       print("Error adding to cart: $e");
//       _showError('Failed to add to cart');
//     }
//   }
//
//   Future<void> addToWishlist(String pid) async {
//     try {
//       var url = Uri.parse("$baseUrl/myapp/add_to_wishlist/");
//       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
//       var data = json.decode(response.body);
//
//       if (data['status'] == 'ok') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: const [
//                 Icon(Icons.favorite, color: Colors.white),
//                 SizedBox(width: 8),
//                 Text("⭐ Added to wishlist!"),
//               ],
//             ),
//             backgroundColor: Colors.pink,
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//           ),
//         );
//         await fetchWishlistCount();
//       } else if (data['status'] == 'exists') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: const [
//                 Icon(Icons.info, color: Colors.white),
//                 SizedBox(width: 8),
//                 Text("⚠️ Already in wishlist!"),
//               ],
//             ),
//             backgroundColor: Colors.grey,
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//           ),
//         );
//       }
//     } catch (e) {
//       print("Error adding to wishlist: $e");
//       _showError('Failed to add to wishlist');
//     }
//   }
//
//   void _showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             const Icon(Icons.error_outline, color: Colors.white),
//             const SizedBox(width: 8),
//             Text(message),
//           ],
//         ),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }
//
//   // Handle bottom navigation tap
//   void _onBottomNavTap(int index) {
//     setState(() {
//       _currentIndex = index;
//     });
//
//     switch (index) {
//       case 0: // Home
//         Navigator.popUntil(context, (route) => route.isFirst);
//         break;
//       case 1: // Categories - go back to categories
//         Navigator.pop(context);
//         break;
//       case 2: // Wishlist
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => const WishlistPage()),
//         ).then((newCount) {
//           if (newCount != null) {
//             setState(() {
//               wishlistCount = newCount;
//             });
//           }
//         });
//         break;
//       case 3: // Cart
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewCartPage()),
//         ).then((_) {
//           fetchTotalAmount();
//           fetchCartCount();
//         });
//         break;
//       case 4: // Order Status
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => MyOrdersPage()),
//         );
//         break;
//     }
//   }
//
//   // Generate gradient based on product index
//   List<Color> _getGradientForIndex(int index) {
//     final gradients = [
//       [const Color(0xFF43A047), const Color(0xFF66BB6A)], // Green
//       [const Color(0xFF7B1FA2), const Color(0xFF9C27B0)], // Purple
//       [const Color(0xFFE53935), const Color(0xFFEF5350)], // Red
//       [const Color(0xFF1565C0), const Color(0xFF42A5F5)], // Blue
//       [const Color(0xFFFF8F00), const Color(0xFFFFB300)], // Orange
//       [const Color(0xFF00838F), const Color(0xFF00ACC1)], // Cyan
//     ];
//     return gradients[index % gradients.length];
//   }
//
//   // Enhanced Product Card
//   Widget _buildProductCard(Map<String, dynamic> item, int index) {
//     final pid = item['id'].toString();
//     final TextEditingController qtyController = TextEditingController(text: "1");
//     int stock = int.tryParse(item['stock'].toString()) ?? 0;
//     final gradient = _getGradientForIndex(index);
//
//     final imageUrl = (imgBaseUrl != null && item['photo'] != null)
//         ? "$imgBaseUrl${item['photo']}"
//         : null;
//
//     return AnimatedContainer(
//       duration: Duration(milliseconds: 300 + (index * 50)),
//       curve: Curves.easeOut,
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       child: Card(
//         elevation: 4,
//         shadowColor: gradient[0].withOpacity(0.3),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Product Image with gradient border
//                   Stack(
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: imageUrl != null
//                             ? Hero(
//                           tag: 'product_$pid',
//                           child: Image.network(
//                             imageUrl,
//                             height: 100,
//                             width: 100,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) =>
//                                 Container(
//                                   height: 100,
//                                   width: 100,
//                                   color: Colors.grey.shade200,
//                                   child: Icon(Icons.image_not_supported, color: Colors.grey.shade400),
//                                 ),
//                           ),
//                         )
//                             : Container(
//                           height: 100,
//                           width: 100,
//                           color: Colors.grey.shade200,
//                           child: Icon(Icons.image, color: Colors.grey.shade400),
//                         ),
//                       ),
//                       if (stock < 5 && stock > 0) // Low stock badge
//                         Positioned(
//                           top: 5,
//                           left: 5,
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                             decoration: BoxDecoration(
//                               color: Colors.orange,
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: const Text(
//                               "LOW STOCK",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 8,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                   const SizedBox(width: 12),
//                   // Product Details
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Text(
//                                 item['name'] ?? 'Unnamed Product',
//                                 style: const TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             ),
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                               decoration: BoxDecoration(
//                                 color: stock > 0 ? Colors.green.shade50 : Colors.red.shade50,
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Text(
//                                 stock > 0 ? "In Stock" : "Out",
//                                 style: TextStyle(
//                                   fontSize: 10,
//                                   color: stock > 0 ? Colors.green.shade700 : Colors.red.shade700,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           item['description'] ?? 'No description',
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 12,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         // Industry chip
//                         Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                           decoration: BoxDecoration(
//                             color: Colors.blue.shade50,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Text(
//                             item['INDUSTRY'] ?? widget.industryName,
//                             style: TextStyle(
//                               fontSize: 10,
//                               color: Colors.blue.shade700,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Row(
//                           children: [
//                             Text(
//                               "₹${item['price'] ?? '0'}",
//                               style: TextStyle(
//                                 color: Colors.green.shade700,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 18,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             if (index % 2 == 0) // Simulate discount
//                               Text(
//                                 "₹${(double.parse(item['price'].toString()) * 1.2).toStringAsFixed(0)}",
//                                 style: TextStyle(
//                                   color: Colors.grey.shade400,
//                                   fontSize: 12,
//                                   decoration: TextDecoration.lineThrough,
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               // Quantity and Add to Cart Row
//               Row(
//                 children: [
//                   // Quantity Selector
//                   Container(
//                     width: 100,
//                     height: 40,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.grey.shade300),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: IconButton(
//                             icon: const Icon(Icons.remove, size: 16),
//                             onPressed: () {
//                               int currentQty = int.tryParse(qtyController.text) ?? 1;
//                               if (currentQty > 1) {
//                                 qtyController.text = (currentQty - 1).toString();
//                               }
//                             },
//                             padding: EdgeInsets.zero,
//                             constraints: const BoxConstraints(),
//                           ),
//                         ),
//                         Expanded(
//                           child: TextField(
//                             controller: qtyController,
//                             keyboardType: TextInputType.number,
//                             textAlign: TextAlign.center,
//                             decoration: const InputDecoration(
//                               border: InputBorder.none,
//                               contentPadding: EdgeInsets.zero,
//                             ),
//                             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
//                           ),
//                         ),
//                         Expanded(
//                           child: IconButton(
//                             icon: const Icon(Icons.add, size: 16),
//                             onPressed: () {
//                               int currentQty = int.tryParse(qtyController.text) ?? 1;
//                               if (currentQty < stock) {
//                                 qtyController.text = (currentQty + 1).toString();
//                               }
//                             },
//                             padding: EdgeInsets.zero,
//                             constraints: const BoxConstraints(),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   // Add to Cart Button
//                   Expanded(
//                     child: stock > 0
//                         ? ElevatedButton(
//                       onPressed: () {
//                         int qty = int.tryParse(qtyController.text) ?? 1;
//                         if (qty <= 0) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(content: Text("Enter valid quantity")),
//                           );
//                         } else if (qty > stock) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(content: Text("Only $stock available")),
//                           );
//                         } else {
//                           addToCart(pid, qty.toString());
//                         }
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green.shade700,
//                         foregroundColor: Colors.white,
//                         elevation: 0,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                       ),
//                       child: const Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.shopping_cart, size: 16),
//                           SizedBox(width: 4),
//                           Text("Add", style: TextStyle(fontWeight: FontWeight.w600)),
//                         ],
//                       ),
//                     )
//                         : Container(
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade200,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: const Center(
//                         child: Text(
//                           "Out of Stock",
//                           style: TextStyle(
//                             color: Colors.grey,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   // Wishlist Button
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.grey.shade300),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: IconButton(
//                       icon: Icon(
//                         Icons.favorite_border,
//                         color: Colors.pink.shade400,
//                         size: 20,
//                       ),
//                       onPressed: () => addToWishlist(pid),
//                       padding: const EdgeInsets.all(8),
//                       constraints: const BoxConstraints(),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async => true,
//       child: Scaffold(
//         backgroundColor: Colors.grey.shade50,
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: Colors.green.shade700,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.white),
//             onPressed: () => Navigator.pop(context),
//           ),
//           title: Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: const Icon(Icons.shopping_bag, color: Colors.white, size: 20),
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       widget.industryName,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     Text(
//                       widget.categoryName,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.normal,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             // Wishlist Icon with Badge
//             Stack(
//               alignment: Alignment.topRight,
//               children: [
//                 IconButton(
//                   icon: const Icon(Icons.favorite, color: Colors.white),
//                   onPressed: () async {
//                     final newCount = await Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => const WishlistPage()),
//                     );
//                     if (newCount != null) {
//                       setState(() => wishlistCount = newCount);
//                     }
//                   },
//                 ),
//                 if (wishlistCount > 0)
//                   Positioned(
//                     right: 8,
//                     top: 8,
//                     child: Container(
//                       padding: const EdgeInsets.all(4),
//                       decoration: const BoxDecoration(
//                         color: Colors.red,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Text(
//                         wishlistCount.toString(),
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 8,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//             // Cart Icon with Badge
//             Stack(
//               alignment: Alignment.topRight,
//               children: [
//                 IconButton(
//                   icon: const Icon(Icons.shopping_cart, color: Colors.white),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ViewCartPage()),
//                     ).then((_) {
//                       fetchTotalAmount();
//                       fetchCartCount();
//                     });
//                   },
//                 ),
//                 if (cartCount > 0)
//                   Positioned(
//                     right: 8,
//                     top: 8,
//                     child: Container(
//                       padding: const EdgeInsets.all(4),
//                       decoration: const BoxDecoration(
//                         color: Colors.orange,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Text(
//                         cartCount.toString(),
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 8,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//             const SizedBox(width: 4),
//           ],
//         ),
//         body: Column(
//           children: [
//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(15),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.1),
//                       spreadRadius: 1,
//                       blurRadius: 5,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: TextField(
//                   controller: _searchController,
//                   decoration: InputDecoration(
//                     hintText: 'Search products...',
//                     prefixIcon: Icon(Icons.search, color: Colors.green.shade700),
//                     suffixIcon: _isSearching
//                         ? IconButton(
//                       icon: const Icon(Icons.clear, color: Colors.grey),
//                       onPressed: () {
//                         _searchController.clear();
//                         setState(() {
//                           _isSearching = false;
//                           _filteredProducts = products;
//                         });
//                       },
//                     )
//                         : null,
//                     border: InputBorder.none,
//                     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                   ),
//                 ),
//               ),
//             ),
//
//             // Results count
//             if (!loading && _filteredProducts.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//                 child: Row(
//                   children: [
//                     Text(
//                       _isSearching
//                           ? 'Found ${_filteredProducts.length} products'
//                           : '${_filteredProducts.length} products available',
//                       style: TextStyle(
//                         color: Colors.grey.shade600,
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//             // Main content
//             Expanded(
//               child: loading
//                   ? Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CircularProgressIndicator(color: Colors.green.shade700),
//                     const SizedBox(height: 16),
//                     Text(
//                       "Loading products...",
//                       style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
//                     ),
//                   ],
//                 ),
//               )
//                   : _filteredProducts.isEmpty
//                   ? Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       _isSearching ? Icons.search_off : Icons.inventory_2_outlined,
//                       size: 80,
//                       color: Colors.grey.shade400,
//                     ),
//                     const SizedBox(height: 16),
//                     Text(
//                       _isSearching ? "No matching products" : "No products available",
//                       style: TextStyle(
//                         color: Colors.grey.shade600,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     if (_isSearching) ...[
//                       const SizedBox(height: 8),
//                       Text(
//                         "Try different keywords",
//                         style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
//                       ),
//                     ] else ...[
//                       const SizedBox(height: 8),
//                       Text(
//                         "in ${widget.industryName} - ${widget.categoryName}",
//                         style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
//                       ),
//                     ],
//                   ],
//                 ),
//               )
//                   : RefreshIndicator(
//                 onRefresh: fetchProducts,
//                 color: Colors.green.shade700,
//                 backgroundColor: Colors.white,
//                 child: ListView.builder(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: _filteredProducts.length,
//                   itemBuilder: (context, index) {
//                     return _buildProductCard(_filteredProducts[index], index);
//                   },
//                 ),
//               ),
//             ),
//
//             // Cart Total Footer
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.withOpacity(0.1),
//                     blurRadius: 10,
//                     offset: const Offset(0, -5),
//                   ),
//                 ],
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         "Cart Total",
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey,
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         "₹${totalPrice.toStringAsFixed(2)}",
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.green.shade700,
//                         ),
//                       ),
//                     ],
//                   ),
//                   ElevatedButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => ViewCartPage()),
//                       ).then((_) {
//                         fetchTotalAmount();
//                         fetchCartCount();
//                       });
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green.shade700,
//                       foregroundColor: Colors.white,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                     ),
//                     child: const Row(
//                       children: [
//                         Text("View Cart"),
//                         SizedBox(width: 4),
//                         Icon(Icons.arrow_forward, size: 16),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//
//         // Bottom Navigation Bar (same as HomePage)
//         bottomNavigationBar: BottomNavigationBar(
//           type: BottomNavigationBarType.fixed,
//           backgroundColor: Colors.white,
//           selectedItemColor: Colors.green.shade700,
//           unselectedItemColor: Colors.grey.shade600,
//           currentIndex: _currentIndex,
//           onTap: _onBottomNavTap,
//           items: [
//             const BottomNavigationBarItem(
//               icon: Icon(Icons.home),
//               label: 'Home',
//             ),
//             const BottomNavigationBarItem(
//               icon: Icon(Icons.category),
//               label: 'Categories',
//             ),
//             BottomNavigationBarItem(
//               icon: Stack(
//                 clipBehavior: Clip.none,
//                 children: [
//                   const Icon(Icons.favorite),
//                   if (wishlistCount > 0)
//                     Positioned(
//                       right: -6,
//                       top: -6,
//                       child: Container(
//                         padding: const EdgeInsets.all(4),
//                         decoration: const BoxDecoration(
//                           color: Colors.red,
//                           shape: BoxShape.circle,
//                         ),
//                         child: Text(
//                           wishlistCount.toString(),
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 8,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//               label: 'Wishlist',
//             ),
//             BottomNavigationBarItem(
//               icon: Stack(
//                 clipBehavior: Clip.none,
//                 children: [
//                   const Icon(Icons.shopping_cart),
//                   if (cartCount > 0)
//                     Positioned(
//                       right: -6,
//                       top: -6,
//                       child: Container(
//                         padding: const EdgeInsets.all(4),
//                         decoration: const BoxDecoration(
//                           color: Colors.orange,
//                           shape: BoxShape.circle,
//                         ),
//                         child: Text(
//                           cartCount.toString(),
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 8,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//               label: 'Cart',
//             ),
//             const BottomNavigationBarItem(
//               icon: Icon(Icons.list_alt),
//               label: 'Orders',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



























import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trawldoor/wishlist.dart';
import 'package:trawldoor/view_cart.dart';
import 'package:trawldoor/view user order details.dart';
import 'package:trawldoor/view product category 1.dart';

import 'home.dart';

class ViewProductsindustrybased extends StatefulWidget {
  final int industryId;
  final int categoryId;
  final String industryName;
  final String categoryName;

  const ViewProductsindustrybased({
    Key? key,
    required this.industryId,
    required this.categoryId,
    required this.industryName,
    required this.categoryName,
  }) : super(key: key);

  @override
  State<ViewProductsindustrybased> createState() => _ViewProductsPageState();
}

class _ViewProductsPageState extends State<ViewProductsindustrybased> with SingleTickerProviderStateMixin {
  List<dynamic> products = [];
  String? lid;
  String? baseUrl;
  String? imgBaseUrl;
  bool loading = true;
  double totalPrice = 0.0;
  int wishlistCount = 0;
  int cartCount = 0;

  // Animation Controller
  late AnimationController _animationController;

  // Search functionality
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _filteredProducts = [];
  bool _isSearching = false;

  // Bottom Navigation Bar Variables
  int _currentIndex = 1; // 1 = Categories (since we're in products flow)

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _loadPrefsAndFetchProducts();
    _searchController.addListener(_filterProducts);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _filterProducts() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredProducts = products;
        _isSearching = false;
      } else {
        _filteredProducts = products.where((product) {
          return product['name'].toLowerCase().contains(query) ||
              product['description'].toLowerCase().contains(query);
        }).toList();
        _isSearching = true;
      }
    });
  }

  Future<void> _loadPrefsAndFetchProducts() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      baseUrl = sh.getString('url') ?? "http://192.168.1.100:8000";
      imgBaseUrl = sh.getString('imgurl') ?? "http://192.168.1.100:8000";
      lid = sh.getString('lid');
    });
    await Future.wait([
      fetchProducts(),
      fetchTotalAmount(),
      fetchWishlistCount(),
      fetchCartCount(),
    ]);
  }

  Future<void> fetchProducts() async {
    try {
      var url = Uri.parse("$baseUrl/myapp/user_view_products_by_industry/");
      var response = await http.post(
        url,
        body: {
          'iid': widget.industryId.toString(),
          'cid': widget.categoryId.toString(),
        },
      );

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['status'] == 'ok') {
          setState(() {
            products = jsonData['data'];
            _filteredProducts = products;
            loading = false;
          });
        } else {
          setState(() => loading = false);
          _showError('Failed to load products');
        }
      } else {
        setState(() => loading = false);
        _showError('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print("Error fetching products: $e");
      setState(() => loading = false);
      _showError('Network error. Please check connection.');
    }
  }

  Future<void> fetchTotalAmount() async {
    try {
      var url = Uri.parse("$baseUrl/myapp/user_view_total_amount/");
      var response = await http.post(url, body: {'lid': lid ?? ''});

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['status'] == 'ok') {
          setState(() {
            totalPrice = double.tryParse(jsonData['totalprice'].toString()) ?? 0.0;
          });
        }
      }
    } catch (e) {
      print("Error fetching total: $e");
    }
  }

  Future<void> fetchWishlistCount() async {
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

  Future<void> addToCart(String pid, String qty) async {
    try {
      var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
      var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': qty});
      var data = json.decode(response.body);

      if (data['status'] == 'ok') {
        double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
        setState(() => totalPrice = newTotal);

        // Animate the addition
        _animationController.forward().then((_) => _animationController.reverse());

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 8),
                Text("✅ Added to cart!"),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            duration: const Duration(seconds: 2),
          ),
        );
        await fetchProducts();
        await fetchTotalAmount();
        await fetchCartCount();
      } else if (data['status'] == 'no_stock') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.warning, color: Colors.white),
                SizedBox(width: 8),
                Text("⚠️ Not enough stock available!"),
              ],
            ),
            backgroundColor: Colors.orange,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } catch (e) {
      print("Error adding to cart: $e");
      _showError('Failed to add to cart');
    }
  }

  Future<void> addToWishlist(String pid) async {
    try {
      var url = Uri.parse("$baseUrl/myapp/add_to_wishlist/");
      var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
      var data = json.decode(response.body);

      if (data['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.favorite, color: Colors.white),
                SizedBox(width: 8),
                Text("⭐ Added to wishlist!"),
              ],
            ),
            backgroundColor: Colors.pink,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
        await fetchWishlistCount();
      } else if (data['status'] == 'exists') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.info, color: Colors.white),
                SizedBox(width: 8),
                Text("⚠️ Already in wishlist!"),
              ],
            ),
            backgroundColor: Colors.grey,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } catch (e) {
      print("Error adding to wishlist: $e");
      _showError('Failed to add to wishlist');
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
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
        break;
      case 1: // Categories - go back to categories
        Navigator.pop(context);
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
          fetchTotalAmount();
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

  // Navigate to product detail page
  void _navigateToProductDetail(Map<String, dynamic> product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailPage(
          product: product,
          imgBaseUrl: imgBaseUrl!,
          lid: lid!,
          onAddToCart: (pid, qty) => addToCart(pid, qty),
          onAddToWishlist: (pid) => addToWishlist(pid),
        ),
      ),
    );
  }

  // Generate gradient based on product index
  List<Color> _getGradientForIndex(int index) {
    final gradients = [
      [const Color(0xFF43A047), const Color(0xFF66BB6A)], // Green
      [const Color(0xFF7B1FA2), const Color(0xFF9C27B0)], // Purple
      [const Color(0xFFE53935), const Color(0xFFEF5350)], // Red
      [const Color(0xFF1565C0), const Color(0xFF42A5F5)], // Blue
      [const Color(0xFFFF8F00), const Color(0xFFFFB300)], // Orange
      [const Color(0xFF00838F), const Color(0xFF00ACC1)], // Cyan
    ];
    return gradients[index % gradients.length];
  }

  // Enhanced Product Card
  Widget _buildProductCard(Map<String, dynamic> item, int index) {
    final pid = item['id'].toString();
    final TextEditingController qtyController = TextEditingController(text: "1");
    int stock = int.tryParse(item['stock'].toString()) ?? 0;
    final gradient = _getGradientForIndex(index);

    final imageUrl = (imgBaseUrl != null && item['photo'] != null)
        ? "$imgBaseUrl${item['photo']}"
        : null;

    return AnimatedContainer(
      duration: Duration(milliseconds: 300 + (index * 50)),
      curve: Curves.easeOut,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Card(
        elevation: 4,
        shadowColor: gradient[0].withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          onTap: () => _navigateToProductDetail(item),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Image with gradient border
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: imageUrl != null
                              ? Hero(
                            tag: 'product_$pid',
                            child: Image.network(
                              imageUrl,
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                    height: 100,
                                    width: 100,
                                    color: Colors.grey.shade200,
                                    child: Icon(Icons.image_not_supported, color: Colors.grey.shade400),
                                  ),
                            ),
                          )
                              : Container(
                            height: 100,
                            width: 100,
                            color: Colors.grey.shade200,
                            child: Icon(Icons.image, color: Colors.grey.shade400),
                          ),
                        ),
                        if (stock < 5 && stock > 0) // Low stock badge
                          Positioned(
                            top: 5,
                            left: 5,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                "LOW STOCK",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    // Product Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item['name'] ?? 'Unnamed Product',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: stock > 0 ? Colors.green.shade50 : Colors.red.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  stock > 0 ? "In Stock" : "Out",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: stock > 0 ? Colors.green.shade700 : Colors.red.shade700,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          // Text(
                          //   item['description'] ?? 'No description',
                          //   maxLines: 2,
                          //   overflow: TextOverflow.ellipsis,
                          //   style: TextStyle(
                          //     color: Colors.grey.shade600,
                          //     fontSize: 12,
                          //   ),
                          // ),
                          const SizedBox(height: 10),
                          // Industry chip
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              item['INDUSTRY'] ?? widget.industryName,
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.blue.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                "₹${item['price'] ?? '0'}",
                                style: TextStyle(
                                  color: Colors.green.shade700,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              // const SizedBox(width: 8),
                              // if (index % 2 == 0) // Simulate discount
                              //   Text(
                              //     "₹${(double.parse(item['price'].toString()) * 1.2).toStringAsFixed(0)}",
                              //     style: TextStyle(
                              //       color: Colors.grey.shade400,
                              //       fontSize: 12,
                              //       decoration: TextDecoration.lineThrough,
                              //     ),
                              //   ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Quantity and Add to Cart Row
                Row(
                  children: [
                    // Quantity Selector
                    Container(
                      width: 100,
                      height: 40,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: IconButton(
                              icon: const Icon(Icons.remove, size: 16),
                              onPressed: () {
                                int currentQty = int.tryParse(qtyController.text) ?? 1;
                                if (currentQty > 1) {
                                  qtyController.text = (currentQty - 1).toString();
                                }
                              },
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: qtyController,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                            ),
                          ),
                          Expanded(
                            child: IconButton(
                              icon: const Icon(Icons.add, size: 16),
                              onPressed: () {
                                int currentQty = int.tryParse(qtyController.text) ?? 1;
                                if (currentQty < stock) {
                                  qtyController.text = (currentQty + 1).toString();
                                }
                              },
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Add to Cart Button
                    Expanded(
                      child: stock > 0
                          ? ElevatedButton(
                        onPressed: () {
                          int qty = int.tryParse(qtyController.text) ?? 1;
                          if (qty <= 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Enter valid quantity")),
                            );
                          } else if (qty > stock) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Only $stock available")),
                            );
                          } else {
                            addToCart(pid, qty.toString());
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade700,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.shopping_cart, size: 16),
                            SizedBox(width: 4),
                            Text("Add", style: TextStyle(fontWeight: FontWeight.w600)),
                          ],
                        ),
                      )
                          : Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            "Out of Stock",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Wishlist Button
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.favorite_border,
                          color: Colors.pink.shade400,
                          size: 20,
                        ),
                        onPressed: () => addToWishlist(pid),
                        padding: const EdgeInsets.all(8),
                        constraints: const BoxConstraints(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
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
                child: const Icon(Icons.shopping_bag, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.industryName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      widget.categoryName,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            // Wishlist Icon with Badge
            Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.white),
                  onPressed: () async {
                    final newCount = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const WishlistPage()),
                    );
                    if (newCount != null) {
                      setState(() => wishlistCount = newCount);
                    }
                  },
                ),
                if (wishlistCount > 0)
                  Positioned(
                    right: 8,
                    top: 8,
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
            // Cart Icon with Badge
            Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ViewCartPage()),
                    ).then((_) {
                      fetchTotalAmount();
                      fetchCartCount();
                    });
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
                    hintText: 'Search products...',
                    prefixIcon: Icon(Icons.search, color: Colors.green.shade700),
                    suffixIcon: _isSearching
                        ? IconButton(
                      icon: const Icon(Icons.clear, color: Colors.grey),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _isSearching = false;
                          _filteredProducts = products;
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
            if (!loading && _filteredProducts.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    Text(
                      _isSearching
                          ? 'Found ${_filteredProducts.length} products'
                          : '${_filteredProducts.length} products available',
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
              child: loading
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.green.shade700),
                    const SizedBox(height: 16),
                    Text(
                      "Loading products...",
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                    ),
                  ],
                ),
              )
                  : _filteredProducts.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isSearching ? Icons.search_off : Icons.inventory_2_outlined,
                      size: 80,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _isSearching ? "No matching products" : "No products available",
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
                    ] else ...[
                      const SizedBox(height: 8),
                      Text(
                        "in ${widget.industryName} - ${widget.categoryName}",
                        style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
                      ),
                    ],
                  ],
                ),
              )
                  : RefreshIndicator(
                onRefresh: fetchProducts,
                color: Colors.green.shade700,
                backgroundColor: Colors.white,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredProducts.length,
                  itemBuilder: (context, index) {
                    return _buildProductCard(_filteredProducts[index], index);
                  },
                ),
              ),
            ),

            // Cart Total Footer
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Cart Total",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "₹${totalPrice.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade700,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ViewCartPage()),
                      ).then((_) {
                        fetchTotalAmount();
                        fetchCartCount();
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    child: const Row(
                      children: [
                        Text("View Cart"),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward, size: 16),
                      ],
                    ),
                  ),
                ],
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

// 🆕 Product Detail Page with Zoomable Image
class ProductDetailPage extends StatefulWidget {
  final Map<String, dynamic> product;
  final String imgBaseUrl;
  final String lid;
  final Function(String, String) onAddToCart;
  final Function(String) onAddToWishlist;

  const ProductDetailPage({
    Key? key,
    required this.product,
    required this.imgBaseUrl,
    required this.lid,
    required this.onAddToCart,
    required this.onAddToWishlist,
  }) : super(key: key);

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _quantity = 1;
  bool _isZoomed = false;
  final TransformationController _transformationController = TransformationController();

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  void _toggleZoom() {
    setState(() {
      _isZoomed = !_isZoomed;
      if (_isZoomed) {
        _transformationController.value = Matrix4.identity()
          ..scale(2.0);
      } else {
        _transformationController.value = Matrix4.identity();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = (widget.imgBaseUrl != null && widget.product['photo'] != null)
        ? "${widget.imgBaseUrl}${widget.product['photo']}"
        : null;

    int stock = int.tryParse(widget.product['stock'].toString()) ?? 0;
    String pid = widget.product['id'].toString();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.green.shade700,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Product Details",
          style: TextStyle(fontSize: 18),
        ),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.share, color: Colors.white),
        //     onPressed: () {
        //       // Share functionality
        //       ScaffoldMessenger.of(context).showSnackBar(
        //         const SnackBar(content: Text("Share feature coming soon!")),
        //       );
        //     },
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Zoomable Image Section
            GestureDetector(
              onTap: _toggleZoom,
              onDoubleTap: _toggleZoom,
              child: Stack(
                children: [
                  Container(
                    height: _isZoomed ? 400 : 300,
                    width: double.infinity,
                    color: Colors.black,
                    child: InteractiveViewer(
                      transformationController: _transformationController,
                      minScale: 0.5,
                      maxScale: 3.0,
                      child: imageUrl != null
                          ? Hero(
                        tag: 'product_$pid',
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                color: Colors.grey.shade800,
                                child: const Center(
                                  child: Icon(
                                    Icons.broken_image,
                                    size: 100,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                        ),
                      )
                          : Container(
                        color: Colors.grey.shade800,
                        child: const Center(
                          child: Icon(
                            Icons.image_not_supported,
                            size: 100,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Zoom indicator
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _isZoomed ? Icons.zoom_out : Icons.zoom_in,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _isZoomed ? "Double tap to zoom out" : "Double tap to zoom in",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Product Details Section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name and Stock Status
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.product['name'] ?? 'Unnamed Product',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: stock > 0 ? Colors.green.shade50 : Colors.red.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          stock > 0 ? "In Stock" : "Out of Stock",
                          style: TextStyle(
                            color: stock > 0 ? Colors.green.shade700 : Colors.red.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Price
                  Row(
                    children: [
                      Text(
                        "₹${widget.product['price'] ?? '0'}",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade700,
                        ),
                      ),
                      // const SizedBox(width: 12),
                      // if (int.tryParse(widget.product['price'].toString()) != null)
                      //   Text(
                      //     "₹${(int.parse(widget.product['price'].toString()) * 1.2).toStringAsFixed(0)}",
                      //     style: TextStyle(
                      //       fontSize: 18,
                      //       color: Colors.grey.shade400,
                      //       decoration: TextDecoration.lineThrough,
                      //     ),
                      //   ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Stock Details Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade50, Colors.blue.shade100],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "📦 Stock Details",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildStockInfoItem(
                              "Available Stock",
                              "${widget.product['stock']} units",
                              Icons.inventory,
                              Colors.blue,
                            ),
                            _buildStockInfoItem(
                              "Minimum Order",
                              "1 unit",
                              Icons.shopping_cart,
                              Colors.green,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (stock < 10)
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.warning, color: Colors.orange.shade700, size: 20),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    stock <= 0
                                        ? "This product is currently out of stock"
                                        : "Only $stock units left in stock! Order soon.",
                                    style: TextStyle(
                                      color: Colors.orange.shade700,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Description
                  const Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.product['description'] ?? 'No description available',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Industry & Category Info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Industry",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.product['INDUSTRY'] ?? 'N/A',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Category",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.product['INDUSTRY_cat'] ?? 'N/A',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Bottom Action Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: SafeArea(
          child: Row(
            children: [
              // Quantity Selector
              Container(
                width: 120,
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: IconButton(
                        icon: const Icon(Icons.remove, size: 18),
                        onPressed: () {
                          if (_quantity > 1) {
                            setState(() {
                              _quantity--;
                            });
                          }
                        },
                      ),
                    ),
                    Text(
                      '$_quantity',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(
                      child: IconButton(
                        icon: const Icon(Icons.add, size: 18),
                        onPressed: () {
                          if (_quantity < stock) {
                            setState(() {
                              _quantity++;
                            });
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Only $stock units available"),
                                backgroundColor: Colors.orange,
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // Add to Cart Button
              Expanded(
                child: ElevatedButton(
                  onPressed: stock > 0
                      ? () {
                    widget.onAddToCart(pid, _quantity.toString());
                    Navigator.pop(context);
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade300,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_cart),
                      const SizedBox(width: 8),
                      Text(
                        stock > 0 ? "Add to Cart" : "Out of Stock",
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 8),

              // Wishlist Button
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.favorite_border,
                    color: Colors.pink.shade400,
                    size: 24,
                  ),
                  onPressed: () {
                    widget.onAddToWishlist(pid);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStockInfoItem(String label, String value, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade600,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}