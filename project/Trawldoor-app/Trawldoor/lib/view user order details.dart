// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class MyOrdersPage extends StatefulWidget {
//   const MyOrdersPage({Key? key}) : super(key: key);
//
//   @override
//   State<MyOrdersPage> createState() => _MyOrdersPageState();
// }
//
// class _MyOrdersPageState extends State<MyOrdersPage> {
//   List<dynamic> orders = [];
//   Map<String, dynamic> orderDetails = {};  // Cache: orderId -> details
//   String? lid;
//   String? baseUrl;
//   bool loading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadPrefsAndFetchOrders();
//   }
//
//   Future<void> _loadPrefsAndFetchOrders() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000";
//     lid = sh.getString('lid');
//     await fetchOrders();
//   }
//
//   Future<void> fetchOrders() async {
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_list_orders/");
//       var response = await http.post(url, body: {'lid': lid ?? ''});
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             orders = jsonData['orders'];
//             loading = false;
//           });
//         } else {
//           _showError(jsonData['message'] ?? 'Failed to load orders');
//           setState(() => loading = false);
//         }
//       }
//     } catch (e) {
//       print("Error fetching orders: $e");
//       _showError('Network error');
//       setState(() => loading = false);
//     }
//   }
//
//   Future<void> fetchOrderDetails(String orderId) async {
//     if (orderDetails.containsKey(orderId)) return;  // Already cached
//
//     try {
//       var url = Uri.parse("$baseUrl/myapp/user_order_details/");
//       var response = await http.post(url, body: {
//         'lid': lid ?? '',
//         'oid': orderId,
//       });
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             orderDetails[orderId] = jsonData;
//           });
//         } else {
//           _showError(jsonData['message'] ?? 'Failed to load details');
//         }
//       }
//     } catch (e) {
//       print("Error fetching order details: $e");
//       _showError('Network error for details');
//     }
//   }
//
//   void _showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("⚠️ $message")),
//     );
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'paid':
//         return Colors.green;
//       case 'cart':
//         return Colors.orange;
//       default:
//         return Colors.grey;
//     }
//   }
//
//   Widget _buildOrderSummary(dynamic order) {
//     return ListTile(
//       contentPadding: const EdgeInsets.all(16),
//       leading: CircleAvatar(
//         backgroundColor: Colors.green.shade100,
//         child: Text("#${order['order_id']}"),
//       ),
//       title: Text("Order #${order['order_id']}"),
//       subtitle: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Date: ${order['date']}"),
//           Text("${order['item_count']} items • ₹${order['totalprice'].toStringAsFixed(2)}"),
//         ],
//       ),
//       trailing: Chip(
//         label: Text(order['status']),
//         backgroundColor: _getStatusColor(order['status']),
//       ),
//     );
//   }
//
//   Widget _buildOrderDetails(String orderId) {
//     final details = orderDetails[orderId];
//     if (details == null) {
//       return const Padding(
//         padding: EdgeInsets.all(16),
//         child: Center(child: CircularProgressIndicator()),
//       );
//     }
//
//     final orderData = details['order'];
//     final subItems = details['sub_items'];
//     final totalPrice = double.tryParse(details['totalprice'].toString()) ?? 0.0;
//
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Main Order Info
//           Card(
//             elevation: 2,
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text("Date: ", style: TextStyle(fontWeight: FontWeight.bold)),
//                       Text(orderData['date']),
//                     ],
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text("Status: ", style: TextStyle(fontWeight: FontWeight.bold)),
//                       Text(
//                         orderData['status'],
//                         style: TextStyle(
//                           color: _getStatusColor(orderData['status']),
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const Divider(),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text("Total: ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                       Text(
//                         "₹${totalPrice.toStringAsFixed(2)}",
//                         style: const TextStyle(fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 12),
//           const Text(
//             "Items:",
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 8),
//           // Sub-Items
//           ...subItems.map<Widget>((item) {
//             double itemAmount = double.tryParse(item['amount'].toString()) ?? 0.0;
//             return Card(
//               elevation: 1,
//               margin: const EdgeInsets.only(bottom: 8),
//               child: ListTile(
//                 leading: ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.network(
//                     "${baseUrl ?? ''}${item['photo']}",
//                     width: 50,
//                     height: 50,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) => Container(
//                       width: 50,
//                       height: 50,
//                       color: Colors.grey.shade200,
//                       child: const Icon(Icons.image_not_supported, size: 25),
//                     ),
//                   ),
//                 ),
//                 title: Text(item['name']),
//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(item['description'], maxLines: 1, overflow: TextOverflow.ellipsis),
//                     Text("Price: ₹${item['price']} | Qty: ${item['quantity']}"),
//                   ],
//                 ),
//                 trailing: Text("₹${itemAmount.toStringAsFixed(2)}"),
//               ),
//             );
//           }).toList(),
//           if (subItems.isEmpty)
//             const Padding(
//               padding: EdgeInsets.symmetric(vertical: 20),
//               child: Text("No items in this order.", style: TextStyle(color: Colors.grey)),
//             ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.green.shade50,
//       appBar: AppBar(
//         backgroundColor: Colors.green.shade700,
//         title: const Text("📦 My Orders"),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : orders.isEmpty
//           ? Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.grey),
//             const SizedBox(height: 16),
//             const Text("No orders yet", style: TextStyle(fontSize: 18)),
//             const SizedBox(height: 8),
//             ElevatedButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("Continue Shopping"),
//             ),
//           ],
//         ),
//       )
//           : ListView.builder(
//         padding: const EdgeInsets.all(12),
//         itemCount: orders.length,
//         itemBuilder: (context, index) {
//           final order = orders[index];
//           final orderId = order['order_id'].toString();
//           final isExpanded = orderDetails.containsKey(orderId);
//
//           return Card(
//             elevation: 4,
//             margin: const EdgeInsets.symmetric(vertical: 6),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: ExpansionTile(
//               leading: CircleAvatar(
//                 backgroundColor: Colors.green.shade100,
//                 child: Text("#${order['order_id']}"),
//               ),
//               title: Text("Order #${order['order_id']}"),
//               subtitle: Text("₹${order['totalprice'].toStringAsFixed(2)} • ${order['item_count']} items"),
//               trailing: Chip(
//                 label: Text(order['status']),
//                 backgroundColor: _getStatusColor(order['status']),
//               ),
//               onExpansionChanged: (expanded) {
//                 if (expanded && !isExpanded) {
//                   fetchOrderDetails(orderId);
//                 }
//               },
//               children: [
//                 // Summary as header (optional, can remove if not needed)
//                 _buildOrderSummary(order),
//                 // Details (loaded dynamically)
//                 _buildOrderDetails(orderId),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }



