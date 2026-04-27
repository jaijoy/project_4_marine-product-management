// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home.dart';
// import 'loginn.dart';
//
//
// class ChangePasswordCustomer extends StatefulWidget {
//   const ChangePasswordCustomer({super.key});
//
//   @override
//   _ChangePasswordCustomerState createState() => _ChangePasswordCustomerState();
// }
//
// class _ChangePasswordCustomerState extends State<ChangePasswordCustomer> {
//   final _oldController = TextEditingController();
//   final _newController = TextEditingController();
//   final _confirmController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//   bool _isLoading = false;
//
//   void navigateToHome() {
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => HomePage()),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         navigateToHome();
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('Change Password'),
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back),
//             onPressed: navigateToHome,
//           ),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Form(
//             key: _formKey,
//             child: ListView(
//               children: [
//                 TextFormField(
//                   controller: _oldController,
//                   obscureText: true,
//                   decoration: const InputDecoration(labelText: 'Old Password'),
//                   validator: (value) =>
//                   value!.isEmpty ? 'Enter old password' : null,
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   controller: _newController,
//                   obscureText: true,
//                   decoration: const InputDecoration(labelText: 'New Password'),
//                   validator: (value) {
//                     if (value!.isEmpty) return 'Enter new password';
//                     if (value.length < 6) return 'Minimum 6 characters';
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   controller: _confirmController,
//                   obscureText: true,
//                   decoration:
//                   const InputDecoration(labelText: 'Confirm Password'),
//                   validator: (value) {
//                     if (value!.isEmpty) return 'Confirm your password';
//                     if (value != _newController.text)
//                       return 'Passwords do not match';
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 24),
//                 ElevatedButton(
//                   onPressed: _isLoading
//                       ? null
//                       : () {
//                     if (_formKey.currentState!.validate()) {
//                       sendData();
//                     }
//                   },
//                   child: _isLoading
//                       ? const CircularProgressIndicator(
//                     color: Colors.white,
//                   )
//                       : const Text('Change Password'),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void sendData() async {
//     setState(() => _isLoading = true);
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String url = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//
//       final response = await http.post(
//         Uri.parse('$url/myapp/android_change_password/'),
//         body: {
//           'oldpassword': _oldController.text,
//           'newpassword': _newController.text,
//           'confirmpassword': _confirmController.text,
//           'lid': lid,
//         },
//       );
//
//       if (response.statusCode == 200) {
//         var data = json.decode(response.body);
//         if (data['success'] == true) {
//           Fluttertoast.showToast(
//             msg: "Password changed successfully!",
//             backgroundColor: Colors.green,
//             textColor: Colors.white,
//           );
//           Navigator.pushAndRemoveUntil(
//             context,
//             MaterialPageRoute(builder: (_) => LoginPage()),
//                 (route) => false,
//           );
//         } else {
//           Fluttertoast.showToast(msg: data['message'] ?? "Failed to change password");
//         }
//       } else {
//         Fluttertoast.showToast(msg: "Network error. Try again.");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Something went wrong!");
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }
//
//   @override
//   void dispose() {
//     _oldController.dispose();
//     _newController.dispose();
//     _confirmController.dispose();
//     super.dispose();
//   }
// }


