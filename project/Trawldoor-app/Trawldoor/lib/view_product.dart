//
//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewProductsPage extends StatefulWidget {
//   const ViewProductsPage({Key? key}) : super(key: key);
//
//   @override
//   State<ViewProductsPage> createState() => _ViewProductsPageState();
// }
//
// class _ViewProductsPageState extends State<ViewProductsPage> {
//   List<dynamic> products = [];
//   String? lid;
//   String? baseUrl;
//   bool loading = true;
//   double totalPrice = 0.0; // 🧮 store total cart amount
//
//   @override
//   void initState() {
//     super.initState();
//     _loadPrefsAndFetchProducts();
//   }
//
//   Future<void> _loadPrefsAndFetchProducts() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     baseUrl = sh.getString('url') ?? "http://10.234.229.69::8000";
//     lid = sh.getString('lid');
//     await fetchProducts();
//     await fetchTotalAmount();
//   }
//
//   Future<void> fetchProducts() async {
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
//   // 🧾 Fetch total amount (in case of refresh)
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
//   Future<void> addToCart(String pid, String qty) async {
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
//       var response = await http.post(url, body: {
//         'lid': lid ?? '',
//         'pid': pid,
//         'qty': qty,
//       });
//
//       var data = json.decode(response.body);
//       if (data['status'] == 'ok') {
//         double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
//         setState(() {
//           totalPrice = newTotal;
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text("✅ Added to cart!"),
//             backgroundColor: Colors.green,
//           ),
//         );
//         await fetchProducts(); // Refresh stock after adding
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
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.green.shade50,
//       appBar: AppBar(
//         backgroundColor: Colors.green.shade700,
//         title: const Text("🛍️ Available Products"),
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : products.isEmpty
//           ? const Center(child: Text("No products available"))
//           : Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: products.length,
//               itemBuilder: (context, index) {
//                 final item = products[index];
//                 final TextEditingController qtyController =
//                 TextEditingController(text: "1");
//                 int stock =
//                     int.tryParse(item['stock'].toString()) ?? 0;
//                 double price =
//                     double.tryParse(item['price'].toString()) ?? 0.0;
//
//                 return Card(
//                   elevation: 5,
//                   margin: const EdgeInsets.symmetric(vertical: 8),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(12),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                           children: [
//                             ClipRRect(
//                               borderRadius: BorderRadius.circular(10),
//                               child: Image.network(
//                                 "$baseUrl${item['photo']}",
//                                 height: 90,
//                                 width: 90,
//                                 fit: BoxFit.cover,
//                                 errorBuilder:
//                                     (context, error, stackTrace) =>
//                                 const Icon(
//                                     Icons.image_not_supported,
//                                     size: 80),
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment:
//                                 CrossAxisAlignment.start,
//                                 children: [
//                                   Text(item['name'],
//                                       style: const TextStyle(
//                                           fontSize: 18,
//                                           fontWeight:
//                                           FontWeight.bold)),
//                                   const SizedBox(height: 4),
//                                   Text(item['description'],
//                                       maxLines: 2,
//                                       overflow:
//                                       TextOverflow.ellipsis,
//                                       style: const TextStyle(
//                                           color: Colors.black54)),
//                                   const SizedBox(height: 4),
//                                   Text("Price: ₹${item['price']}",
//                                       style: const TextStyle(
//                                           color: Colors.black87)),
//                                   Text("Stock: ${item['stock']}",
//                                       style: TextStyle(
//                                           color: stock > 0
//                                               ? Colors.green
//                                               : Colors.red)),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 10),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: TextField(
//                                 controller: qtyController,
//                                 keyboardType: TextInputType.number,
//                                 decoration: InputDecoration(
//                                   labelText: "Quantity",
//                                   border: OutlineInputBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(10),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             stock > 0
//                                 ? ElevatedButton.icon(
//                               onPressed: () {
//                                 int qty = int.tryParse(
//                                     qtyController.text) ??
//                                     0;
//                                 if (qty <= 0) {
//                                   ScaffoldMessenger.of(context)
//                                       .showSnackBar(
//                                     const SnackBar(
//                                         content: Text(
//                                             "⚠️ Enter valid quantity")),
//                                   );
//                                 } else if (qty > stock) {
//                                   ScaffoldMessenger.of(context)
//                                       .showSnackBar(
//                                     SnackBar(
//                                         content: Text(
//                                             "Only $stock in stock! Reduce quantity.")),
//                                   );
//                                 } else {
//                                   addToCart(
//                                       item['id'].toString(),
//                                       qty.toString());
//                                 }
//                               },
//                               icon: const Icon(
//                                   Icons.add_shopping_cart),
//                               label:
//                               const Text("Add to Cart"),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor:
//                                 Colors.green.shade700,
//                                 shape:
//                                 RoundedRectangleBorder(
//                                   borderRadius:
//                                   BorderRadius.circular(10),
//                                 ),
//                               ),
//                             )
//                                 : const Text("Out of stock",
//                                 style: TextStyle(
//                                     color: Colors.red,
//                                     fontSize: 16,
//                                     fontWeight:
//                                     FontWeight.bold)),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//
//           Container(
//             color: Colors.green.shade100,
//             padding: const EdgeInsets.symmetric(
//                 horizontal: 20, vertical: 15),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text("Total:",
//                     style: TextStyle(
//                         fontSize: 18, fontWeight: FontWeight.bold)),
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
//         ],
//       ),
//     );
//   }
// }