// after rate button
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'product_rating_page.dart';

class MyOrdersPage extends StatefulWidget {
  const MyOrdersPage({Key? key}) : super(key: key);

  @override
  State<MyOrdersPage> createState() => _MyOrdersPageState();
}

class _MyOrdersPageState extends State<MyOrdersPage> {
  List<dynamic> orders = [];
  Map<String, dynamic> orderDetails = {};
  String? lid;
  String? baseUrl;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadPrefsAndFetchOrders();
  }

  Future<void> _loadPrefsAndFetchOrders() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000";
    lid = sh.getString('lid');
    await fetchOrders();
  }

  Future<void> fetchOrders() async {
    try {
      var url = Uri.parse("$baseUrl/myapp/user_list_orders/");
      var response = await http.post(url, body: {'lid': lid ?? ''});

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['status'] == 'ok') {
          setState(() {
            orders = jsonData['orders'];
            loading = false;
          });
        }
      }
    } catch (e) {
      setState(() => loading = false);
    }
  }

  Future<void> fetchOrderDetails(String orderId) async {
    if (orderDetails.containsKey(orderId)) return;

    try {
      var url = Uri.parse("$baseUrl/myapp/user_order_details/");
      var response = await http.post(url, body: {
        'lid': lid ?? '',
        'oid': orderId,
      });

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['status'] == 'ok') {
          setState(() {
            orderDetails[orderId] = jsonData;
          });
        }
      }
    } catch (e) {}
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return Colors.green;
      case 'cart':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Widget _buildOrderSummary(dynamic order) {
    return ListTile(
      contentPadding: const EdgeInsets.all(16),
      leading: CircleAvatar(
        backgroundColor: Colors.green.shade100,
        child: Text("#${order['order_id']}"),
      ),
      title: Text("Order #${order['order_id']}"),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Date: ${order['date']}"),
          Text(
              "${order['item_count']} items • ₹${order['totalprice'].toStringAsFixed(2)}"),
        ],
      ),
      trailing: Chip(
        label: Text(order['status']),
        backgroundColor: _getStatusColor(order['status']),
      ),
    );
  }

  Widget _buildOrderDetails(String orderId) {
    final details = orderDetails[orderId];
    if (details == null) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final orderData = details['order'];
    final subItems = details['sub_items'];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...subItems.map<Widget>((item) {
            double itemAmount =
                double.tryParse(item['amount'].toString()) ?? 0.0;

            return Card(
              elevation: 1,
              margin: const EdgeInsets.only(bottom: 8),
              child: Column(
                children: [
                  ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "${baseUrl ?? ''}${item['photo']}",
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Container(
                              width: 50,
                              height: 50,
                              color: Colors.grey.shade200,
                              child: const Icon(Icons.image_not_supported),
                            ),
                      ),
                    ),
                    title: Text(item['name']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['description'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        Text(
                            "Price: ₹${item['price']} | Qty: ${item['quantity']}"),
                      ],
                    ),
                    trailing:
                    Text("₹${itemAmount.toStringAsFixed(2)}"),
                  ),

                  /// ⭐ RATE BUTTON — ONLY LOGIC ADDED
                  if (orderData['status']
                      .toString()
                      .toLowerCase() ==
                      'paid')
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                            ),
                            onPressed: () async {
                              SharedPreferences sh =
                              await SharedPreferences.getInstance();

                              sh.setString(
                                  'order_sub_id',
                                  item["order_sub_id"].toString());
                              sh.setString(
                                  'item_id',
                                  item["item_id"].toString());

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                  const ProductRatingPage(),
                                ),
                              );
                            },
                            child:
                            const Text('Product Rating'),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text("📦 My Orders"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          final orderId = order['order_id'].toString();

          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green.shade100,
                child: Text("#${order['order_id']}"),
              ),
              title: Text("Order #${order['order_id']}"),
              subtitle: Text(
                  "₹${order['totalprice'].toStringAsFixed(2)} • ${order['item_count']} items"),
              trailing: Chip(
                label: Text(order['status']),
                backgroundColor:
                _getStatusColor(order['status']),
              ),
              onExpansionChanged: (expanded) {
                if (expanded) {
                  fetchOrderDetails(orderId);
                }
              },
              children: [
                _buildOrderSummary(order),
                _buildOrderDetails(orderId),
              ],
            ),
          );
        },
      ),
    );
  }
}
