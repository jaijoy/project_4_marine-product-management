// //
// // //--------------------------------------------------------------------------------------------------------------------------
// // // basic home designnnnn
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:trawldoor/complaint.dart';
// import 'package:trawldoor/feedback.dart';
// import 'package:trawldoor/view%20product%20category%201.dart';
// import 'package:trawldoor/view%20user%20order%20details.dart';
// import 'package:trawldoor/view_cart.dart';
// import 'package:trawldoor/view_complaint.dart';
// import 'package:trawldoor/view_product.dart';
// import 'package:trawldoor/view_profile.dart';
//
// import 'loginn.dart';
//
//
// class HomePage extends StatefulWidget {
//   const HomePage({Key? key}) : super(key: key);
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   String? name = '';
//   String? email = '';
//   String? photo = '';
//   String? imgurl='';
//   @override
//   void initState() {
//     super.initState();
//     _loadUserInfo();
//   }
//
//   Future<void> _loadUserInfo() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       name = sh.getString('name') ?? 'User';
//       email = sh.getString('email') ?? 'user@example.com';
//       photo = sh.getString('photo');
//       imgurl = sh.getString('imgurl').toString();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     // after login ..not going to back unless logout
//     return WillPopScope(
//       onWillPop: ()async{
//         Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(),));
//         return false;
//       },
//       child: Scaffold(
//           appBar: AppBar(
//             title: const Text("Home"),
//             backgroundColor: Colors.blue[700],
//           ),
//
//           // 🧭 Drawer Section
//           drawer: Drawer(
//             child: ListView(
//               padding: EdgeInsets.zero,
//               children: [
//                 // Drawer Header
//                 UserAccountsDrawerHeader(
//                   decoration: BoxDecoration(color: Colors.blue[700]),
//                   accountName: Text(
//                     "Welcome $name",
//                     style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   accountEmail: Text(email ?? ''),
//
//                   currentAccountPicture: CircleAvatar(
//                     backgroundColor: Colors.white,
//                     backgroundImage: (photo != null && photo!.isNotEmpty)
//                         ? NetworkImage('$imgurl$photo') // full URL to your image
//                         : const AssetImage('assets/default_user.png') as ImageProvider,
//                   ),
//                 ),
//
//
//                 // Drawer Menu Items
//                 ListTile(
//                   leading: const Icon(Icons.home, color: Colors.blue),
//                   title: const Text("Home"),
//                   onTap: () {
//                     Navigator.pop(context); // just close the drawer
//                   },
//                 ),
//
//
//
//
//                 ListTile(
//                   leading: const Icon(Icons.work, color: Colors.blue),
//                   title: const Text("View Categories"),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ProductCategoriesPage()),
//                     );
//                   },
//                 ),
//                 ListTile(
//                   leading: const Icon(Icons.work, color: Colors.blue),
//                   title: const Text("View Products"),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ViewProductsPage()),
//                     );
//                   },
//                 ),
//                 ListTile(
//                   leading: const Icon(Icons.work, color: Colors.blue),
//                   title: const Text("Cart"),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ViewCartPage()),
//                     );
//                   },
//                 ),
//                 // ListTile(
//                 //   leading: const Icon(Icons.assignment, color: Colors.blue),
//                 //   title: const Text("Add to cart"),
//                 //   onTap: () {
//                 //     Navigator.push(
//                 //       context,
//                 //       MaterialPageRoute(builder: (context) => const ViewCartPage()),
//                 //     );
//                 //   },
//                 // ),
//                 //
//                 ListTile(
//                   leading: const Icon(Icons.list_alt, color: Colors.blue),
//                   title: const Text("Order Details"),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => MyOrdersPage()),
//                     );
//                   },
//                 ),
//                 //
//                 // ListTile(
//                 //   leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 //   title: const Text("Return"),
//                 //   onTap: () {
//                 //     Navigator.push(
//                 //       context,
//                 //       MaterialPageRoute(builder: (context) => const ReturnProductPage()),
//                 //     );
//                 //   },
//                 // ),
//                 // ListTile(
//                 //   leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 //   title: const Text(" Review and rating"),
//                 //   onTap: () {
//                 //     // Navigator.push(
//                 //     //   context,
//                 //     //   MaterialPageRoute(builder: (context) => const FreelancerReviewsPage()),
//                 //     // );
//                 //   },
//                 // ),
//                 //
//                 // ListTile(
//                 //   leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 //   title: const Text("view workers"),
//                 //   onTap: () {
//                 //     Navigator.push(
//                 //       context,
//                 //       MaterialPageRoute(builder: (context) => UserWorkView()),
//                 //     );
//                 //   },
//                 // ),
//                 //
//                 // ListTile(
//                 //   leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 //   title: const Text("Request Status"),
//                 //   onTap: () {
//                 //     Navigator.push(
//                 //       context,
//                 //       MaterialPageRoute(builder: (context) => WorkerRequestStatus()),
//                 //     );
//                 //   },
//                 // ),
//                 ListTile(
//                   leading: const Icon(Icons.list_alt, color: Colors.blue),
//                   title: const Text("Complaint"),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ComplaintForm()),
//                     );
//                   },
//                 ),
//                 ListTile(
//                   leading: const Icon(Icons.list_alt, color: Colors.blue),
//                   title: const Text("Complaint Status"),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ComplaintView()),
//                     );
//                   },
//                 ),
//                 ListTile(
//                   leading: const Icon(Icons.list_alt, color: Colors.blue),
//                   title: const Text("App Feedback"),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => FeedbackPage()),
//                     );
//                   },
//                 ),
//
//                 ListTile(
//                   leading: const Icon(Icons.list_alt, color: Colors.blue),
//                   title: const Text("View Profile"),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ViewProfilePage()),
//                     );
//                   },
//                 ),
//
//                 const Divider(),
//                 ListTile(
//                   leading: const Icon(Icons.logout, color: Colors.red),
//                   title: const Text("Logout"),
//                   onTap: () async {
//                     // SharedPreferences sh = await SharedPreferences.getInstance();
//                     // await sh.clear(); // clears user data
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) =>  LoginPage()),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//
//           body: Container(
//             decoration: const BoxDecoration(
//               // Retaining a smooth, professional gradient
//               gradient: LinearGradient(
//                 colors: [Color(0xFF0D47A1),Color(0xFF2196F3)], // Slightly deeper, more vibrant blue/teal
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: Center(
//               child: SingleChildScrollView( // Use SingleChildScrollView for safety
//                 padding: const EdgeInsets.all(30.0),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     // Profile Photo/Icon - Styled for a Freelancer
//                     Container(
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         border: Border.all(color: Colors.white, width: 3), // White border for emphasis
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black38,
//                             blurRadius: 15,
//                             offset: const Offset(0, 8),
//                           ),
//                         ],
//                       ),
//                       child: CircleAvatar(
//                         radius: 60,
//                         backgroundColor: Colors.white,
//                         // Using a laptop/screen icon for a generic professional freelancer look
//                         child: Icon(Icons.laptop_chromebook_outlined, size: 70, color: Colors.blue[700]),
//                         // Note: You would replace the Icon with NetworkImage(fullPhotoUrl) if available
//                       ),
//                     ),
//
//                     const SizedBox(height: 35),
//
//                     // Welcome text - More pronounced
//                     Text(
//                       "Welcome, $name!",
//                       style: const TextStyle(
//                         fontSize: 25, // Larger font
//                         fontWeight: FontWeight.w900, // Extra bold
//                         color: Colors.white,
//                         shadows: [
//                           Shadow(
//                             blurRadius: 5.0,
//                             color: Colors.black38,
//                             offset: Offset(1.0, 1.0),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     // Email
//                     Text(
//                       "$email",
//                       style: const TextStyle(
//                         fontSize: 17,
//                         color: Colors.white70,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//
//                     const SizedBox(height: 50),
//
//                     // 🌟 Freelancer Icon Row (Adds industry flair)
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.code, color: Colors.white70, size: 30),
//                         const SizedBox(width: 25),
//                         Icon(Icons.design_services, color: Colors.white, size: 30),
//                         const SizedBox(width: 25),
//                         Icon(Icons.analytics_outlined, color: Colors.white70, size: 30),
//                       ],
//                     ),
//
//                     const SizedBox(height: 50),
//
//                     // Tag line / motivational text - Cleaned up and highlighted
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 18),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.25), // Stronger background contrast
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: Colors.white, width: 1.5), // Solid white border
//                       ),
//                       child: Column(
//                         children: [
//                           const Text(
//                             "Your workspace is ready. Time to secure that next project! 🚀",
//                             textAlign: TextAlign.center,
//                             style: TextStyle(
//                               fontSize: 17,
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             "Navigate using the menu icon above.",
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.white.withOpacity(0.8),
//                               fontStyle: FontStyle.italic,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // NOTE: The Log Out Button has been successfully removed.
//                   ],
//                 ),
//               ),
//             ),
//           )
//       ),
//     );
//   }
// }