//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home.dart';
// import 'loginn.dart';
//
// class ChangePasswordCustomer extends StatefulWidget {
//   const ChangePasswordCustomer({super.key});
//
//   @override
//   _ChangePasswordCustomerState createState() =>
//       _ChangePasswordCustomerState();
// }
//
// class _ChangePasswordCustomerState extends State<ChangePasswordCustomer> {
//   final _oldController = TextEditingController();
//   final _newController = TextEditingController();
//   final _confirmController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//   bool _isLoading = false;
//
//   // 🔐 Password Regex
//   final RegExp passwordRegex = RegExp(
//     r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{6,}$',
//   );
//
//   void navigateToHome() {
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => HomePage()),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         navigateToHome();
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('Change Password'),
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back),
//             onPressed: navigateToHome,
//           ),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Form(
//             key: _formKey,
//             child: ListView(
//               children: [
//
//                 // 🔑 OLD PASSWORD
//                 TextFormField(
//                   controller: _oldController,
//                   obscureText: true,
//                   decoration: const InputDecoration(
//                     labelText: 'Current Password',
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Enter current password';
//                     }
//                     return null;
//                   },
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 // 🆕 NEW PASSWORD
//                 TextFormField(
//                   controller: _newController,
//                   obscureText: true,
//                   decoration: const InputDecoration(
//                     labelText: 'New Password',
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Enter new password';
//                     }
//
//                     if (!passwordRegex.hasMatch(value)) {
//                       return 'Password must contain:\n'
//                           '• 1 uppercase letter\n'
//                           '• 1 lowercase letter\n'
//                           '• 1 number\n'
//                           '• 1 special character\n'
//                           '• Minimum 6 characters';
//                     }
//
//                     return null;
//                   },
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 // 🔁 CONFIRM PASSWORD
//                 TextFormField(
//                   controller: _confirmController,
//                   obscureText: true,
//                   decoration: const InputDecoration(
//                     labelText: 'Confirm Password',
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Confirm your password';
//                     }
//
//                     if (value != _newController.text) {
//                       return 'Passwords do not match';
//                     }
//
//                     return null;
//                   },
//                 ),
//
//                 const SizedBox(height: 24),
//
//                 // 🔘 BUTTON
//                 ElevatedButton(
//                   onPressed: _isLoading
//                       ? null
//                       : () {
//                     if (_formKey.currentState!.validate()) {
//                       sendData();
//                     }
//                   },
//                   child: _isLoading
//                       ? const CircularProgressIndicator(
//                     color: Colors.white,
//                   )
//                       : const Text('Change Password'),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // 📡 API CALL
//   void sendData() async {
//     setState(() => _isLoading = true);
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String url = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//
//       final response = await http.post(
//         Uri.parse('$url/myapp/android_change_password/'),
//         body: {
//           'oldpassword': _oldController.text,
//           'newpassword': _newController.text,
//           'confirmpassword': _confirmController.text,
//           'lid': lid,
//         },
//       );
//
//       if (response.statusCode == 200) {
//         var data = json.decode(response.body);
//
//         if (data['success'] == true) {
//           Fluttertoast.showToast(
//             msg: "Password changed successfully!",
//             backgroundColor: Colors.green,
//             textColor: Colors.white,
//           );
//
//           Navigator.pushAndRemoveUntil(
//             context,
//             MaterialPageRoute(builder: (_) => LoginPage()),
//                 (route) => false,
//           );
//         } else {
//           Fluttertoast.showToast(
//             msg: data['message'] ?? "Failed to change password",
//           );
//         }
//       } else {
//         Fluttertoast.showToast(msg: "Network error. Try again.");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Something went wrong!");
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }
//
//   @override
//   void dispose() {
//     _oldController.dispose();
//     _newController.dispose();
//     _confirmController.dispose();
//     super.dispose();
//   }
// }
//


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home.dart';
import 'loginn.dart';

class ChangePasswordCustomer extends StatefulWidget {
  const ChangePasswordCustomer({super.key});

  @override
  _ChangePasswordCustomerState createState() => _ChangePasswordCustomerState();
}

