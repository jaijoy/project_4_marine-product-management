// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:trawldoor/register.dart';
// import 'home.dart';
// import 'ip.dart';
//
// // --- (MyApp and main remain the same) ---
// void main() => runApp(MyApp());
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'TrawlDoor Login System',
//       // Using a dark theme for this design
//       theme: ThemeData(
//         primarySwatch: Colors.blueGrey,
//         brightness: Brightness.dark, // Crucial for the dark aesthetic
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//         // Customize text selection/cursor color for better look
//         textSelectionTheme: TextSelectionThemeData(
//           cursorColor: Colors.cyanAccent,
//           selectionColor: Colors.cyanAccent.withOpacity(0.3),
//         ),
//       ),
//       home: LoginPage(),
//     );
//   }
// }
// // ----------------------------------------
//
// class LoginPage extends StatefulWidget {
//   @override
//   _LoginPageState createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage> {
//   final _usernameController = TextEditingController();
//   final _passwordController = TextEditingController();
//
//   // Define the new color palette
//   static const Color primaryColor = Color(0xFF1E1E1E); // Very dark background
//   static const Color accentColor = Colors.cyanAccent; // Bright accent for focus
//   static const Color cardColor = Color(0xFF2C2C2C); // Slightly lighter card
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         // Navigate back to the IP settings page
//         Navigator.pushReplacement(context,
//             MaterialPageRoute(builder: (context) => ContractEaseIp()));
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: primaryColor, // Set the main background color
//         body: Center(
//           child: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: <Widget>[
//                 // App Logo/Icon Placeholder
//                 Icon(
//                   Icons.assignment_turned_in_outlined, // Contract related icon
//                   color: accentColor,
//                   size: 80,
//                 ),
//                 SizedBox(height: 16),
//                 // Heading
//                 Text(
//                   'TrawlDoor',
//                   style: TextStyle(
//                     fontSize: 36,
//                     fontWeight: FontWeight.w300, // Thinner font weight
//                     color: Colors.white,
//                     letterSpacing: 4.0,
//                   ),
//                 ),
//                 SizedBox(height: 60),
//
//                 // Login Card/Container
//                 Container(
//                   padding: EdgeInsets.all(30.0),
//                   decoration: BoxDecoration(
//                     color: cardColor,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.5),
//                         blurRadius: 20,
//                         offset: Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: <Widget>[
//                       Text(
//                         'Secure Access',
//                         style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       SizedBox(height: 30),
//
//                       // Username TextField
//                       _buildTextField(
//                         controller: _usernameController,
//                         label: 'Username',
//                         icon: Icons.person_outline,
//                       ),
//                       SizedBox(height: 25),
//
//                       // Password TextField
//                       _buildTextField(
//                         controller: _passwordController,
//                         label: 'Password',
//                         icon: Icons.lock_outline,
//                         isPassword: true,
//                       ),
//                       SizedBox(height: 40),
//
//                       // Login Button
//                       SizedBox(
//                         width: double.infinity, // Make button stretch
//                         child: ElevatedButton(
//                           onPressed: () {
//                             senddata();
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: accentColor, // Use the bright accent
//                             foregroundColor: primaryColor, // Dark text on bright background
//                             padding: EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             textStyle: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             elevation: 5,
//                           ),
//                           child: Text('LOG IN'),
//                         ),
//                       ),
//
//                       SizedBox(height: 30),
//
//                       // Registration link
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text(
//                             "Don't have an account?",
//                             style: TextStyle(color: Colors.grey[400]),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => regapp()),
//                               );
//                             },
//                             child: Text(
//                               'Register now',
//                               style: TextStyle(
//                                 color: accentColor,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Custom Widget for the TextFields to keep the design DRY
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     bool isPassword = false,
//   }) {
//     return TextField(
//       controller: controller,
//       obscureText: isPassword,
//       style: TextStyle(color: Colors.white), // Input text color
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: TextStyle(color: Colors.grey[500]), // Label color
//         prefixIcon: Icon(icon, color: accentColor), // Icon color
//         filled: true,
//         fillColor: primaryColor, // Dark fill color for high contrast
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Color(0xFF3A3A3A), width: 1), // Subtle border
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: accentColor, width: 2), // Highlight border
//         ),
//       ),
//     );
//   }
//
//   // The senddata function remains the same as its logic is backend related
//   void senddata() async {
//     String username = _usernameController.text;
//     String password = _passwordController.text;
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     final urls = Uri.parse(url + "/myapp/android_login/");
//
//     final response = await http.post(urls, body: {
//       'username': username,
//       'password': password,
//     });
//
//     if (response.statusCode == 200) {
//       String status = jsonDecode(response.body)['status'];
//       print(status + "oooooooooooooooooooooo");
//       if (status == 'ok') {
//         Fluttertoast.showToast(msg: 'Login Success', backgroundColor: accentColor, textColor: primaryColor);
//
//         String type = jsonDecode(response.body)['type'];
//         String lid = jsonDecode(response.body)['lid'].toString();
//
//         sh.setString("lid", lid);
//         sh.setString("name", jsonDecode(response.body)['name']);
//         sh.setString("email", jsonDecode(response.body)['email']);
//         sh.setString("photo", jsonDecode(response.body)['photo']);
//
//         if (type == 'Customer') {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => HomePage()),
//           );
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Invalid Credentials', backgroundColor: Colors.redAccent, textColor: Colors.white);
//       }
//     } else {
//       Fluttertoast.showToast(msg: 'Network Error', backgroundColor: Colors.redAccent, textColor: Colors.white);
//     }
//   }
// }
//
//
//
// // def android_login(request):
// // username = request.POST['username']
// // password = request.POST['password']
// // print(request.POST,'data-----')
// // user = authenticate(request, username=username, password=password)
// // if user is not None:
// // if user.groups.filter(name="Customer").exists():
// // free=user_Tbl.objects.get(LOGIN_id=user.id)
// // # if free.status == 'Approved':
// // print("customers")
// // return JsonResponse({'status':'ok',
// // 'lid':str(user.id),
// // 'name': free.name,
// // 'email': free.email,
// // 'photo':free.photo.url,
// // 'type':'Customer'})
// //
// // # else:
// // #     return JsonResponse({'status': 'Not ok', })
// //
// //
// // else:
// // return JsonResponse({'status': 'Not ok', })
//
//
// // import 'dart:convert';
// //
// // import 'package:contractease_project/DeliveryboyHomePage.dart';
// // import 'package:contractease_project/home.dart';
// // import 'package:contractease_project/register.dart';
// // import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart' as http;
// //
// // import 'ip.dart';
// //
// //
// //
// // void main() => runApp(MyApp());
// //
// // class MyApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'ContractEase Login System',
// //       theme: ThemeData(
// //         primarySwatch: Colors.teal,
// //         visualDensity: VisualDensity.adaptivePlatformDensity,
// //       ),
// //       home: LoginPage(),
// //     );
// //   }
// // }
// //
// // class LoginPage extends StatefulWidget {
// //   @override
// //   _LoginPageState createState() => _LoginPageState();
// // }
// //
// // class _LoginPageState extends State<LoginPage> {
// //   final _usernameController = TextEditingController();
// //   final _passwordController = TextEditingController();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return WillPopScope(
// //       onWillPop: () async {
// //         Navigator.push(context,
// //             MaterialPageRoute(builder: (context) => ContractEaseIp(),));
// //         return false;
// //       },
// //       child: Scaffold(
// //         body: Container(
// //           decoration: BoxDecoration(
// //             gradient: LinearGradient(
// //               colors: [Colors.teal[200]!, Colors.teal[400]!],
// //               begin: Alignment.topLeft,
// //               end: Alignment.bottomRight,
// //             ),
// //           ),
// //           child: Center(
// //             child: SingleChildScrollView(
// //               padding: EdgeInsets.all(20.0),
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: <Widget>[
// //                   // Smart Cafe Heading
// //                   Padding(
// //                     padding: const EdgeInsets.only(bottom: 50.0),
// //                     child: Text(
// //                       'ContractEase',
// //                       style: TextStyle(
// //                         fontSize: 42,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.white,
// //                         letterSpacing: 2.0,
// //                         shadows: [
// //                           Shadow(
// //                             blurRadius: 5.0,
// //                             color: Colors.black45,
// //                             offset: Offset(2.0, 2.0),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ),
// //                   Container(
// //                     padding: EdgeInsets.all(30.0),
// //                     decoration: BoxDecoration(
// //                       color: Colors.white,
// //                       borderRadius: BorderRadius.circular(25),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.black12,
// //                           blurRadius: 15,
// //                           offset: Offset(0, 5),
// //                         ),
// //                       ],
// //                     ),
// //                     child: Column(
// //                       children: <Widget>[
// //                         CircleAvatar(
// //                           radius: 50,
// //                           backgroundColor: Colors.teal[100],
// //                           child: Icon(
// //                             Icons.lock_outline,
// //                             color: Colors.teal,
// //                             size: 60,
// //                           ),
// //                         ),
// //                         SizedBox(height: 20),
// //                         Text(
// //                           'Login',
// //                           style: TextStyle(
// //                             fontSize: 28,
// //                             fontWeight: FontWeight.bold,
// //                             color: Colors.teal[800],
// //                           ),
// //                         ),
// //                         SizedBox(height: 20),
// //                         TextField(
// //                           controller: _usernameController,
// //                           decoration: InputDecoration(
// //                             labelText: 'Username',
// //                             prefixIcon: Icon(Icons.person, color: Colors.teal),
// //                             filled: true,
// //                             fillColor: Colors.teal[50],
// //                             enabledBorder: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(20),
// //                               borderSide: BorderSide(color: Colors.teal[200]!),
// //                             ),
// //                             focusedBorder: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(20),
// //                               borderSide: BorderSide(color: Colors.teal[400]!),
// //                             ),
// //                           ),
// //                         ),
// //                         SizedBox(height: 20),
// //                         TextField(
// //                           controller: _passwordController,
// //                           obscureText: true,
// //                           decoration: InputDecoration(
// //                             labelText: 'Password',
// //                             prefixIcon: Icon(Icons.lock, color: Colors.teal),
// //                             filled: true,
// //                             fillColor: Colors.teal[50],
// //                             enabledBorder: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(20),
// //                               borderSide: BorderSide(color: Colors.teal[200]!),
// //                             ),
// //                             focusedBorder: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(20),
// //                               borderSide: BorderSide(color: Colors.teal[400]!),
// //                             ),
// //                           ),
// //                         ),
// //                         SizedBox(height: 24),
// //                         ElevatedButton(
// //                           onPressed: () {
// //                             senddata();
// //                           },
// //                           style: ElevatedButton.styleFrom(
// //                             primary: Colors.teal[600], // Button color
// //                             padding: EdgeInsets.symmetric(
// //                                 horizontal: 50, vertical: 15),
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(20),
// //                             ),
// //                             textStyle: TextStyle(fontSize: 18),
// //                           ),
// //                           child: Text('Login'),
// //                         ),
// //                         SizedBox(height: 20),
// //                         // Registration link
// //                         Row(
// //                           mainAxisAlignment: MainAxisAlignment.center,
// //                           children: [
// //                             Text("Don't have an account?"),
// //                             TextButton(
// //                               onPressed: () {
// //                                 Navigator.push(
// //                                   context,
// //                                   MaterialPageRoute(
// //                                       builder: (context) => regapp()),
// //                                   // SignUpForm
// //                                 );
// //                               },
// //                               child: Text('Register here'),
// //                             ),
// //                           ],
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   void senddata() async {
// //     String username = _usernameController.text;
// //     String password = _passwordController.text;
// //
// //     SharedPreferences sh = await SharedPreferences.getInstance();
// //     String url = sh.getString('url').toString();
// //     final urls = Uri.parse(url + "/myapp/android_login/");
// //
// //     final response = await http.post(urls, body: {
// //       'username': username,
// //       'password': password,
// //     });
// //
// //     if (response.statusCode == 200) {
// //       String status = jsonDecode(response.body)['status'];
// //       print(status+"ooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo");
// //       if (status == 'ok') {
// //         Fluttertoast.showToast(msg: 'Success');
// //
// //         String type = jsonDecode(response.body)['type'];
// //
// //         String lid = jsonDecode(response.body)['lid'].toString();
// //
// //         sh.setString("lid", lid);
// //         sh.setString("name", jsonDecode(response.body)['name']);
// //         sh.setString("email", jsonDecode(response.body)['email']);
// //         sh.setString("photo", jsonDecode(response.body)['photo']);
// //
// //         if (type == 'User') {
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(builder: (context) => HomePage()),
// //           );
// //         } else if (type == 'Deliveryboy') {
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(builder: (context) => DeliveryBoyHomePage()),
// //           );
// //         }
// //       } else {
// //         Fluttertoast.showToast(msg: 'No User Found');
// //       }
// //     } else {
// //       Fluttertoast.showToast(msg: 'Network Error');
// //     }
// //   }
// // }
// //
// //

//
//
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:trawldoor/register.dart';
// import 'home.dart';
// import 'ip.dart';
//
// // --- (MyApp and main remain the same) ---
// void main() => runApp(MyApp());
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'TrawlDoor Login System',
//       // Updated to green theme
//       theme: ThemeData(
//         primarySwatch: Colors.green,
//         brightness: Brightness.dark,
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//         // Customize text selection/cursor color for better look
//         textSelectionTheme: TextSelectionThemeData(
//           cursorColor: Colors.green.shade700,
//           selectionColor: Colors.green.shade700.withOpacity(0.3),
//         ),
//       ),
//       home: LoginPage(),
//     );
//   }
// }
// // ----------------------------------------
//
// class LoginPage extends StatefulWidget {
//   @override
//   _LoginPageState createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage> {
//   final _usernameController = TextEditingController();
//   final _passwordController = TextEditingController();
//
//   // Updated to green color palette
//   static const Color primaryColor = Color(0xFF1E1E1E); // Very dark background
//   static const Color accentColor = Colors.green; // Green accent
//   static const Color cardColor = Color(0xFF2C2C2C); // Slightly lighter card
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         // Navigate back to the IP settings page
//         Navigator.pushReplacement(context,
//             MaterialPageRoute(builder: (context) => ContractEaseIp()));
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: primaryColor, // Set the main background color
//         body: Center(
//           child: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: <Widget>[
//                 // Marine Industry Icon - Changed to anchor/fishing related
//                 Icon(
//                   Icons.anchor, // Marine/nautical icon
//                   color: accentColor,
//                   size: 80,
//                 ),
//                 SizedBox(height: 16),
//                 // Heading
//                 Text(
//                   'TrawlDoor',
//                   style: TextStyle(
//                     fontSize: 36,
//                     fontWeight: FontWeight.w300, // Thinner font weight
//                     color: Colors.white,
//                     letterSpacing: 4.0,
//                   ),
//                 ),
//                 SizedBox(height: 60),
//
//                 // Login Card/Container
//                 Container(
//                   padding: EdgeInsets.all(30.0),
//                   decoration: BoxDecoration(
//                     color: cardColor,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.5),
//                         blurRadius: 20,
//                         offset: Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: <Widget>[
//                       Text(
//                         'Secure Access',
//                         style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       SizedBox(height: 30),
//
//                       // Username TextField
//                       _buildTextField(
//                         controller: _usernameController,
//                         label: 'Username',
//                         icon: Icons.person_outline,
//                       ),
//                       SizedBox(height: 25),
//
//                       // Password TextField
//                       _buildTextField(
//                         controller: _passwordController,
//                         label: 'Password',
//                         icon: Icons.lock_outline,
//                         isPassword: true,
//                       ),
//                       SizedBox(height: 40),
//
//                       // Login Button
//                       SizedBox(
//                         width: double.infinity, // Make button stretch
//                         child: ElevatedButton(
//                           onPressed: () {
//                             senddata();
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: accentColor, // Green shade 700
//                             foregroundColor: Colors.white, // White text
//                             padding: EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             textStyle: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             elevation: 5,
//                           ),
//                           child: Text('LOG IN'),
//                         ),
//                       ),
//
//                       SizedBox(height: 30),
//
//                       // Registration link
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text(
//                             "Don't have an account?",
//                             style: TextStyle(color: Colors.grey[400]),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => regapp()),
//                               );
//                             },
//                             child: Text(
//                               'Register now',
//                               style: TextStyle(
//                                 color: accentColor,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Custom Widget for the TextFields to keep the design DRY
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     bool isPassword = false,
//   }) {
//     return TextField(
//       controller: controller,
//       obscureText: isPassword,
//       style: TextStyle(color: Colors.white), // Input text color
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: TextStyle(color: Colors.grey[500]), // Label color
//         prefixIcon: Icon(icon, color: accentColor), // Icon color
//         filled: true,
//         fillColor: primaryColor, // Dark fill color for high contrast
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Color(0xFF3A3A3A), width: 1), // Subtle border
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: accentColor, width: 2), // Highlight border
//         ),
//       ),
//     );
//   }
//
//   // The senddata function remains the same as its logic is backend related
//   void senddata() async {
//     String username = _usernameController.text;
//     String password = _passwordController.text;
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     final urls = Uri.parse(url + "/myapp/android_login/");
//
//     final response = await http.post(urls, body: {
//       'username': username,
//       'password': password,
//     });
//
//     if (response.statusCode == 200) {
//       String status = jsonDecode(response.body)['status'];
//       print(status + "oooooooooooooooooooooo");
//       if (status == 'ok') {
//         Fluttertoast.showToast(msg: 'Login Success', backgroundColor: accentColor, textColor: Colors.white);
//
//         String type = jsonDecode(response.body)['type'];
//         String lid = jsonDecode(response.body)['lid'].toString();
//
//         sh.setString("lid", lid);
//         sh.setString("name", jsonDecode(response.body)['name']);
//         sh.setString("email", jsonDecode(response.body)['email']);
//         sh.setString("photo", jsonDecode(response.body)['photo']);
//
//         if (type == 'Customer') {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => HomePage()),
//           );
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Invalid Credentials', backgroundColor: Colors.redAccent, textColor: Colors.white);
//       }
//     } else {
//       Fluttertoast.showToast(msg: 'Network Error', backgroundColor: Colors.redAccent, textColor: Colors.white);
//     }
//   }
// }








import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:trawldoor/register.dart';
import 'home.dart';
import 'ip.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TrawlDoor Login System',
      theme: ThemeData(
        primarySwatch: Colors.green,
        brightness: Brightness.dark,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: Colors.green.shade700,
          selectionColor: Colors.green.shade700.withOpacity(0.3),
        ),
      ),
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  // 👁️ Password visibility controller
  bool _isPasswordHidden = true;

  static const Color primaryColor = Color(0xFF1E1E1E);
  static const Color accentColor = Colors.green;
  static const Color cardColor = Color(0xFF2C2C2C);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ContractEaseIp()),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: primaryColor,
        body: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  Icons.anchor,
                  color: accentColor,
                  size: 80,
                ),
                SizedBox(height: 16),
                Text(
                  'TrawlDoor',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                    letterSpacing: 4.0,
                  ),
                ),
                SizedBox(height: 60),

                Container(
                  padding: EdgeInsets.all(30.0),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: <Widget>[
                      Text(
                        'Secure Access',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 30),

                      _buildTextField(
                        controller: _usernameController,
                        label: 'Username',
                        icon: Icons.person_outline,
                      ),
                      SizedBox(height: 25),

                      // 🔒 Password field with eye icon
                      _buildTextField(
                        controller: _passwordController,
                        label: 'Password',
                        icon: Icons.lock_outline,
                        isPassword: true,
                      ),
                      SizedBox(height: 40),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: senddata,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: accentColor,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            textStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          child: Text('LOG IN'),
                        ),
                      ),

                      SizedBox(height: 30),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(color: Colors.grey[400]),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => regapp()),
                              );
                            },
                            child: Text(
                              'Register now',
                              style: TextStyle(
                                color: accentColor,
                                fontWeight: FontWeight.bold,
                              ),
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
      ),
    );
  }

  // 🔁 Reusable TextField with eye support
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? _isPasswordHidden : false,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey[500]),
        prefixIcon: Icon(icon, color: accentColor),

        // 👁️ Eye toggle
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(
            _isPasswordHidden
                ? Icons.visibility_off
                : Icons.visibility,
            color: Colors.grey[400],
          ),
          onPressed: () {
            setState(() {
              _isPasswordHidden = !_isPasswordHidden;
            });
          },
        )
            : null,

        filled: true,
        fillColor: primaryColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xFF3A3A3A), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: accentColor, width: 2),
        ),
      ),
    );
  }

  // 🔐 Login logic
  void senddata() async {
    String username = _usernameController.text;
    String password = _passwordController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    final urls = Uri.parse(url + "/myapp/android_login/");

    final response = await http.post(urls, body: {
      'username': username,
      'password': password,
    });

    if (response.statusCode == 200) {
      String status = jsonDecode(response.body)['status'];

      if (status == 'ok') {
        Fluttertoast.showToast(
          msg: 'Login Success',
          backgroundColor: accentColor,
          textColor: Colors.white,
        );

        String type = jsonDecode(response.body)['type'];
        String lid = jsonDecode(response.body)['lid'].toString();

        sh.setString("lid", lid);
        sh.setString("name", jsonDecode(response.body)['name']);
        sh.setString("email", jsonDecode(response.body)['email']);
        sh.setString("photo", jsonDecode(response.body)['photo']);

        if (type == 'Customer') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: 'Invalid Credentials',
          backgroundColor: Colors.redAccent,
          textColor: Colors.white,
        );
      }
    } else {
      Fluttertoast.showToast(
        msg: 'Network Error',
        backgroundColor: Colors.redAccent,
        textColor: Colors.white,
      );
    }
  }
}