// basic home designnnnn
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:trawldoor/complaint.dart';
// import 'package:trawldoor/feedback.dart';
// import 'package:trawldoor/view%20user%20order%20details.dart';
// import 'package:trawldoor/view_cart.dart';
// import 'package:trawldoor/view_complaint.dart';
// import 'package:trawldoor/view_product.dart';
// import 'package:trawldoor/view_profile.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:trawldoor/wishlist.dart';
//
//
// import 'loginn.dart';
//
//
// class HomePage extends StatefulWidget {
//   const HomePage({Key? key}) : super(key: key);
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   // User Info Variables
//   String? name = '';
//   String? email = '';
//   String? photo = '';
//   String? imgurl='';
//
//   // Product/API Variables (Moved from ViewProductsPage)
//   List<dynamic> products = [];
//   String? lid;
//   String? baseUrl;
//   bool loading = true;
//   double totalPrice = 0.0;
//   int wishlistCount = 0;
//
//
//   @override
//   void initState() {
//     super.initState();
//     _loadPrefsAndFetchData(); // Combined initialization logic
//   }
//
//   Future<void> _loadPrefsAndFetchData() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       name = sh.getString('name') ?? 'User';
//       email = sh.getString('email') ?? 'user@example.com';
//       photo = sh.getString('photo');
//       imgurl = sh.getString('imgurl').toString();
//       baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000"; // Use a sensible default
//       lid = sh.getString('lid');
//     });
//
//     await fetchProducts();
//     await fetchTotalAmount();
//     await fetchWishlistCount();
//   }
//
//   // --- Product/Cart/Wishlist Logic (Copied from ViewProductsPage) ---
//
//   Future<void> fetchProducts() async {
//     // Check if baseUrl and lid are available before making API call
//     if (baseUrl == null || lid == null) return setState(() => loading = false);
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_view_product/");
//       var response = await http.get(url);
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             products = jsonData['data'];
//             loading = false;
//           });
//         } else {
//           setState(() => loading = false);
//         }
//       }
//     } catch (e) {
//       print("Error fetching products: $e");
//       setState(() => loading = false);
//     }
//   }
//
//   Future<void> fetchTotalAmount() async {
//     if (baseUrl == null || lid == null) return;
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
//     if (baseUrl == null || lid == null) return;
//     try {
//       var url = Uri.parse("$baseUrl/myapp/view_wishlist/");
//       var response = await http.post(url, body: {'lid': lid ?? ''});
//       if (response.statusCode == 200) {
//         var data = json.decode(response.body);
//         if (data['status'] == 'ok') {
//           // Assuming 'data' contains the list of wishlist items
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
//   Future<void> addToCart(String pid, String qty) async {
//     if (baseUrl == null || lid == null) return;
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
//       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': qty});
//       var data = json.decode(response.body);
//
//       if (data['status'] == 'ok') {
//         double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
//         setState(() => totalPrice = newTotal);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("✅ Added to cart!"), backgroundColor: Colors.green),
//         );
//         await fetchProducts(); // Refresh stock
//         await fetchTotalAmount(); // Ensure total is up-to-date
//       } else if (data['status'] == 'no_stock') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("⚠️ Not enough stock available!")),
//         );
//       }
//     } catch (e) {
//       print("Error adding to cart: $e");
//     }
//   }
//
//   Future<void> addToWishlist(String pid) async {
//     if (baseUrl == null || lid == null) return;
//     try {
//       var url = Uri.parse("$baseUrl/myapp/add_to_wishlist/");
//       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
//       var data = json.decode(response.body);
//
//       if (data['status'] == 'ok') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("⭐ Added to wishlist!"), backgroundColor: Colors.orange),
//         );
//         await fetchWishlistCount(); // Update the count badge
//       } else if (data['status'] == 'exists') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("⚠️ Already in wishlist!"), backgroundColor: Colors.grey),
//         );
//       }
//     } catch (e) {
//       print("Error adding to wishlist: $e");
//     }
//   }
//
//
//   // --- Build Method and Widgets ---
//
//   Widget _buildProductList() {
//     return Column(
//       children: [
//         // Total Price Footer
//         Container(
//           color: Colors.green.shade100,
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text("Total Cart Amount:",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               Text(
//                 "₹${totalPrice.toStringAsFixed(2)}",
//                 style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.green),
//               ),
//             ],
//           ),
//         ),
//
//         Expanded(
//           child: ListView.builder(
//             padding: const EdgeInsets.all(12),
//             itemCount: products.length,
//             itemBuilder: (context, index) {
//               final item = products[index];
//               // Key needed to reset the controller when the item changes
//               final TextEditingController qtyController = TextEditingController(text: "1");
//               int stock = int.tryParse(item['stock'].toString()) ?? 0;
//
//               // Ensure baseUrl is not null before building image URL
//               final imageUrl = (baseUrl != null && item['photo'] != null)
//                   ? "$baseUrl${item['photo']}"
//                   : null;
//
//               return Card(
//                 elevation: 5,
//                 margin: const EdgeInsets.symmetric(vertical: 8),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Product Image
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: imageUrl != null
//                                 ? Image.network(
//                               imageUrl,
//                               height: 90,
//                               width: 90,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) =>
//                               const Icon(Icons.image_not_supported, size: 80),
//                             )
//                                 : const Icon(Icons.image_not_supported, size: 80),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(item['name'],
//                                     style: const TextStyle(
//                                         fontSize: 18, fontWeight: FontWeight.bold)),
//                                 const SizedBox(height: 4),
//                                 Text(item['description'],
//                                     maxLines: 2,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: const TextStyle(color: Colors.black54)),
//                                 const SizedBox(height: 4),
//                                 Text("Price: ₹${item['price']}",
//                                     style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
//                                 Text("Stock: ${item['stock']}",
//                                     style: TextStyle(
//                                         color: stock > 0 ? Colors.green : Colors.red)),
//                               ],
//                             ),
//                           ),
//                           // Wishlist Button
//                           IconButton(
//                             icon: const Icon(Icons.favorite_border, color: Colors.orange),
//                             onPressed: () => addToWishlist(item['id'].toString()),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       // Quantity and Add to Cart Row
//                       Row(
//                         children: [
//                           Expanded(
//                             child: TextField(
//                               controller: qtyController,
//                               keyboardType: TextInputType.number,
//                               decoration: InputDecoration(
//                                 labelText: "Quantity",
//                                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 10),
//                           stock > 0
//                               ? ElevatedButton.icon(
//                             onPressed: () {
//                               int qty = int.tryParse(qtyController.text) ?? 0;
//                               if (qty <= 0) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(content: Text("⚠️ Enter valid quantity")),
//                                 );
//                               } else if (qty > stock) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(content: Text("Only $stock in stock! Reduce quantity.")),
//                                 );
//                               } else {
//                                 addToCart(item['id'].toString(), qty.toString());
//                               }
//                             },
//                             icon: const Icon(Icons.add_shopping_cart),
//                             label: const Text("Add to Cart"),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.green.shade700,
//                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                             ),
//                           )
//                               : const Text("Out of stock",
//                               style: TextStyle(
//                                   color: Colors.red,
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold)),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     // after login ..not going to back unless logout
//     return WillPopScope(
//       onWillPop: ()async{
//         // This ensures they stay on the product list page
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           // Changed title to reflect the main content
//           title: const Text("🛍️ Product Listing"),
//           backgroundColor: Colors.green[700], // Matched AppBar color with product list ,
//           actions: [
//             // Wishlist Icon and Count #it will work (wishlist remove pop uncomment
//             // Stack(
//             //   alignment: Alignment.topRight,
//             //   children: [
//             //     IconButton(
//             //       icon: const Icon(Icons.favorite, color: Colors.white), // Changed color for visibility on appbar
//             //       onPressed: () async {
//             //         // Navigate to WishlistPage and expect a new count back
//             //         final newCount = await Navigator.push(
//             //           context,
//             //           MaterialPageRoute(builder: (context) => const WishlistPage()),
//             //         );
//             //         if (newCount != null && newCount is int) {
//             //           setState(() => wishlistCount = newCount);
//             //         }
//             //         // Re-fetch products just in case a product was added/removed from wishlist on that page
//             //         await fetchProducts();
//             //       },
//             //     ),
//             //     if (wishlistCount > 0)
//             //       Positioned(
//             //         right: 6,
//             //         top: 6,
//             //         child: Container(
//             //           padding: const EdgeInsets.all(2),
//             //           decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
//             //           child: Text(
//             //             wishlistCount.toString(),
//             //             style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
//             //           ),
//             //         ),
//             //       ),
//             //   ],
//             // ),
//           ],
//         ),
//
//         // 🧭 Drawer Section (Left as is)
//         drawer: Drawer(
//           child: ListView(
//             padding: EdgeInsets.zero,
//             children: [
//               // Drawer Header
//               UserAccountsDrawerHeader(
//                 decoration: BoxDecoration(color: Colors.green[700]),
//                 accountName: Text(
//                   "Welcome $name",
//                   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 accountEmail: Text(email ?? ''),
//                 currentAccountPicture: CircleAvatar(
//                   backgroundColor: Colors.white,
//                   backgroundImage: (photo != null && photo!.isNotEmpty)
//                       ? NetworkImage('$imgurl$photo')
//                       : const AssetImage('assets/default_user.png') as ImageProvider,
//                 ),
//               ),
//
//               // Drawer Menu Items
//               ListTile(
//                 leading: const Icon(Icons.home, color: Colors.green),
//                 title: const Text("Home (Products)"),
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.favorite, color: Colors.red),
//                 title: const Text("View Wishlist"),
//                 onTap: () async {
//                   // Navigate to WishlistPage and update count
//                   final newCount = await Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const WishlistPage()),
//                   );
//                   if (newCount != null && newCount is int) {
//                     setState(() => wishlistCount = newCount);
//                   }
//                   // Re-fetch products when returning to home
//                   await fetchProducts();
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.shopping_cart, color: Colors.blue),
//                 title: const Text("Cart"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ViewCartPage()),
//                   ).then((_) => fetchTotalAmount()); // Update total price on return
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 title: const Text("Order Details"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => MyOrdersPage()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.report_problem, color: Colors.blue),
//                 title: const Text("Register Complaint"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ComplaintForm()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.search, color: Colors.blue),
//                 title: const Text("Complaint Status"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ComplaintView()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.feedback, color: Colors.blue),
//                 title: const Text("App Feedback"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => FeedbackPage()),
//                   );
//                 },
//               ),
//
//               // ListTile(
//               //   leading: const Icon(Icons.person, color: Colors.blue),
//               //   title: const Text("View Profile"),
//               //   onTap: () {
//               //     Navigator.push(
//               //       context,
//               //       MaterialPageRoute(builder: (context) => Profile()),
//               //     );
//               //   },
//               // ),
//
//               const Divider(),
//               ListTile(
//                 leading: const Icon(Icons.logout, color: Colors.red),
//                 title: const Text("Logout"),
//                 onTap: () {
//                   // Note: You might want to clear SharedPreferences here.
//                   // SharedPreferences.getInstance().then((sh) => sh.clear());
//                   Navigator.pushReplacement( // Use pushReplacement to prevent going back to home
//                     context,
//                     MaterialPageRoute(builder: (context) =>  LoginPage()),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//
//         // 📦 Main Body: Product List
//         body: loading
//             ? const Center(child: CircularProgressIndicator())
//             : products.isEmpty
//             ? const Center(child: Text("No products available"))
//             : _buildProductList(),
//       ),
//     );
//   }
// }