class _ChangePasswordCustomerState extends State<ChangePasswordCustomer> {
  final _oldController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  bool _isOldPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // 🔐 Password Regex
  final RegExp passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{6,}$',
  );

  void navigateToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        navigateToHome();
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.green.shade700,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: navigateToHome,
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.lock, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              const Text(
                "Change Password",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.green.shade700, Colors.green.shade500],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(
                            Icons.security,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Password Security",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Choose a strong password",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Form Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Enter your credentials",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // 🔑 OLD PASSWORD
                        _buildPasswordField(
                          controller: _oldController,
                          label: "Current Password",
                          icon: Icons.lock_outline,
                          isVisible: _isOldPasswordVisible,
                          onVisibilityToggle: () {
                            setState(() => _isOldPasswordVisible = !_isOldPasswordVisible);
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Current password is required';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        // 🆕 NEW PASSWORD
                        _buildPasswordField(
                          controller: _newController,
                          label: "New Password",
                          icon: Icons.fingerprint,
                          isVisible: _isNewPasswordVisible,
                          onVisibilityToggle: () {
                            setState(() => _isNewPasswordVisible = !_isNewPasswordVisible);
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'New password is required';
                            }
                            if (!passwordRegex.hasMatch(value)) {
                              return 'Password must contain uppercase, lowercase, number & special character';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        // 🔁 CONFIRM PASSWORD
                        _buildPasswordField(
                          controller: _confirmController,
                          label: "Confirm Password",
                          icon: Icons.check_circle_outline,
                          isVisible: _isConfirmPasswordVisible,
                          onVisibilityToggle: () {
                            setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible);
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != _newController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Password Requirements Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info_outline, color: Colors.blue.shade700, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              "Password Requirements",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildRequirementItem(
                          "Minimum 6 characters",
                          _newController.text.length >= 6,
                        ),
                        _buildRequirementItem(
                          "At least 1 uppercase letter (A-Z)",
                          _newController.text.contains(RegExp(r'[A-Z]')),
                        ),
                        _buildRequirementItem(
                          "At least 1 lowercase letter (a-z)",
                          _newController.text.contains(RegExp(r'[a-z]')),
                        ),
                        _buildRequirementItem(
                          "At least 1 number (0-9)",
                          _newController.text.contains(RegExp(r'[0-9]')),
                        ),
                        _buildRequirementItem(
                          "At least 1 special character (@\$!%*?&)",
                          _newController.text.contains(RegExp(r'[@$!%*?&]')),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _isLoading
                              ? null
                              : () {
                            if (_formKey.currentState!.validate()) {
                              sendData();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade700,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 5,
                            shadowColor: Colors.green.withOpacity(0.3),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                              : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.save, size: 18),
                              SizedBox(width: 8),
                              Text(
                                "UPDATE ",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _isLoading ? null : navigateToHome,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.grey.shade700,
                            side: BorderSide(color: Colors.grey.shade400),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.cancel, size: 18),
                              SizedBox(width: 8),
                              Text(
                                "CANCEL",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isVisible,
    required VoidCallback onVisibilityToggle,
    required String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: !isVisible,
      style: const TextStyle(color: Colors.black87, fontSize: 15),
      validator: validator,
      onChanged: (value) {
        setState(() {}); // Trigger rebuild for requirement checks
      },
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        prefixIcon: Icon(icon, color: Colors.green.shade700, size: 22),
        suffixIcon: IconButton(
          icon: Icon(
            isVisible ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey.shade600,
            size: 22,
          ),
          onPressed: onVisibilityToggle,
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.green.shade700!, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Widget _buildRequirementItem(String text, bool isMet) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            isMet ? Icons.check_circle : Icons.cancel,
            size: 16,
            color: isMet ? Colors.green.shade700 : Colors.red.shade700,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: isMet ? Colors.green.shade700 : Colors.grey.shade700,
                decoration: isMet ? TextDecoration.lineThrough : null,
                decorationColor: Colors.green.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 📡 API CALL
  void sendData() async {
    setState(() => _isLoading = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';

      final response = await http.post(
        Uri.parse('$url/myapp/android_change_password/'),
        body: {
          'oldpassword': _oldController.text,
          'newpassword': _newController.text,
          'confirmpassword': _confirmController.text,
          'lid': lid,
        },
      );

      if (response.statusCode == 200) {
        var data = json.decode(response.body);

        if (data['success'] == true) {
          Fluttertoast.showToast(
            msg: "✅ Password changed successfully!",
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );

          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => LoginPage()),
                (route) => false,
          );
        } else {
          Fluttertoast.showToast(
            msg: data['message'] ?? "Failed to change password",
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: "Network error. Try again.",
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Something went wrong!",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _oldController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }
}