//after adding wishlist icon


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trawldoor/wishlist.dart';

class ViewProductsPage extends StatefulWidget {
  const ViewProductsPage({Key? key}) : super(key: key);

  @override
  State<ViewProductsPage> createState() => _ViewProductsPageState();
}

class _ViewProductsPageState extends State<ViewProductsPage> {
  List<dynamic> products = [];
  String? lid;
  String? baseUrl;
  bool loading = true;
  double totalPrice = 0.0;
  int wishlistCount = 0;

  @override
  void initState() {
    super.initState();
    _loadPrefsAndFetchProducts();
  }

  Future<void> _loadPrefsAndFetchProducts() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000";
    lid = sh.getString('lid');
    await fetchProducts();
    await fetchTotalAmount();
    await fetchWishlistCount();
  }

  Future<void> fetchProducts() async {
    try {
      var url = Uri.parse("$baseUrl/myapp/user_view_product/");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['status'] == 'ok') {
          setState(() {
            products = jsonData['data'];
            loading = false;
          });
        } else {
          setState(() => loading = false);
        }
      }
    } catch (e) {
      print("Error fetching products: $e");
      setState(() => loading = false);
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

  Future<void> addToCart(String pid, String qty) async {
    try {
      var url = Uri.parse("$baseUrl/myapp/user_add_to_cart/");
      var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid, 'qty': qty});
      var data = json.decode(response.body);

      if (data['status'] == 'ok') {
        double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
        setState(() => totalPrice = newTotal);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ Added to cart!"), backgroundColor: Colors.green),
        );
        await fetchProducts();
      } else if (data['status'] == 'no_stock') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("⚠️ Not enough stock available!")),
        );
      }
    } catch (e) {
      print("Error adding to cart: $e");
    }
  }

  Future<void> addToWishlist(String pid) async {
    try {
      var url = Uri.parse("$baseUrl/myapp/add_to_wishlist/");
      var response = await http.post(url, body: {'lid': lid ?? '', 'pid': pid});
      var data = json.decode(response.body);

      if (data['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("⭐ Added to wishlist!"), backgroundColor: Colors.orange),
        );
        await fetchWishlistCount();
      } else if (data['status'] == 'exists') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("⚠️ Already in wishlist!"), backgroundColor: Colors.grey),
        );
      }
    } catch (e) {
      print("Error adding to wishlist: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text("🛍️ Available Products"),
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(Icons.favorite, color: Colors.red),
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
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: Text(
                      wishlistCount.toString(),
                      style: const TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : products.isEmpty
          ? const Center(child: Text("No products available"))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final item = products[index];
                final TextEditingController qtyController = TextEditingController(text: "1");
                int stock = int.tryParse(item['stock'].toString()) ?? 0;

                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                "$baseUrl${item['photo']}",
                                height: 90,
                                width: 90,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.image_not_supported, size: 80),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item['name'],
                                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4),
                                  Text(item['description'],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(color: Colors.black54)),
                                  const SizedBox(height: 4),
                                  Text("Price: ₹${item['price']}",
                                      style: const TextStyle(color: Colors.black87)),
                                  Text("Stock: ${item['stock']}",
                                      style: TextStyle(color: stock > 0 ? Colors.green : Colors.red)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: qtyController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: "Quantity",
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            stock > 0
                                ? ElevatedButton.icon(
                              onPressed: () {
                                int qty = int.tryParse(qtyController.text) ?? 0;
                                if (qty <= 0) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("⚠️ Enter valid quantity")),
                                  );
                                } else if (qty > stock) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Only $stock in stock! Reduce quantity.")),
                                  );
                                } else {
                                  addToCart(item['id'].toString(), qty.toString());
                                }
                              },
                              icon: const Icon(Icons.add_shopping_cart),
                              label: const Text("Add to Cart"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green.shade700,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            )
                                : const Text(
                              "Out of stock",
                              style: TextStyle(color: Colors.red, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 5),
                            IconButton(
                              icon: const Icon(Icons.favorite_border, color: Colors.red),
                              onPressed: () => addToWishlist(item['id'].toString()),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            color: Colors.green.shade100,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("₹${totalPrice.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}