//
//
//
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:trawldoor/complaint.dart';
// import 'package:trawldoor/feedback.dart';
// import 'package:trawldoor/view%20product%20category%201.dart';
// import 'package:trawldoor/view%20user%20order%20details.dart';
// import 'package:trawldoor/view_cart.dart';
// import 'package:trawldoor/view_complaint.dart';
// import 'package:trawldoor/view_product.dart';
// import 'package:trawldoor/view_profile.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:trawldoor/wishlist.dart';
// import 'loginn.dart';
//
// class HomePage extends
//
//
// StatefulWidget {
//   const HomePage({Key? key}) : super(key: key);
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   // User Info Variables
//   String? name = '';
//   String? email = '';
//   String? photo = '';
//   String? imgurl = '';
//
//   // Product/API Variables
//   List<dynamic> products = [];
//   String? lid;
//   String? baseUrl;
//   bool loading = true;
//   double totalPrice = 0.0;
//   int wishlistCount = 0;
//
//   // 🆕 Carousel Variables
//   final List<String> carouselImageUrls = [
//     'assets/bg1.jpg',
//     'assets/bg2.jpg',
//     'assets/images.jpg',
//   ];
//   int _currentCarouselIndex = 0;
//   final CarouselController _carouselController = CarouselController();
//
//   // 🆕 Store quantity controllers for each product
//   final Map<String, TextEditingController> _quantityControllers = {};
//
//   @override
//   void initState() {
//     super.initState();
//     _loadPrefsAndFetchData();
//   }
//
//   @override
//   void dispose() {
//     // Dispose all controllers when widget is disposed
//     _quantityControllers.values.forEach((controller) => controller.dispose());
//     super.dispose();
//   }
//
//   Future<void> _loadPrefsAndFetchData() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       name = sh.getString('name') ?? 'User';
//       email = sh.getString('email') ?? 'user@example.com';
//       photo = sh.getString('photo');
//       imgurl = sh.getString('imgurl').toString();
//       baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000";
//       lid = sh.getString('lid');
//     });
//
//     await fetchProducts();
//     await fetchTotalAmount();
//     await fetchWishlistCount();
//   }
//
//   // --- API Logic ---
//
//   Future<void> fetchProducts() async {
//     if (baseUrl == null || lid == null) return setState(() => loading = false);
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_view_product/");
//       var response = await http.get(url);
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             products = jsonData['data'];
//             loading = false;
//           });
//           // Initialize controllers for each product
//           _initializeControllers();
//         } else {
//           setState(() => loading = false);
//         }
//       }
//     } catch (e) {
//       print("Error fetching products: $e");
//       setState(() => loading = false);
//     }
//   }
//
//   void _initializeControllers() {
//     // Clear existing controllers
//     _quantityControllers.values.forEach((controller) => controller.dispose());
//     _quantityControllers.clear();
//
//     // Create new controllers for each product
//     for (var product in products) {
//       String pid = product['id'].toString();
//       if (!_quantityControllers.containsKey(pid)) {
//         _quantityControllers[pid] = TextEditingController(text: "1");
//       }
//     }
//   }
//
//   Future<void> fetchTotalAmount() async {
//     if (baseUrl == null || lid == null) return;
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
//     if (baseUrl == null || lid == null) return;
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
//   Future<void> addToCart(String pid, String qty) async {
//     if (baseUrl == null || lid == null) return;
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
//       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': qty});
//       var data = json.decode(response.body);
//
//       if (data['status'] == 'ok') {
//         double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
//         setState(() => totalPrice = newTotal);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("✅ Added to cart!"), backgroundColor: Colors.green),
//         );
//         await fetchProducts();
//         await fetchTotalAmount();
//       } else if (data['status'] == 'no_stock') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("⚠️ Not enough stock available!")),
//         );
//       }
//     } catch (e) {
//       print("Error adding to cart: $e");
//     }
//   }
//
//   Future<void> addToWishlist(String pid) async {
//     if (baseUrl == null || lid == null) return;
//     try {
//       var url = Uri.parse("$baseUrl/myapp/add_to_wishlist/");
//       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
//       var data = json.decode(response.body);
//
//       if (data['status'] == 'ok') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("⭐ Added to wishlist!"), backgroundColor: Colors.orange),
//         );
//         await fetchWishlistCount();
//       } else if (data['status'] == 'exists') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("⚠️ Already in wishlist!"), backgroundColor: Colors.grey),
//         );
//       }
//     } catch (e) {
//       print("Error adding to wishlist: $e");
//     }
//   }
//
//   // 🆕 Widget for the Carousel Slider
//   Widget _buildCarousel() {
//     return Column(
//       children: [
//         CarouselSlider(
//           carouselController: _carouselController,
//           options: CarouselOptions(
//             height: 180.0,
//             autoPlay: true,
//             enlargeCenterPage: true,
//             aspectRatio: 2.0,
//             autoPlayInterval: const Duration(seconds: 3),
//             onPageChanged: (index, reason) {
//               setState(() {
//                 _currentCarouselIndex = index;
//               });
//             },
//           ),
//           items: carouselImageUrls.map((i) {
//             return Builder(
//               builder: (BuildContext context) {
//                 return Container(
//                   width: MediaQuery.of(context).size.width,
//                   margin: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 8.0),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(10.0),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.5),
//                         spreadRadius: 1,
//                         blurRadius: 3,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(10.0),
//                     child: Image.asset(
//                       i,
//                       fit: BoxFit.cover,
//                       errorBuilder: (context, error, stackTrace) =>
//                       const Center(child: Icon(Icons.broken_image, size: 50, color: Colors.red)),
//                     ),
//                   ),
//                 );
//               },
//             );
//           }).toList(),
//         ),
//         // Indicator Dots
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: carouselImageUrls.asMap().entries.map((entry) {
//             return GestureDetector(
//               onTap: () => _carouselController.animateToPage(entry.key),
//               child: Container(
//                 width: 8.0,
//                 height: 8.0,
//                 margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 4.0),
//                 decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: (Colors.green)
//                         .withOpacity(_currentCarouselIndex == entry.key ? 0.9 : 0.4)),
//               ),
//             );
//           }).toList(),
//         ),
//         // Section Header
//         const Padding(
//           padding: EdgeInsets.only(top: 10.0, bottom: 5.0, left: 16.0),
//           child: Align(
//             alignment: Alignment.centerLeft,
//             child: Text("All Products", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//           ),
//         ),
//       ],
//     );
//   }
//
//   // 🔄 Combined Body: Carousel + Cart Total + Product List
//   Widget _buildCombinedBody() {
//     return Column(
//       children: [
//         // 1. Carousel Slider and Header
//         _buildCarousel(),
//
//         // 2. Total Price Footer
//         Container(
//           color: Colors.green.shade100,
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text("Total Cart Amount:",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               Text(
//                 "₹${totalPrice.toStringAsFixed(2)}",
//                 style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.green),
//               ),
//             ],
//           ),
//         ),
//
//         // 3. Product Listing
//         Expanded(
//           child: ListView.builder(
//             primary: false,
//             shrinkWrap: true,
//             padding: const EdgeInsets.all(12),
//             itemCount: products.length,
//             itemBuilder: (context, index) {
//               final item = products[index];
//               final pid = item['id'].toString();
//
//               // Get or create controller for this product
//               final qtyController = _quantityControllers[pid] ??
//                   TextEditingController(text: "1");
//
//               // If it didn't exist, add it to the map
//               if (!_quantityControllers.containsKey(pid)) {
//                 _quantityControllers[pid] = qtyController;
//               }
//
//               int stock = int.tryParse(item['stock'].toString()) ?? 0;
//
//               final imageUrl = (baseUrl != null && item['photo'] != null)
//                   ? "$baseUrl${item['photo']}"
//                   : null;
//
//               return Card(
//                 key: ValueKey(pid), // Use product ID as key for better widget recycling
//                 elevation: 5,
//                 margin: const EdgeInsets.symmetric(vertical: 8),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: imageUrl != null
//                                 ? Image.network(
//                               imageUrl,
//                               height: 90,
//                               width: 90,
//                               fit: BoxFit.cover,
//                               loadingBuilder: (context, child, loadingProgress) {
//                                 if (loadingProgress == null) return child;
//                                 return SizedBox(
//                                   height: 90,
//                                   width: 90,
//                                   child: Center(
//                                     child: CircularProgressIndicator(
//                                       value: loadingProgress.expectedTotalBytes != null
//                                           ? loadingProgress.cumulativeBytesLoaded /
//                                           loadingProgress.expectedTotalBytes!
//                                           : null,
//                                     ),
//                                   ),
//                                 );
//                               },
//                               errorBuilder: (context, error, stackTrace) =>
//                               const Icon(Icons.image_not_supported, size: 80),
//                             )
//                                 : const Icon(Icons.image_not_supported, size: 80),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(item['name'],
//                                     style: const TextStyle(
//                                         fontSize: 18, fontWeight: FontWeight.bold)),
//                                 const SizedBox(height: 4),
//                                 Text(item['description'],
//                                     maxLines: 2,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: const TextStyle(color: Colors.black54)),
//                                 const SizedBox(height: 4),
//                                 Text("Price: ₹${item['price']}",
//                                     style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
//                                 Text("Stock: ${item['stock']}",
//                                     style: TextStyle(
//                                         color: stock > 0 ? Colors.green : Colors.red)),
//                               ],
//                             ),
//                           ),
//                           IconButton(
//                             icon: const Icon(Icons.favorite_border, color: Colors.orange),
//                             onPressed: () => addToWishlist(pid),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: TextField(
//                               controller: qtyController,
//                               keyboardType: TextInputType.number,
//                               decoration: InputDecoration(
//                                 labelText: "Quantity",
//                                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//                               ),
//                               onChanged: (value) {
//                                 // Optional: Validate input as user types
//                                 if (value.isNotEmpty) {
//                                   final parsed = int.tryParse(value);
//                                   if (parsed == null || parsed < 1) {
//                                     // Invalid input, could show error
//                                   }
//                                 }
//                               },
//                             ),
//                           ),
//                           const SizedBox(width: 10),
//                           stock > 0
//                               ? ElevatedButton.icon(
//                             onPressed: () {
//                               int qty = int.tryParse(qtyController.text.trim()) ?? 0;
//                               if (qty <= 0) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(content: Text("⚠️ Enter valid quantity")),
//                                 );
//                               } else if (qty > stock) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(content: Text("Only $stock in stock! Reduce quantity.")),
//                                 );
//                               } else {
//                                 addToCart(pid, qty.toString());
//                                 // Reset to default after adding to cart (optional)
//                                 qtyController.text = "1";
//                               }
//                             },
//                             icon: const Icon(Icons.add_shopping_cart),
//                             label: const Text("Add to Cart"),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.green.shade700,
//                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                             ),
//                           )
//                               : const Text("Out of stock",
//                               style: TextStyle(
//                                   color: Colors.red,
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold)),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text("🛍️ Product Listing"),
//           backgroundColor: Colors.green[700],
//         ),
//         drawer: Drawer(
//           child: ListView(
//             padding: EdgeInsets.zero,
//             children: [
//               UserAccountsDrawerHeader(
//                 decoration: BoxDecoration(color: Colors.green[700]),
//                 accountName: Text(
//                   "Welcome $name",
//                   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 accountEmail: Text(email ?? ''),
//                 currentAccountPicture: CircleAvatar(
//                   backgroundColor: Colors.white,
//                   backgroundImage: (photo != null && photo!.isNotEmpty)
//                       ? NetworkImage('$imgurl$photo')
//                       : const AssetImage('assets/default_user.png') as ImageProvider,
//                 ),
//               ),
//               ListTile(
//                 leading: const Icon(Icons.home, color: Colors.green),
//                 title: const Text("Home (Products)"),
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//               ),
//
//
//               ListTile(
//                 leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 title: const Text("View Products"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ViewProductsPage()),
//                   );
//                 },
//               ),
//
//
//               ListTile(
//                 leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 title: const Text("View Category"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ProductCategoriesPage()),
//                   );
//                 },
//               ),
//
//
//               ListTile(
//                 leading: const Icon(Icons.favorite, color: Colors.red),
//                 title: const Text("View Wishlist"),
//                 onTap: () async {
//                   final newCount = await Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const WishlistPage()),
//                   );
//                   if (newCount != null && newCount is int) {
//                     setState(() => wishlistCount = newCount);
//                   }
//                   await fetchProducts();
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.shopping_cart, color: Colors.blue),
//                 title: const Text("Cart"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ViewCartPage()),
//                   ).then((_) => fetchTotalAmount());
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 title: const Text("Order Details"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => MyOrdersPage()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.report_problem, color: Colors.blue),
//                 title: const Text("Register Complaint"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ComplaintForm()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.search, color: Colors.blue),
//                 title: const Text("Complaint Status"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ComplaintView()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.feedback, color: Colors.blue),
//                 title: const Text("App Feedback"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => FeedbackPage()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.person, color: Colors.blue),
//                 title: const Text("View Profile"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ViewProfilePage()),
//                   );
//                 },
//               ),
//               const Divider(),
//               ListTile(
//                 leading: const Icon(Icons.logout, color: Colors.red),
//                 title: const Text("Logout"),
//                 onTap: () {
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(builder: (context) => LoginPage()),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//         body: loading
//             ? const Center(child: CircularProgressIndicator())
//             : products.isEmpty
//             ? const Center(child: Text("No products available"))
//             : _buildCombinedBody(),
//       ),
//     );
//   }
// }
//
//
// //-------------------------------------corrected
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:trawldoor/complaint.dart';
// import 'package:trawldoor/feedback.dart';
// import 'package:trawldoor/view%20product%20category%201.dart';
// import 'package:trawldoor/view%20user%20order%20details.dart';
// import 'package:trawldoor/view_cart.dart';
// import 'package:trawldoor/view_complaint.dart';
// import 'package:trawldoor/view_product.dart';
// import 'package:trawldoor/view_profile.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:trawldoor/wishlist.dart';
// import 'package:trawldoor/home%202%20industry.dart'; // For IndustriesPage
// import 'loginn.dart';
//
// class HomePage extends StatefulWidget {
//   const HomePage({Key? key}) : super(key: key);
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   // User Info Variables
//   String? name = '';
//   String? email = '';
//   String? photo = '';
//   String? imgurl = '';
//
//   // Product/API Variables
//   List<dynamic> products = [];
//   List<dynamic> categories = []; // 🆕 Categories list
//   String? lid;
//   String? baseUrl;
//   bool loading = true;
//   bool categoriesLoading = true; // 🆕 Separate loading for categories
//   double totalPrice = 0.0;
//   int wishlistCount = 0;
//
//   // Carousel Variables
//   final List<String> carouselImageUrls = [
//     'assets/bg1.jpg',
//     'assets/bg2.jpg',
//     'assets/images.jpg',
//   ];
//   int _currentCarouselIndex = 0;
//   final CarouselController _carouselController = CarouselController();
//
//   // Store quantity controllers for each product
//   final Map<String, TextEditingController> _quantityControllers = {};
//
//   @override
//   void initState() {
//     super.initState();
//     _loadPrefsAndFetchData();
//   }
//
//   @override
//   void dispose() {
//     _quantityControllers.values.forEach((controller) => controller.dispose());
//     super.dispose();
//   }
//
//   Future<void> _loadPrefsAndFetchData() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       name = sh.getString('name') ?? 'User';
//       email = sh.getString('email') ?? 'user@example.com';
//       photo = sh.getString('photo');
//       imgurl = sh.getString('imgurl').toString();
//       baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000";
//       lid = sh.getString('lid');
//     });
//
//     // Fetch all data in parallel
//     await Future.wait([
//       fetchCategories(),
//       fetchProducts(),
//       fetchTotalAmount(),
//       fetchWishlistCount(),
//     ]);
//   }
//
//   // 🆕 Fetch categories
//   Future<void> fetchCategories() async {
//     if (baseUrl == null) return;
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_view_product_categories/");
//       var response = await http.get(url);
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             categories = jsonData['data'];
//             categoriesLoading = false;
//           });
//         } else {
//           setState(() => categoriesLoading = false);
//         }
//       }
//     } catch (e) {
//       print("Error fetching categories: $e");
//       setState(() => categoriesLoading = false);
//     }
//   }
//
//   Future<void> fetchProducts() async {
//     if (baseUrl == null || lid == null) return setState(() => loading = false);
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_view_product/");
//       var response = await http.get(url);
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             products = jsonData['data'];
//             loading = false;
//           });
//           _initializeControllers();
//         } else {
//           setState(() => loading = false);
//         }
//       }
//     } catch (e) {
//       print("Error fetching products: $e");
//       setState(() => loading = false);
//     }
//   }
//
//   void _initializeControllers() {
//     _quantityControllers.values.forEach((controller) => controller.dispose());
//     _quantityControllers.clear();
//
//     for (var product in products) {
//       String pid = product['id'].toString();
//       if (!_quantityControllers.containsKey(pid)) {
//         _quantityControllers[pid] = TextEditingController(text: "1");
//       }
//     }
//   }
//
//   Future<void> fetchTotalAmount() async {
//     if (baseUrl == null || lid == null) return;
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
//     if (baseUrl == null || lid == null) return;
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
//   Future<void> addToCart(String pid, String qty) async {
//     if (baseUrl == null || lid == null) return;
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
//       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': qty});
//       var data = json.decode(response.body);
//
//       if (data['status'] == 'ok') {
//         double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
//         setState(() => totalPrice = newTotal);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("✅ Added to cart!"), backgroundColor: Colors.green),
//         );
//         await fetchProducts();
//         await fetchTotalAmount();
//       } else if (data['status'] == 'no_stock') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("⚠️ Not enough stock available!")),
//         );
//       }
//     } catch (e) {
//       print("Error adding to cart: $e");
//     }
//   }
//
//   Future<void> addToWishlist(String pid) async {
//     if (baseUrl == null || lid == null) return;
//     try {
//       var url = Uri.parse("$baseUrl/myapp/add_to_wishlist/");
//       var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
//       var data = json.decode(response.body);
//
//       if (data['status'] == 'ok') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("⭐ Added to wishlist!"), backgroundColor: Colors.orange),
//         );
//         await fetchWishlistCount();
//       } else if (data['status'] == 'exists') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("⚠️ Already in wishlist!"), backgroundColor: Colors.grey),
//         );
//       }
//     } catch (e) {
//       print("Error adding to wishlist: $e");
//     }
//   }
//
//   // 🆕 Widget for Categories Grid (Flipkart style)
//   Widget _buildCategoriesGrid() {
//     if (categoriesLoading) {
//       return const Padding(
//         padding: EdgeInsets.symmetric(vertical: 20),
//         child: Center(
//           child: SizedBox(
//             height: 20,
//             width: 20,
//             child: CircularProgressIndicator(strokeWidth: 2),
//           ),
//         ),
//       );
//     }
//
//     if (categories.isEmpty) {
//       return const SizedBox.shrink(); // Don't show anything if no categories
//     }
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//           child: Text(
//             "Shop by Category",
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//         ),
//         Container(
//           height: 120,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             itemCount: categories.length,
//             itemBuilder: (context, index) {
//               var category = categories[index];
//               return GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => IndustriesPage(
//                         categoryId: category['id'],
//                         categoryName: category['category_name'],
//                       ),
//                     ),
//                   );
//                 },
//                 child: Container(
//                   width: 90,
//                   margin: const EdgeInsets.symmetric(horizontal: 4),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Container(
//                         width: 60,
//                         height: 60,
//                         decoration: BoxDecoration(
//                           color: Colors.green.shade50,
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: Colors.green.shade200, width: 1),
//                         ),
//                         child: Center(
//                           child: Text(
//                             category['category_name'][0].toUpperCase(),
//                             style: TextStyle(
//                               fontSize: 24,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.green.shade700,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         category['category_name'],
//                         textAlign: TextAlign.center,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//         const Divider(height: 16, thickness: 4, color: Color(0xFFF5F5F5)),
//       ],
//     );
//   }
//
//   // 🆕 Widget for the Carousel Slider
//   Widget _buildCarousel() {
//     return Column(
//       children: [
//         CarouselSlider(
//           carouselController: _carouselController,
//           options: CarouselOptions(
//             height: 160.0,
//             autoPlay: true,
//             enlargeCenterPage: true,
//             aspectRatio: 2.0,
//             autoPlayInterval: const Duration(seconds: 3),
//             viewportFraction: 0.9,
//             onPageChanged: (index, reason) {
//               setState(() {
//                 _currentCarouselIndex = index;
//               });
//             },
//           ),
//           items: carouselImageUrls.map((i) {
//             return Builder(
//               builder: (BuildContext context) {
//                 return Container(
//                   width: MediaQuery.of(context).size.width,
//                   margin: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 8.0),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(10.0),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.3),
//                         spreadRadius: 1,
//                         blurRadius: 3,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(10.0),
//                     child: Image.asset(
//                       i,
//                       fit: BoxFit.cover,
//                       errorBuilder: (context, error, stackTrace) =>
//                       const Center(child: Icon(Icons.broken_image, size: 50, color: Colors.red)),
//                     ),
//                   ),
//                 );
//               },
//             );
//           }).toList(),
//         ),
//         // Indicator Dots
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: carouselImageUrls.asMap().entries.map((entry) {
//             return GestureDetector(
//               onTap: () => _carouselController.animateToPage(entry.key),
//               child: Container(
//                 width: 8.0,
//                 height: 8.0,
//                 margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 4.0),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: (Colors.green)
//                       .withOpacity(_currentCarouselIndex == entry.key ? 0.9 : 0.4),
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }
//
//   // 🔄 Combined Body: Carousel + Categories + Cart Total + Product List
//   Widget _buildCombinedBody() {
//     return CustomScrollView(
//       slivers: [
//         // Carousel Section
//         SliverToBoxAdapter(
//           child: _buildCarousel(),
//         ),
//
//         // Categories Section (Flipkart style)
//         SliverToBoxAdapter(
//           child: _buildCategoriesGrid(),
//         ),
//
//         // Total Price Footer
//         SliverToBoxAdapter(
//           child: Container(
//             color: Colors.green.shade100,
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text("Total Cart Amount:",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                 Text(
//                   "₹${totalPrice.toStringAsFixed(2)}",
//                   style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green),
//                 ),
//               ],
//             ),
//           ),
//         ),
//
//         // Product Listing Header
//         const SliverToBoxAdapter(
//           child: Padding(
//             padding: EdgeInsets.all(16.0),
//             child: Text(
//               "Recommended for You",
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//           ),
//         ),
//
//         // Product Listing
//         SliverList(
//           delegate: SliverChildBuilderDelegate(
//                 (context, index) {
//               final item = products[index];
//               final pid = item['id'].toString();
//
//               final qtyController = _quantityControllers[pid] ??
//                   TextEditingController(text: "1");
//
//               if (!_quantityControllers.containsKey(pid)) {
//                 _quantityControllers[pid] = qtyController;
//               }
//
//               int stock = int.tryParse(item['stock'].toString()) ?? 0;
//
//               final imageUrl = (baseUrl != null && item['photo'] != null)
//                   ? "$baseUrl${item['photo']}"
//                   : null;
//
//               return Card(
//                 key: ValueKey(pid),
//                 elevation: 3,
//                 margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(8),
//                             child: imageUrl != null
//                                 ? Image.network(
//                               imageUrl,
//                               height: 80,
//                               width: 80,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) =>
//                                   Container(
//                                     height: 80,
//                                     width: 80,
//                                     color: Colors.grey.shade200,
//                                     child: const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
//                                   ),
//                             )
//                                 : Container(
//                               height: 80,
//                               width: 80,
//                               color: Colors.grey.shade200,
//                               child: const Icon(Icons.image, size: 40, color: Colors.grey),
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   item['name'] ?? 'Unnamed Product',
//                                   style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold),
//                                   maxLines: 2,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   item['description'] ?? 'No description',
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: const TextStyle(color: Colors.black54, fontSize: 13),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   children: [
//                                     Text(
//                                       "₹${item['price']}",
//                                       style: const TextStyle(
//                                           color: Colors.green,
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 16),
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                                       decoration: BoxDecoration(
//                                         color: stock > 0 ? Colors.green.shade50 : Colors.red.shade50,
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                       child: Text(
//                                         stock > 0 ? "In Stock" : "Out of Stock",
//                                         style: TextStyle(
//                                           fontSize: 10,
//                                           color: stock > 0 ? Colors.green.shade700 : Colors.red.shade700,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                           IconButton(
//                             icon: const Icon(Icons.favorite_border, color: Colors.orange),
//                             onPressed: () => addToWishlist(pid),
//                             constraints: const BoxConstraints(),
//                             padding: const EdgeInsets.all(8),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         children: [
//                           Expanded(
//                             flex: 2,
//                             child: TextField(
//                               controller: qtyController,
//                               keyboardType: TextInputType.number,
//                               decoration: InputDecoration(
//                                 labelText: "Qty",
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 10),
//                           Expanded(
//                             flex: 3,
//                             child: stock > 0
//                                 ? ElevatedButton.icon(
//                               onPressed: () {
//                                 int qty = int.tryParse(qtyController.text.trim()) ?? 0;
//                                 if (qty <= 0) {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(content: Text("⚠️ Enter valid quantity")),
//                                   );
//                                 } else if (qty > stock) {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     SnackBar(content: Text("Only $stock in stock! Reduce quantity.")),
//                                   );
//                                 } else {
//                                   addToCart(pid, qty.toString());
//                                   qtyController.text = "1";
//                                 }
//                               },
//                               icon: const Icon(Icons.add_shopping_cart, size: 18),
//                               label: const Text("Add", style: TextStyle(fontSize: 13)),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.green.shade700,
//                                 foregroundColor: Colors.white,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
//                               ),
//                             )
//                                 : Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey.shade200,
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: const Center(
//                                 child: Text(
//                                   "Out of stock",
//                                   style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//             childCount: products.length,
//           ),
//         ),
//
//         // Bottom padding
//         const SliverToBoxAdapter(
//           child: SizedBox(height: 20),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text("🛍️ Product Listing"),
//           backgroundColor: Colors.green[700],
//           actions: [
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
//                     right: 6,
//                     top: 6,
//                     child: Container(
//                       padding: const EdgeInsets.all(2),
//                       decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
//                       child: Text(
//                         wishlistCount.toString(),
//                         style: const TextStyle(fontSize: 10, color: Colors.red, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ],
//         ),
//         drawer: Drawer(
//           child: ListView(
//             padding: EdgeInsets.zero,
//             children: [
//               UserAccountsDrawerHeader(
//                 decoration: BoxDecoration(color: Colors.green[700]),
//                 accountName: Text(
//                   "Welcome $name",
//                   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 accountEmail: Text(email ?? ''),
//                 currentAccountPicture: CircleAvatar(
//                   backgroundColor: Colors.white,
//                   backgroundImage: (photo != null && photo!.isNotEmpty)
//                       ? NetworkImage('$imgurl$photo')
//                       : const AssetImage('assets/default_user.png') as ImageProvider,
//                 ),
//               ),
//               ListTile(
//                 leading: const Icon(Icons.home, color: Colors.green),
//                 title: const Text("Home (Products)"),
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 title: const Text("View Products"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ViewProductsPage()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.category, color: Colors.blue),
//                 title: const Text("View Categories"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ProductCategoriesPage()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.favorite, color: Colors.red),
//                 title: const Text("View Wishlist"),
//                 onTap: () async {
//                   final newCount = await Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const WishlistPage()),
//                   );
//                   if (newCount != null && newCount is int) {
//                     setState(() => wishlistCount = newCount);
//                   }
//                   await fetchProducts();
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.shopping_cart, color: Colors.blue),
//                 title: const Text("Cart"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ViewCartPage()),
//                   ).then((_) => fetchTotalAmount());
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.list_alt, color: Colors.blue),
//                 title: const Text("Order Details"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => MyOrdersPage()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.report_problem, color: Colors.blue),
//                 title: const Text("Register Complaint"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ComplaintForm()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.search, color: Colors.blue),
//                 title: const Text("Complaint Status"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ComplaintView()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.feedback, color: Colors.blue),
//                 title: const Text("App Feedback"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => FeedbackPage()),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.person, color: Colors.blue),
//                 title: const Text("View Profile"),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ViewProfilePage()),
//                   );
//                 },
//               ),
//               const Divider(),
//               ListTile(
//                 leading: const Icon(Icons.logout, color: Colors.red),
//                 title: const Text("Logout"),
//                 onTap: () {
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(builder: (context) => LoginPage()),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//         body: (loading || categoriesLoading)
//             ? const Center(child: CircularProgressIndicator())
//             : products.isEmpty && categories.isEmpty
//             ? const Center(child: Text("No data available"))
//             : _buildCombinedBody(),
//       ),
//     );
//   }

//---------------------------------------------



//
//
//
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:trawldoor/complaint.dart';
// import 'package:trawldoor/feedback.dart';
// import 'package:trawldoor/view%20product%20category%201.dart';
// import 'package:trawldoor/view%20user%20order%20details.dart';
// import 'package:trawldoor/view_cart.dart';
// import 'package:trawldoor/view_complaint.dart';
// import 'package:trawldoor/view_product.dart';
// import 'package:trawldoor/view_profile.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:trawldoor/wishlist.dart';
// import 'package:trawldoor/home%202%20industry.dart';
// import 'loginn.dart';
//
// class HomePage extends StatefulWidget {
//   const HomePage({Key? key}) : super(key: key);
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
//   // User Info Variables
//   String? name = '';
//   String? email = '';
//   String? photo = '';
//   String? imgurl = '';
//
//   // Product/API Variables
//   List<dynamic> products = [];
//   List<dynamic> categories = [];
//   String? lid;
//   String? baseUrl;
//   bool loading = true;
//   bool categoriesLoading = true;
//   double totalPrice = 0.0;
//   int wishlistCount = 0;
//   int cartCount = 0;
//
//   // Carousel Variables
//   final List<String> carouselImageUrls = [
//     'assets/bg1.jpg',
//     'assets/bg2.jpg',
//     'assets/images.jpg',
//   ];
//   int _currentCarouselIndex = 0;
//   final CarouselController _carouselController = CarouselController();
//
//   // Animation Controller
//   late AnimationController _animationController;
//
//   // Store quantity controllers for each product
//   final Map<String, TextEditingController> _quantityControllers = {};
//
//   // Search functionality
//   final TextEditingController _searchController = TextEditingController();
//   List<dynamic> _filteredProducts = [];
//   bool _isSearching = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );
//     _loadPrefsAndFetchData();
//     _searchController.addListener(_filterProducts);
//   }
//
//   @override
//   void dispose() {
//     _quantityControllers.values.forEach((controller) => controller.dispose());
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
//   Future<void> _loadPrefsAndFetchData() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       name = sh.getString('name') ?? 'User';
//       email = sh.getString('email') ?? 'user@example.com';
//       photo = sh.getString('photo');
//       imgurl = sh.getString('imgurl').toString();
//       baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000";
//       lid = sh.getString('lid');
//     });
//
//     await Future.wait([
//       fetchCategories(),
//       fetchProducts(),
//       fetchTotalAmount(),
//       fetchWishlistCount(),
//       fetchCartCount(),
//     ]);
//   }
//
//   Future<void> fetchCategories() async {
//     if (baseUrl == null) return;
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_view_product_categories/");
//       var response = await http.get(url);
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             categories = jsonData['data'];
//             categoriesLoading = false;
//           });
//         } else {
//           setState(() => categoriesLoading = false);
//         }
//       }
//     } catch (e) {
//       print("Error fetching categories: $e");
//       setState(() => categoriesLoading = false);
//     }
//   }
//
//   Future<void> fetchProducts() async {
//     if (baseUrl == null || lid == null) return setState(() => loading = false);
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_view_product/");
//       var response = await http.get(url);
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             products = jsonData['data'];
//             _filteredProducts = products;
//             loading = false;
//           });
//           _initializeControllers();
//         } else {
//           setState(() => loading = false);
//         }
//       }
//     } catch (e) {
//       print("Error fetching products: $e");
//       setState(() => loading = false);
//     }
//   }
//
//   void _initializeControllers() {
//     _quantityControllers.values.forEach((controller) => controller.dispose());
//     _quantityControllers.clear();
//
//     for (var product in products) {
//       String pid = product['id'].toString();
//       if (!_quantityControllers.containsKey(pid)) {
//         _quantityControllers[pid] = TextEditingController(text: "1");
//       }
//     }
//   }
//
//   Future<void> fetchTotalAmount() async {
//     if (baseUrl == null || lid == null) return;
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
//     if (baseUrl == null || lid == null) return;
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
//     if (baseUrl == null || lid == null) return;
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
//     if (baseUrl == null || lid == null) return;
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
//     }
//   }
//
//   Future<void> addToWishlist(String pid) async {
//     if (baseUrl == null || lid == null) return;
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
//     }
//   }
//
//   // Enhanced Categories Grid with gradient and better design
//   Widget _buildCategoriesGrid() {
//     if (categoriesLoading) {
//       return const Padding(
//         padding: EdgeInsets.symmetric(vertical: 20),
//         child: Center(
//           child: CircularProgressIndicator(strokeWidth: 2),
//         ),
//       );
//     }
//
//     if (categories.isEmpty) {
//       return const SizedBox.shrink();
//     }
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "Shop by Category",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//               TextButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const ProductCategoriesPage()),
//                   );
//                 },
//                 child: Text(
//                   "View All",
//                   style: TextStyle(
//                     color: Colors.green.shade700,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         SizedBox(
//           height: 110,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             itemCount: categories.length,
//             itemBuilder: (context, index) {
//               var category = categories[index];
//               // Generate gradient colors based on index
//               final gradients = [
//                 [const Color(0xFF43A047), const Color(0xFF66BB6A)],
//                 [const Color(0xFF7B1FA2), const Color(0xFF9C27B0)],
//                 [const Color(0xFFE53935), const Color(0xFFEF5350)],
//                 [const Color(0xFF1565C0), const Color(0xFF42A5F5)],
//                 [const Color(0xFFFF8F00), const Color(0xFFFFB300)],
//                 [const Color(0xFF00838F), const Color(0xFF00ACC1)],
//               ];
//               final gradient = gradients[index % gradients.length];
//
//               return GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => IndustriesPage(
//                         categoryId: category['id'],
//                         categoryName: category['category_name'],
//                       ),
//                     ),
//                   );
//                 },
//                 child: Container(
//                   width: 90,
//                   margin: const EdgeInsets.symmetric(horizontal: 6),
//                   child: Column(
//                     children: [
//                       Container(
//                         width: 65,
//                         height: 65,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [gradient[0], gradient[1]],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(20),
//                           boxShadow: [
//                             BoxShadow(
//                               color: gradient[0].withOpacity(0.3),
//                               blurRadius: 8,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Center(
//                           child: Text(
//                             category['category_name'][0].toUpperCase(),
//                             style: const TextStyle(
//                               fontSize: 28,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         category['category_name'],
//                         textAlign: TextAlign.center,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Enhanced Carousel with better design
//   Widget _buildCarousel() {
//     return Stack(
//       children: [
//         CarouselSlider(
//           carouselController: _carouselController,
//           options: CarouselOptions(
//             height: 180.0,
//             autoPlay: true,
//             enlargeCenterPage: true,
//             aspectRatio: 2.0,
//             autoPlayInterval: const Duration(seconds: 4),
//             autoPlayAnimationDuration: const Duration(milliseconds: 800),
//             viewportFraction: 0.92,
//             onPageChanged: (index, reason) {
//               setState(() {
//                 _currentCarouselIndex = index;
//               });
//             },
//           ),
//           items: carouselImageUrls.asMap().entries.map((entry) {
//             int index = entry.key;
//             String url = entry.value;
//             return Builder(
//               builder: (BuildContext context) {
//                 return Container(
//                   width: MediaQuery.of(context).size.width,
//                   margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.2),
//                         spreadRadius: 1,
//                         blurRadius: 8,
//                         offset: const Offset(0, 3),
//                       ),
//                     ],
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(15),
//                     child: Stack(
//                       fit: StackFit.expand,
//                       children: [
//                         Image.asset(
//                           url,
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) =>
//                               Container(
//                                 color: Colors.grey[300],
//                                 child: const Center(
//                                   child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
//                                 ),
//                               ),
//                         ),
//                         Container(
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               begin: Alignment.topCenter,
//                               end: Alignment.bottomCenter,
//                               colors: [
//                                 Colors.transparent,
//                                 Colors.black.withOpacity(0.3),
//                               ],
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                           bottom: 15,
//                           left: 15,
//                           child: Text(
//                             "Special Offer ${index + 1}",
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               shadows: [
//                                 Shadow(
//                                   blurRadius: 10,
//                                   color: Colors.black,
//                                   offset: Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             );
//           }).toList(),
//         ),
//         Positioned(
//           bottom: 10,
//           right: 20,
//           child: Row(
//             children: carouselImageUrls.asMap().entries.map((entry) {
//               return Container(
//                 width: 8.0,
//                 height: 8.0,
//                 margin: const EdgeInsets.symmetric(horizontal: 3.0),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: _currentCarouselIndex == entry.key
//                       ? Colors.green.shade700
//                       : Colors.white.withOpacity(0.5),
//                   border: Border.all(
//                     color: _currentCarouselIndex == entry.key
//                         ? Colors.white
//                         : Colors.transparent,
//                     width: 1,
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Enhanced Product Card
//   Widget _buildProductCard(Map<String, dynamic> item, int index) {
//     final pid = item['id'].toString();
//     final qtyController = _quantityControllers[pid] ?? TextEditingController(text: "1");
//     int stock = int.tryParse(item['stock'].toString()) ?? 0;
//
//     final imageUrl = (baseUrl != null && item['photo'] != null)
//         ? "$baseUrl${item['photo']}"
//         : null;
//
//     if (!_quantityControllers.containsKey(pid)) {
//       _quantityControllers[pid] = qtyController;
//     }
//
//     return AnimatedContainer(
//       duration: Duration(milliseconds: 300 + (index * 50)),
//       curve: Curves.easeOut,
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Card(
//         elevation: 4,
//         shadowColor: Colors.green.withOpacity(0.2),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(16),
//           onTap: () {
//             // Navigate to product details
//           },
//           child: Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Product Image with badge
//                     Stack(
//                       children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: imageUrl != null
//                               ? Hero(
//                             tag: 'product_$pid',
//                             child: Image.network(
//                               imageUrl,
//                               height: 90,
//                               width: 90,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) =>
//                                   Container(
//                                     height: 90,
//                                     width: 90,
//                                     color: Colors.grey[200],
//                                     child: Icon(Icons.image_not_supported, color: Colors.grey[400]),
//                                   ),
//                             ),
//                           )
//                               : Container(
//                             height: 90,
//                             width: 90,
//                             color: Colors.grey[200],
//                             child: Icon(Icons.image, color: Colors.grey[400]),
//                           ),
//                         ),
//                         if (index % 3 == 0) // Simulate "Trending" badge
//                           Positioned(
//                             top: 5,
//                             left: 5,
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                               decoration: BoxDecoration(
//                                 color: Colors.orange,
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: const Text(
//                                 "HOT",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 8,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//                     const SizedBox(width: 12),
//                     // Product Details
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: Text(
//                                   item['name'] ?? 'Unnamed Product',
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                                 decoration: BoxDecoration(
//                                   color: stock > 0 ? Colors.green.shade50 : Colors.red.shade50,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Text(
//                                   stock > 0 ? "In Stock" : "Out",
//                                   style: TextStyle(
//                                     fontSize: 10,
//                                     color: stock > 0 ? Colors.green.shade700 : Colors.red.shade700,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             item['description'] ?? 'No description',
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                               color: Colors.grey[600],
//                               fontSize: 12,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Row(
//                             children: [
//                               Text(
//                                 "₹${item['price']}",
//                                 style: TextStyle(
//                                   color: Colors.green.shade700,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               if (index % 2 == 0) // Simulate discount
//                                 Text(
//                                   "₹${(double.parse(item['price'].toString()) * 1.2).toStringAsFixed(0)}",
//                                   style: TextStyle(
//                                     color: Colors.grey[400],
//                                     fontSize: 12,
//                                     decoration: TextDecoration.lineThrough,
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 // Quantity and Add to Cart Row
//                 Row(
//                   children: [
//                     // Quantity Selector
//                     Container(
//                       width: 100,
//                       height: 40,
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade300),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Row(
//                         children: [
//                           Expanded(
//                             child: IconButton(
//                               icon: const Icon(Icons.remove, size: 16),
//                               onPressed: () {
//                                 int currentQty = int.tryParse(qtyController.text) ?? 1;
//                                 if (currentQty > 1) {
//                                   qtyController.text = (currentQty - 1).toString();
//                                 }
//                               },
//                               padding: EdgeInsets.zero,
//                               constraints: const BoxConstraints(),
//                             ),
//                           ),
//                           Expanded(
//                             child: TextField(
//                               controller: qtyController,
//                               keyboardType: TextInputType.number,
//                               textAlign: TextAlign.center,
//                               decoration: const InputDecoration(
//                                 border: InputBorder.none,
//                                 contentPadding: EdgeInsets.zero,
//                               ),
//                               style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
//                             ),
//                           ),
//                           Expanded(
//                             child: IconButton(
//                               icon: const Icon(Icons.add, size: 16),
//                               onPressed: () {
//                                 int currentQty = int.tryParse(qtyController.text) ?? 1;
//                                 if (currentQty < stock) {
//                                   qtyController.text = (currentQty + 1).toString();
//                                 }
//                               },
//                               padding: EdgeInsets.zero,
//                               constraints: const BoxConstraints(),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     // Add to Cart Button
//                     Expanded(
//                       child: stock > 0
//                           ? ElevatedButton(
//                         onPressed: () {
//                           int qty = int.tryParse(qtyController.text) ?? 1;
//                           if (qty <= 0) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(content: Text("Enter valid quantity")),
//                             );
//                           } else if (qty > stock) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text("Only $stock available")),
//                             );
//                           } else {
//                             addToCart(pid, qty.toString());
//                           }
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.green.shade700,
//                           foregroundColor: Colors.white,
//                           elevation: 0,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           padding: const EdgeInsets.symmetric(vertical: 12),
//                         ),
//                         child: const Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(Icons.shopping_cart, size: 16),
//                             SizedBox(width: 4),
//                             Text("Add", style: TextStyle(fontWeight: FontWeight.w600)),
//                           ],
//                         ),
//                       )
//                           : Container(
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         decoration: BoxDecoration(
//                           color: Colors.grey.shade200,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             "Out of Stock",
//                             style: TextStyle(
//                               color: Colors.grey,
//                               fontSize: 12,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     // Wishlist Button
//                     Container(
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade300),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: IconButton(
//                         icon: const Icon(Icons.favorite_border, color: Colors.pink, size: 20),
//                         onPressed: () => addToWishlist(pid),
//                         padding: const EdgeInsets.all(8),
//                         constraints: const BoxConstraints(),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Main body with all sections
//   Widget _buildBody() {
//     return CustomScrollView(
//       slivers: [
//         // Search Bar
//         SliverToBoxAdapter(
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(15),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.withOpacity(0.1),
//                     spreadRadius: 1,
//                     blurRadius: 5,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: TextField(
//                 controller: _searchController,
//                 decoration: InputDecoration(
//                   hintText: 'Search products...',
//                   prefixIcon: const Icon(Icons.search, color: Colors.green),
//                   suffixIcon: _isSearching
//                       ? IconButton(
//                     icon: const Icon(Icons.clear, color: Colors.grey),
//                     onPressed: () {
//                       _searchController.clear();
//                       setState(() {
//                         _isSearching = false;
//                         _filteredProducts = products;
//                       });
//                     },
//                   )
//                       : null,
//                   border: InputBorder.none,
//                   contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                 ),
//               ),
//             ),
//           ),
//         ),
//
//         // Carousel
//         SliverToBoxAdapter(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8),
//             child: _buildCarousel(),
//           ),
//         ),
//
//         // Categories
//         SliverToBoxAdapter(
//           child: _buildCategoriesGrid(),
//         ),
//
//         // Cart Summary Card
//         SliverToBoxAdapter(
//           child: Container(
//             margin: const EdgeInsets.all(16),
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.green.shade700, Colors.green.shade500],
//                 begin: Alignment.centerLeft,
//                 end: Alignment.centerRight,
//               ),
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.green.withOpacity(0.3),
//                   blurRadius: 10,
//                   offset: const Offset(0, 5),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Cart Total",
//                       style: TextStyle(color: Colors.white70, fontSize: 14),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       "₹${totalPrice.toStringAsFixed(2)}",
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.shopping_cart, color: Colors.white, size: 18),
//                       const SizedBox(width: 4),
//                       // Text(
//                       //   "$cartCount items",
//                       //   style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
//                       // ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//
//         // Product Section Header
//         SliverToBoxAdapter(
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   _isSearching ? "Search Results" : "Recommended for You",
//                   style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 if (!_isSearching)
//                   TextButton(
//                     onPressed: () {
//                       // View all products
//                     },
//                     child: Text(
//                       "View All",
//                       style: TextStyle(color: Colors.green.shade700),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ),
//
//         // Products List
//         SliverList(
//           delegate: SliverChildBuilderDelegate(
//                 (context, index) {
//               if (_filteredProducts.isEmpty) {
//                 return const SizedBox.shrink();
//               }
//               return _buildProductCard(_filteredProducts[index], index);
//             },
//             childCount: _filteredProducts.length,
//           ),
//         ),
//
//         // Bottom Padding
//         const SliverToBoxAdapter(
//           child: SizedBox(height: 20),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async => false,
//       child: Scaffold(
//         backgroundColor: Colors.grey.shade50,
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: Colors.green.shade700,
//           title: Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: const Icon(Icons.store, color: Colors.white, size: 20),
//               ),
//               const SizedBox(width: 8),
//               const Text(
//                 "ShopEase",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 0.5,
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
//                     ).then((_) => fetchTotalAmount());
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
//         drawer: _buildDrawer(),
//         body: loading || categoriesLoading
//             ? Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CircularProgressIndicator(color: Colors.green.shade700),
//               const SizedBox(height: 16),
//               Text(
//                 "Loading amazing products...",
//                 style: TextStyle(color: Colors.grey.shade600),
//               ),
//             ],
//           ),
//         )
//             : _buildBody(),
//       ),
//     );
//   }
//
//   // Enhanced Drawer with better design
//   Widget _buildDrawer() {
//     return Drawer(
//       child: Container(
//         color: Colors.white,
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: [
//             // User Header with Cover Image
//             Container(
//               height: 200,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [Colors.green.shade700, Colors.green.shade500],
//                 ),
//               ),
//               child: Stack(
//                 children: [
//                   // Decorative circles
//                   Positioned(
//                     top: -50,
//                     right: -50,
//                     child: Container(
//                       width: 150,
//                       height: 150,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.1),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: -30,
//                     left: -30,
//                     child: Container(
//                       width: 100,
//                       height: 100,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.1),
//                       ),
//                     ),
//                   ),
//                   // User Info
//                   Positioned(
//                     bottom: 20,
//                     left: 20,
//                     child: Row(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             border: Border.all(color: Colors.white, width: 3),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.2),
//                                 blurRadius: 10,
//                                 offset: const Offset(0, 5),
//                               ),
//                             ],
//                           ),
//                           child: CircleAvatar(
//                             radius: 35,
//                             backgroundColor: Colors.white,
//                             backgroundImage: (photo != null && photo!.isNotEmpty)
//                                 ? NetworkImage('$imgurl$photo')
//                                 : const AssetImage('assets/default_user.png') as ImageProvider,
//                           ),
//                         ),
//                         const SizedBox(width: 15),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               name ?? 'User',
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               email ?? 'user@example.com',
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.8),
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // Drawer Items
//             const SizedBox(height: 10),
//             _buildDrawerItem(
//               icon: Icons.home,
//               title: "Home",
//               color: Colors.green,
//               onTap: () => Navigator.pop(context),
//             ),
//             _buildDrawerItem(
//               icon: Icons.category,
//               title: "All Categories",
//               color: Colors.blue,
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => const ProductCategoriesPage()),
//                 );
//               },
//             ),
//             _buildDrawerItem(
//               icon: Icons.favorite,
//               title: "My Wishlist",
//               color: Colors.pink,
//               onTap: () async {
//                 Navigator.pop(context);
//                 final newCount = await Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => const WishlistPage()),
//                 );
//                 if (newCount != null) {
//                   setState(() => wishlistCount = newCount);
//                 }
//               },
//               badge: wishlistCount > 0 ? wishlistCount.toString() : null,
//             ),
//             _buildDrawerItem(
//               icon: Icons.shopping_cart,
//               title: "My Cart",
//               color: Colors.orange,
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ViewCartPage()),
//                 ).then((_) => fetchTotalAmount());
//               },
//               badge: cartCount > 0 ? cartCount.toString() : null,
//             ),
//             _buildDrawerItem(
//               icon: Icons.list_alt,
//               title: "My Orders",
//               color: Colors.purple,
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => MyOrdersPage()),
//                 );
//               },
//             ),
//             const Divider(height: 20, thickness: 1),
//             _buildDrawerItem(
//               icon: Icons.report_problem,
//               title: "Register Complaint",
//               color: Colors.red,
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ComplaintForm()),
//                 );
//               },
//             ),
//             _buildDrawerItem(
//               icon: Icons.search,
//               title: "Complaint Status",
//               color: Colors.teal,
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ComplaintView()),
//                 );
//               },
//             ),
//             _buildDrawerItem(
//               icon: Icons.feedback,
//               title: "App Feedback",
//               color: Colors.brown,
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => FeedbackPage()),
//                 );
//               },
//             ),
//             _buildDrawerItem(
//               icon: Icons.person,
//               title: "View Profile",
//               color: Colors.indigo,
//               onTap: () {
//                 Navigator.pop(context);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ViewProfilePage()),
//                 );
//               },
//             ),
//             const Divider(height: 20, thickness: 1),
//             _buildDrawerItem(
//               icon: Icons.logout,
//               title: "Logout",
//               color: Colors.red,
//               onTap: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) => AlertDialog(
//                     title: const Text("Logout"),
//                     content: const Text("Are you sure you want to logout?"),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//                     actions: [
//                       TextButton(
//                         onPressed: () => Navigator.pop(context),
//                         child: const Text("Cancel"),
//                       ),
//                       ElevatedButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                           Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(builder: (context) => LoginPage()),
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.red,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                         ),
//                         child: const Text("Logout"),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDrawerItem({
//     required IconData icon,
//     required String title,
//     required Color color,
//     required VoidCallback onTap,
//     String? badge,
//   }) {
//     return ListTile(
//       leading: Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Icon(icon, color: color, size: 20),
//       ),
//       title: Text(
//         title,
//         style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//       ),
//       trailing: badge != null
//           ? Container(
//         padding: const EdgeInsets.all(6),
//         decoration: BoxDecoration(
//           color: color,
//           shape: BoxShape.circle,
//         ),
//         child: Text(
//           badge,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 10,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       )
//           : const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
//       onTap: onTap,
//     );
//   }
// }
























