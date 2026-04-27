// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:rg_farmers/user/userhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// void main() {
//   runApp(PaymentScreen());
// }
//
// class PaymentScreen extends StatefulWidget {
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }
//
//
// class PaymentScreen1 extends StatefulWidget {
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }
//
// class _PaymentScreenState extends State<PaymentScreen> {
//   late Razorpay _razorpay;
//   TextEditingController _amountController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize Razorpay
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//   }
//
//   @override
//   void dispose() {
//     // Dispose Razorpay when the widget is disposed
//     _razorpay.clear();
//     super.dispose();
//   }
//
//   void _handlePaymentSuccess(PaymentSuccessResponse response) {
//     print("Payment Success: ${response.paymentId}");
//     // Handle success scenario here
//   }
//
//   void _handlePaymentError(PaymentFailureResponse response) {
//     print("Payment Error: ${response.message}");
//     // Handle error scenario here
//   }
//
//   void _handleExternalWallet(ExternalWalletResponse response) {
//     print("External Wallet: ${response.walletName}");
//     // Handle external wallet scenario here
//   }
//
//   void _openCheckout() {
//     try {
//       int amount = int.parse(_amountController.text) * 100; // Amount in paise
//       var options = {
//         'key': 'rzp_test_edrzdb8Gbx5U5M',
//         'amount': amount,
//         'name': 'Flutter Razorpay Demo',
//         'description': 'Test Payment',
//         'prefill': {'contact': '8136841963', 'email': 'akhilaregional@gmail.com'},
//         'external': {
//           'wallets': ['paytm'] // Add the wallets you want to support
//         }
//       };
//
//       _razorpay.open(options);
//     } catch (e) {
//       print("Error in opening Razorpay: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Razorpay Demo'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             TextField(
//               controller: _amountController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Enter Amount'),
//             ),
//             SizedBox(height: 20.0),
//             ElevatedButton(
//               onPressed:() async {
//                 final sh = await SharedPreferences.getInstance();
//                 String amount = _amountController.text.toString();
//                 // String Passwd=passwordController.text.toString();
//                 String url = sh.getString("url").toString();
//                 String bid = sh.getString("bid").toString();
//                 String lid = sh.getString("lid").toString();
//                 print("okkkkkkkkkkkkkkkkk");
//                 var data = await http.post(
//                     Uri.parse(url + "sendpayment"),
//                     body: {
//                       'bid': bid,
//                       'lid': lid,
//                       'amount': amount,
//
//                     });
//                 var jasondata = json.decode(data.body);
//                 String status = jasondata['task'].toString();
//                 if (status == "ok") {
//                   Navigator.push(context,
//                       MaterialPageRoute(builder: (context) => HomePage()));
//                 }
//                 else {
//                   print("error");
//                 }
//               },
//               child: Text('Pay Now'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Razorpay',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PaymentScreen(),
    );
  }
}

class PaymentScreen extends StatefulWidget {
  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late Razorpay _razorpay;
  TextEditingController _amountController = TextEditingController();
  String amount_ = '';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadAmount();

