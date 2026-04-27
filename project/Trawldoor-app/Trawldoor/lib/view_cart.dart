import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trawldoor/payment%20.dart';

class ViewCartPage extends StatefulWidget {
  const ViewCartPage({Key? key}) : super(key: key);

  @override
  State<ViewCartPage> createState() => _ViewCartPageState();
}

class _ViewCartPageState extends State<ViewCartPage> {
  List<dynamic> cartItems = [];
  String? lid;
  String? baseUrl;
  String? orderId;  // NEW: Store the main order ID
  bool loading = true;
  double totalPrice = 0.0;

  @override
  void initState() {
    super.initState();
    _loadPrefsAndFetchCart();
  }

  Future<void> _loadPrefsAndFetchCart() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    baseUrl = sh.getString('url') ?? "http://127.0.0.1:8000";
    lid = sh.getString('lid');
    await fetchCart();
  }

  Future<void> fetchCart() async {
    try {
      var url = Uri.parse("$baseUrl/myapp/user_view_cart/");
      var response = await http.post(url, body: {'lid': lid ?? ''});

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['status'] == 'ok') {
          setState(() {
            cartItems = jsonData['data'];
            totalPrice = double.tryParse(jsonData['totalprice'].toString()) ?? 0.0;
            orderId = jsonData['order_id']?.toString();  // NEW: Extract main order ID
            loading = false;
          });
        } else {
          setState(() => loading = false);
        }
      }
    } catch (e) {
      print("Error fetching cart: $e");
      setState(() => loading = false);
    }
  }

  Future<void> updateCartItem(int subId, int newQty) async {
    if (newQty < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ Quantity cannot be negative!")),
      );
      return;
    }
    try {
      var url = Uri.parse("$baseUrl/myapp/user_update_cart/");
      var response = await http.post(url, body: {
        'lid': lid ?? '',
        'sub_id': subId.toString(),
        'new_qty': newQty.toString(),
      });

      var data = json.decode(response.body);
      if (data['status'] == 'ok') {
        double newTotal = double.tryParse(data['totalprice'].toString()) ?? 0.0;
        setState(() {
          totalPrice = newTotal;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(newQty == 0 ? "🗑️ Item removed from cart!" : "✅ Quantity updated!"),
            backgroundColor: newQty == 0 ? Colors.red : Colors.green,
          ),
        );
        await fetchCart(); // Refresh the cart list and total
      } else if (data['status'] == 'no_stock') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("⚠️ Not enough stock to increase quantity!")),
        );
      }
    } catch (e) {
      print("Error updating cart item: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text("🛒 My Cart"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : cartItems.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            const Text("Your cart is empty", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Continue Shopping"),
            ),
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                final TextEditingController qtyController =
                TextEditingController(text: item['quantity'].toString());
                int subId = int.tryParse(item['sub_id'].toString()) ?? 0;
                double price = double.tryParse(item['price'].toString()) ?? 0.0;
                double amount = double.tryParse(item['amount'].toString()) ?? 0.0;

                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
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
                                  Text("Qty: ${item['quantity']}",
                                      style: const TextStyle(color: Colors.black87)),
                                  Text("Item Total: ₹${amount.toStringAsFixed(2)}",
                                      style: const TextStyle(
                                          fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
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
                                decoration: const InputDecoration(
                                  labelText: "Update Quantity",
                                  border: OutlineInputBorder(
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton.icon(
                              onPressed: () {
                                int? newQty = int.tryParse(qtyController.text);
                                if (newQty == null || newQty < 0) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("⚠️ Enter valid quantity >= 0")),
                                  );
                                  return;
                                }
                                int currentQty = int.tryParse(item['quantity'].toString()) ?? 0;
                                if (newQty == currentQty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("ℹ️ No change needed")),
                                  );
                                  return;
                                }
                                updateCartItem(subId, newQty);
                              },
                              icon: const Icon(Icons.update),
                              label: const Text("Update"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue.shade700,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            IconButton(
                              onPressed: () => updateCartItem(subId, 0),
                              icon: const Icon(Icons.delete_outline, color: Colors.red, size: 28),
                              tooltip: "Remove Item",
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
          // 🧮 Total display at bottom with Checkout button
          Container(
            color: Colors.green.shade100,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(
                      "₹${totalPrice.toStringAsFixed(2)}",
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: totalPrice > 0 && orderId != null  // NEW: Also check orderId exists
                        ? () async {
                      SharedPreferences sh = await SharedPreferences.getInstance();
                      // CHANGED: Pass main order_id as 'sid' instead of sub-ids
                      sh.setString('sid', orderId!);
                      sh.setString('amd', totalPrice.toString());

                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => PaymentScreen())
                      );

                      // Navigate to CheckoutPage (implement as needed)
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("🛒 Proceed to Checkout!")),
                      );
                    }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text("Proceed to Checkout", style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}