import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trawldoor/complaint.dart';
import 'package:trawldoor/feedback.dart';
import 'package:trawldoor/view%20product%20category%201.dart';
import 'package:trawldoor/view%20user%20order%20details.dart';
import 'package:trawldoor/view_cart.dart';
import 'package:trawldoor/view_complaint.dart';
import 'package:trawldoor/view_product.dart';
import 'package:trawldoor/view_profile.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:trawldoor/wishlist.dart';
import 'package:trawldoor/home%202%20industry.dart';
import 'loginn.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  // User Info Variables
  String? name = '';
  String? email = '';
  String? photo = '';
  String? imgurl = '';

  // Product/API Variables
  List<dynamic> products = [];
  List<dynamic> categories = [];
  String? lid;
  String? baseUrl;
  bool loading = true;
  bool categoriesLoading = true;
  double totalPrice = 0.0;
  int wishlistCount = 0;
  int cartCount = 0;

  // Carousel Variables
  final List<String> carouselImageUrls = [
    'assets/new.png',
    'assets/otter2 offer.png',
    'assets/safety offer.png',
  ];
  int _currentCarouselIndex = 0;
  final CarouselController _carouselController = CarouselController();

  // Animation Controller
  late AnimationController _animationController;

  // Store quantity controllers for each product
  final Map<String, TextEditingController> _quantityControllers = {};

  // Search functionality
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _filteredProducts = [];
  bool _isSearching = false;

  // 🆕 Bottom Navigation Bar Variables
  int _currentIndex = 0; // 0 = Home

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _loadPrefsAndFetchData();
    _searchController.addListener(_filterProducts);
  }

  @override
  void dispose() {
    _quantityControllers.values.forEach((controller) => controller.dispose());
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

  Future<void> _loadPrefsAndFetchData() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      name = sh.getString('name') ?? 'User';
      email = sh.getString('email') ?? 'user@example.com';
      photo = sh.getString('photo');
      imgurl = sh.getString('imgurl').toString();
      baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000";
      lid = sh.getString('lid');
    });

    await Future.wait([
      fetchCategories(),
      fetchProducts(),
      fetchTotalAmount(),
      fetchWishlistCount(),
      fetchCartCount(),
    ]);
  }

  Future<void> fetchCategories() async {
    if (baseUrl == null) return;
    try {
      var url = Uri.parse("$baseUrl/myapp/user_view_product_categories/");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['status'] == 'ok') {
          setState(() {
            categories = jsonData['data'];
            categoriesLoading = false;
          });
        } else {
          setState(() => categoriesLoading = false);
        }
      }
    } catch (e) {
      print("Error fetching categories: $e");
      setState(() => categoriesLoading = false);
    }
  }

  Future<void> fetchProducts() async {
    if (baseUrl == null || lid == null) return setState(() => loading = false);
    try {
      var url = Uri.parse("$baseUrl/myapp/user_view_product/");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['status'] == 'ok') {
          setState(() {
            products = jsonData['data'];
            _filteredProducts = products;
            loading = false;
          });
          _initializeControllers();
        } else {
          setState(() => loading = false);
        }
      }
    } catch (e) {
      print("Error fetching products: $e");
      setState(() => loading = false);
    }
  }

  void _initializeControllers() {
    _quantityControllers.values.forEach((controller) => controller.dispose());
    _quantityControllers.clear();

    for (var product in products) {
      String pid = product['id'].toString();
      if (!_quantityControllers.containsKey(pid)) {
        _quantityControllers[pid] = TextEditingController(text: "1");
      }
    }
  }

  Future<void> fetchTotalAmount() async {
    if (baseUrl == null || lid == null) return;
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
    if (baseUrl == null || lid == null) return;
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

  Future<void> addToCart(String pid, String qty) async {
    if (baseUrl == null || lid == null) return;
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
    }
  }

  Future<void> addToWishlist(String pid) async {
    if (baseUrl == null || lid == null) return;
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
    }
  }

  // 🆕 Handle bottom navigation tap
  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0: // Home - already on home
        break;
      case 1: // Categories
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProductCategoriesPage()),
        ).then((_) {
          // Reset index to home when returning
          setState(() {
            _currentIndex = 0;
          });
        });
        break;
      case 2: // Wishlist
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WishlistPage()),
        ).then((newCount) {
          setState(() {
            _currentIndex = 0; // Reset to home
            if (newCount != null) {
              wishlistCount = newCount;
            }
          });
        });
        break;
      case 3: // Cart
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ViewCartPage()),
        ).then((_) {
          setState(() {
            _currentIndex = 0; // Reset to home
          });
          fetchTotalAmount();
          fetchCartCount();
        });
        break;
      case 4: // Order Status
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MyOrdersPage()),
        ).then((_) {
          setState(() {
            _currentIndex = 0; // Reset to home
          });
        });
        break;
    }
  }

  // Enhanced Categories Grid with gradient and better design
  Widget _buildCategoriesGrid() {
    if (categoriesLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    if (categories.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Shop by Category",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProductCategoriesPage()),
                  );
                },
                child: Text(
                  "View All",
                  style: TextStyle(
                    color: Colors.green.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              var category = categories[index];
              // Generate gradient colors based on index
              final gradients = [
                [const Color(0xFF43A047), const Color(0xFF66BB6A)],
                [const Color(0xFF7B1FA2), const Color(0xFF9C27B0)],
                [const Color(0xFFE53935), const Color(0xFFEF5350)],
                [const Color(0xFF1565C0), const Color(0xFF42A5F5)],
                [const Color(0xFFFF8F00), const Color(0xFFFFB300)],
                [const Color(0xFF00838F), const Color(0xFF00ACC1)],
              ];
              final gradient = gradients[index % gradients.length];

              return GestureDetector(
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
                child: Container(
                  width: 90,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    children: [
                      Container(
                        width: 65,
                        height: 65,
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
                        child: Center(
                          child: Text(
                            category['category_name'][0].toUpperCase(),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category['category_name'],
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Enhanced Carousel with better design
  Widget _buildCarousel() {
    return Stack(
      children: [
        CarouselSlider(
          carouselController: _carouselController,
          options: CarouselOptions(
            height: 180.0,
            autoPlay: true,
            enlargeCenterPage: true,
            aspectRatio: 2.0,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            viewportFraction: 0.92,
            onPageChanged: (index, reason) {
              setState(() {
                _currentCarouselIndex = index;
              });
            },
          ),
          items: carouselImageUrls.asMap().entries.map((entry) {
            int index = entry.key;
            String url = entry.value;
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          url,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                color: Colors.grey[300],
                                child: const Center(
                                  child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                                ),
                              ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.3),
                              ],
                            ),
                          ),
                        ),
                        // Positioned(
                        //   bottom: 15,
                        //   left: 15,
                        //   child: Text(
                        //     "Special Offer ${index + 1}",
                        //     style: const TextStyle(
                        //       color: Colors.white,
                        //       fontSize: 18,
                        //       fontWeight: FontWeight.bold,
                        //       shadows: [
                        //         Shadow(
                        //           blurRadius: 10,
                        //           color: Colors.black,
                        //           offset: Offset(0, 2),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),
        Positioned(
          bottom: 10,
          right: 20,
          child: Row(
            children: carouselImageUrls.asMap().entries.map((entry) {
              return Container(
                width: 8.0,
                height: 8.0,
                margin: const EdgeInsets.symmetric(horizontal: 3.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentCarouselIndex == entry.key
                      ? Colors.green.shade700
                      : Colors.white.withOpacity(0.5),
                  border: Border.all(
                    color: _currentCarouselIndex == entry.key
                        ? Colors.white
                        : Colors.transparent,
                    width: 1,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // Enhanced Product Card
  Widget _buildProductCard(Map<String, dynamic> item, int index) {
    final pid = item['id'].toString();
    final qtyController = _quantityControllers[pid] ?? TextEditingController(text: "1");
    int stock = int.tryParse(item['stock'].toString()) ?? 0;

    final imageUrl = (baseUrl != null && item['photo'] != null)
        ? "$baseUrl${item['photo']}"
        : null;

    if (!_quantityControllers.containsKey(pid)) {
      _quantityControllers[pid] = qtyController;
    }

    return AnimatedContainer(
      duration: Duration(milliseconds: 300 + (index * 50)),
      curve: Curves.easeOut,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        elevation: 4,
        shadowColor: Colors.green.withOpacity(0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Navigate to product details
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Image with badge
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: imageUrl != null
                              ? Hero(
                            tag: 'product_$pid',
                            child: Image.network(
                              imageUrl,
                              height: 90,
                              width: 90,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                    height: 90,
                                    width: 90,
                                    color: Colors.grey[200],
                                    child: Icon(Icons.image_not_supported, color: Colors.grey[400]),
                                  ),
                            ),
                          )
                              : Container(
                            height: 90,
                            width: 90,
                            color: Colors.grey[200],
                            child: Icon(Icons.image, color: Colors.grey[400]),
                          ),
                        ),
                        if (index % 3 == 0) // Simulate "Trending" badge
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
                                "HOT",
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
                          Text(
                            item['description'] ?? 'No description',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                "₹${item['price']}",
                                style: TextStyle(
                                  color: Colors.green.shade700,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(width: 8),
                              if (index % 2 == 0) // Simulate discount
                                Text(
                                  "₹${(double.parse(item['price'].toString()) * 1.2).toStringAsFixed(0)}",
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 12,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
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
                        icon: const Icon(Icons.favorite_border, color: Colors.pink, size: 20),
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

  // Main body with all sections
  Widget _buildBody() {
    return CustomScrollView(
      slivers: [
        // Search Bar
        SliverToBoxAdapter(
          child: Padding(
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
                  prefixIcon: const Icon(Icons.search, color: Colors.green),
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
        ),

        // Carousel
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: _buildCarousel(),
          ),
        ),

        // Categories
        SliverToBoxAdapter(
          child: _buildCategoriesGrid(),
        ),

        // Cart Summary Card
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green.shade700, Colors.green.shade500],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Cart Total",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "₹${totalPrice.toStringAsFixed(2)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.shopping_cart, color: Colors.white, size: 18),
                      const SizedBox(width: 4),
                      // Text(
                      //   "$cartCount items",
                      //   style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Product Section Header
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _isSearching ? "Search Results" : "Recommended for You",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (!_isSearching)
                  TextButton(
                    onPressed: () {
                      // View all products
                    },
                    child: Text(
                      "View All",
                      style: TextStyle(color: Colors.green.shade700),
                    ),
                  ),
              ],
            ),
          ),
        ),

        // Products List
        SliverList(
          delegate: SliverChildBuilderDelegate(
                (context, index) {
              if (_filteredProducts.isEmpty) {
                return const SizedBox.shrink();
              }
              return _buildProductCard(_filteredProducts[index], index);
            },
            childCount: _filteredProducts.length,
          ),
        ),

        // Bottom Padding
        const SliverToBoxAdapter(
          child: SizedBox(height: 20),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.green.shade700,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.store, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              const Text(
                "Trawl Door",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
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
                    ).then((_) => fetchTotalAmount());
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
        drawer: _buildDrawer(),
        body: loading || categoriesLoading
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: Colors.green.shade700),
              const SizedBox(height: 16),
              Text(
                "Loading amazing products...",
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        )
            : _buildBody(),

        // 🆕 Bottom Navigation Bar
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

  // Enhanced Drawer with better design
  Widget _buildDrawer() {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // User Header with Cover Image
            Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.green.shade700, Colors.green.shade500],
                ),
              ),
              child: Stack(
                children: [
                  // Decorative circles
                  Positioned(
                    top: -50,
                    right: -50,
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -30,
                    left: -30,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                  ),
                  // User Info
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 35,
                            backgroundColor: Colors.white,
                            backgroundImage: (photo != null && photo!.isNotEmpty)
                                ? NetworkImage('$imgurl$photo')
                                : const AssetImage('assets/default_user.png') as ImageProvider,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name ?? 'User',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              email ?? 'user@example.com',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 12,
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
            // Drawer Items
            const SizedBox(height: 10),
            _buildDrawerItem(
              icon: Icons.home,
              title: "Home",
              color: Colors.green,
              onTap: () => Navigator.pop(context),
            ),
            _buildDrawerItem(
              icon: Icons.category,
              title: "All Categories",
              color: Colors.blue,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProductCategoriesPage()),
                );
              },
            ),
            _buildDrawerItem(
              icon: Icons.favorite,
              title: "My Wishlist",
              color: Colors.pink,
              onTap: () async {
                Navigator.pop(context);
                final newCount = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WishlistPage()),
                );
                if (newCount != null) {
                  setState(() => wishlistCount = newCount);
                }
              },
              badge: wishlistCount > 0 ? wishlistCount.toString() : null,
            ),
            _buildDrawerItem(
              icon: Icons.shopping_cart,
              title: "My Cart",
              color: Colors.orange,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ViewCartPage()),
                ).then((_) => fetchTotalAmount());
              },
              badge: cartCount > 0 ? cartCount.toString() : null,
            ),
            _buildDrawerItem(
              icon: Icons.list_alt,
              title: "My Orders",
              color: Colors.purple,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyOrdersPage()),
                );
              },
            ),
            const Divider(height: 20, thickness: 1),
            _buildDrawerItem(
              icon: Icons.report_problem,
              title: "Register Complaint",
              color: Colors.red,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ComplaintForm()),
                );
              },
            ),
            _buildDrawerItem(
              icon: Icons.search,
              title: "Complaint Status",
              color: Colors.teal,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ComplaintView()),
                );
              },
            ),
            _buildDrawerItem(
              icon: Icons.feedback,
              title: "App Feedback",
              color: Colors.brown,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FeedbackPage()),
                );
              },
            ),
            _buildDrawerItem(
              icon: Icons.person,
              title: "View Profile",
              color: Colors.indigo,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ViewProfilePage()),
                );
              },
            ),
            const Divider(height: 20, thickness: 1),
            _buildDrawerItem(
              icon: Icons.logout,
              title: "Logout",
              color: Colors.red,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Logout"),
                    content: const Text("Are you sure you want to logout?"),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancel"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => LoginPage()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text("Logout"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
    String? badge,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      trailing: badge != null
          ? Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Text(
          badge,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
      onTap: onTap,
    );
  }
}