    // Initialize Razorpay
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  Future<void> _loadAmount() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      amount_ = sh.getString("amd")?.split(".")[0] ?? "0";
    });
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    // Payment successful, now verify with your server
    setState(() {
      _isLoading = true;
    });

    try {
      final sh = await SharedPreferences.getInstance();
      String url = sh.getString("url").toString();
      String bid = sh.getString("sid").toString();
      String lid = sh.getString("lid").toString();

      // Send payment confirmation to your server
      var data = await http.post(
        Uri.parse(url + "/myapp/payment/"),
        body: {
          'sid': bid,
          'lid': lid,
          'payment_id': response.paymentId ?? '',
          'amount': amount_,
          'status': 'success'
        },
      ).timeout(const Duration(seconds: 30));

      var jsonData = json.decode(data.body);
      String status = jsonData['status'].toString();

      if (status == "ok") {
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Payment Successful! Payment'),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate to home page
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      } else {
        // Server verification failed but payment was successful
        // You might want to handle this case differently
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Payment successful but verification failed. Please contact support.'),
            backgroundColor: Colors.orange,
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      }
    } catch (e) {
      print("Error verifying payment: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Payment successful but failed to update server.'),
          backgroundColor: Colors.orange,
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment Error: ${response.message}");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Payment Failed: ${response.message ?? "Unknown error"}'),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("External Wallet: ${response.walletName}");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('External Wallet Selected: ${response.walletName}'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _openCheckout(String amt) {
    try {
      int amount = int.parse(amt) * 100; // Convert to paise

      var options = {
        'key': 'rzp_test_edrzdb8Gbx5U5M',
        'amount': amount,
        'name': 'Your App Name',
        'description': 'Payment of ₹$amt',
        'prefill': {
          'contact': '9745117935',
          'email': 'akhilaregional@gmail.com'
        },
        'external': {
          'wallets': ['paytm']
        }
      };

      _razorpay.open(options);
    } catch (e) {
      print("Error in opening Razorpay: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to open payment gateway: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Razorpay Payment',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: _isLoading
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.green.shade700),
            const SizedBox(height: 16),
            Text(
              "Processing...",
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display amount
            Card(
              elevation: 4,
              shadowColor: Colors.green.withOpacity(0.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      'Amount to Pay',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '₹$amount_',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30.0),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  elevation: 5,
                  shadowColor: Colors.green.withOpacity(0.3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {
                  if (amount_.isNotEmpty && int.parse(amount_) > 0) {
                    _openCheckout(amount_);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: const [
                            Icon(Icons.warning, color: Colors.white),
                            SizedBox(width: 8),
                            Text('Invalid amount'),
                          ],
                        ),
                        backgroundColor: Colors.red,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  }
                },
                child: Text(
                  'Pay Now: ₹$amount_',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


















//
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
//
// import 'home.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Razorpay ',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: PaymentScreen(),
//     );
//   }
// }
//
// class PaymentScreen extends StatefulWidget {
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }
//
// class _PaymentScreenState extends State<PaymentScreen> {
//   late Razorpay _razorpay;
//   TextEditingController _amountController = TextEditingController();
//   String amount_='';
//
//
//   @override
//   void initState() {
//     super.initState();
//     h();
//
//     // Initialize Razorpay
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//   }
//
//
//   Future<void> h() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       amount_ = sh.getString("amd").toString().split(".")[0];
//     });
//   }
//
//   @override
//   void dispose() {
//     // Dispose Razorpay when the widget is disposed
//     _razorpay.clear();
//     super.dispose();
//   }
//
//   void _handlePaymentSuccess(PaymentSuccessResponse response) {
//     // Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
//     // print("Payment Success: ${response.paymentId}");
//
//     // Handle success scenario here
//   }
//
//   void _handlePaymentError(PaymentFailureResponse response) {
//     print("Payment Error: ${response.message}");
//     // Handle error scenario here
//   }
//
//   void _handleExternalWallet(ExternalWalletResponse response) {
//     print("External Wallet: ${response.walletName}");
//     // Handle external wallet scenario here
//   }
//
//   void _openCheckout(String amt) {
//     try {
//       int amount = int.parse(amt) * 100; // Amount in paise
//       var options = {
//         'key': 'rzp_test_edrzdb8Gbx5U5M',
//         'amount': amount,
//         'name': 'Flutter Razorpay Demo',
//         'description': 'Test Payment',
//         'prefill': {'contact': '9745117935', 'email': 'akhilaregional@gmail.com'},
//         'external': {
//           'wallets': ['paytm'] // Add the wallets you want to support
//         }
//       };
//
//       _razorpay.open(options);
//       print(_razorpay.toString());
//       print("okkkkkkkk");
//     } catch (e) {
//       print("Error");
//       print("Error in opening Razorpay: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(backgroundColor: Colors.blue,
//         title: Text('Razorpay '),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Text(
//             //    'amount'+ amount_
//             // ),
//             // TextField(
//             //   controller: amount_,
//             //   keyboardType: TextInputType.number,
//             //   decoration: InputDecoration(labelText: 'Enter Amount'),
//             // ),
//             SizedBox(height: 20.0),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(
//                   onPressed:() async {
//                     _openCheckout(amount_);
//
//                   },
//                   child: Text('Pay Now  :'+amount_),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
