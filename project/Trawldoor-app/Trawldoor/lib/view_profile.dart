// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'change_password.dart';
// import 'edit_profile.dart';
//
// class ViewProfilePage extends StatefulWidget {
//   const ViewProfilePage({Key? key}) : super(key: key);
//
//   @override
//   State<ViewProfilePage> createState() => _ViewProfilePageState();
// }
//
// class _ViewProfilePageState extends State<ViewProfilePage> {
//   Map<String, dynamic>? profile;
//   bool loading = true;
//
//   String? baseUrl;
//   String? lid;
//
//   @override
//   void initState() {
//     super.initState();
//     loadProfile();
//   }
//
//   Future<void> loadProfile() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       baseUrl = sh.getString("url");
//       lid = sh.getString("lid");
//
//       var response = await http.post(
//         Uri.parse("$baseUrl/myapp/user_view_profile/"),
//         body: {'lid': lid},
//       );
//
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok' && jsonData['data'].isNotEmpty) {
//         setState(() {
//           profile = jsonData['data'][0];
//           loading = false;
//         });
//       } else {
//         loading = false;
//       }
//     } catch (e) {
//       loading = false;
//       print("Profile error: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Profile"),
//         backgroundColor: Colors.green,
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : profile == null
//           ? const Center(child: Text("No profile data found"))
//           : SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//
//             /// Profile Image
//             CircleAvatar(
//               radius: 55,
//               backgroundImage: profile!['photo'] != null
//                   ? NetworkImage("$baseUrl${profile!['photo']}")
//                   : null,
//               child: profile!['photo'] == null
//                   ? const Icon(Icons.person, size: 55)
//                   : null,
//             ),
//
//             const SizedBox(height: 12),
//
//             /// Name
//             Text(
//               profile!['name'].toString(),
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             profileItem(Icons.email, profile!['email']),
//             profileItem(Icons.phone, profile!['phone']),
//             profileItem(Icons.person, profile!['gender']),
//             profileItem(Icons.location_city, profile!['place']),
//             profileItem(Icons.location_on, profile!['post']),
//             profileItem(Icons.pin, profile!['pin']),
//             profileItem(Icons.map, profile!['district']),
//             profileItem(Icons.calendar_today, profile!['date']),
//
//             const SizedBox(height: 30),
//
//             /// Edit Profile Button
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () async {
//                   final updated = await Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => EditProfilePage(profile: profile!),
//                     ),
//                   );
//
//                   if (updated == true) {
//                     loadProfile(); // refresh profile
//                   }
//                 },
//                 icon: const Icon(Icons.edit),
//                 label: const Text("Edit Profile"),
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   backgroundColor: Colors.green,
//                 ),
//               ),
//             ),
//
//
//             const SizedBox(height: 15),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const ChangePasswordCustomer(),
//                     ),
//                   );
//                 },
//                 icon: const Icon(Icons.lock),
//                 label: const Text("Change Password"),
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   backgroundColor: Colors.orange,
//                 ),
//               ),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// Reusable Profile Item Widget
//   Widget profileItem(IconData icon, dynamic value) {
//     return Card(
//       elevation: 3,
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       child: ListTile(
//         leading: Icon(icon, color: Colors.green),
//         title: Text(value.toString()),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trawldoor/home.dart';
import 'package:trawldoor/wishlist.dart';
import 'package:trawldoor/view_cart.dart';
import 'package:trawldoor/view user order details.dart';
import 'package:trawldoor/view product category 1.dart';
import 'change_password.dart';
import 'edit_profile.dart';

class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({Key? key}) : super(key: key);

  @override
  State<ViewProfilePage> createState() => _ViewProfilePageState();
}

class _ViewProfilePageState extends State<ViewProfilePage> with SingleTickerProviderStateMixin {
  Map<String, dynamic>? profile;
  bool loading = true;

  String? baseUrl;
  String? imgBaseUrl;
  String? lid;
  int wishlistCount = 0;
  int cartCount = 0;

  // Animation Controller
  late AnimationController _animationController;

  // Bottom Navigation Bar Variables
  int _currentIndex = 4; // 4 = Profile/Orders

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    loadProfile();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> loadProfile() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      baseUrl = sh.getString("url");
      imgBaseUrl = sh.getString("imgurl") ?? baseUrl;
      lid = sh.getString("lid");

      var response = await http.post(
        Uri.parse("$baseUrl/myapp/user_view_profile/"),
        body: {'lid': lid},
      );

      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok' && jsonData['data'].isNotEmpty) {
        setState(() {
          profile = jsonData['data'][0];
          loading = false;
        });
        await Future.wait([
          fetchWishlistCount(),
          fetchCartCount(),
        ]);
      } else {
        setState(() => loading = false);
      }
    } catch (e) {
      setState(() => loading = false);
      print("Profile error: $e");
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

  // Handle bottom navigation tap
  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0: // Home
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
        break;
      case 1: // Categories
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProductCategoriesPage()),
        );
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
        ).then((_) => fetchCartCount());
        break;
      case 4: // Profile - already here
        break;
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
                child: const Icon(Icons.person, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              const Text(
                "My Profile",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          actions: [
            // Wishlist Icon with Badge
            Stack(
              clipBehavior: Clip.none,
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
              CircularProgressIndicator(color: Colors.green.shade700),
              const SizedBox(height: 16),
              Text(
                "Loading profile...",
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        )
            : profile == null
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.person_off,
                size: 80,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 16),
              Text(
                "No profile data found",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        )
            : SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Profile Header Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.green.shade700, Colors.green.shade500],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Profile Image with border
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.white,
                        backgroundImage: profile!['photo'] != null
                            ? NetworkImage("$imgBaseUrl${profile!['photo']}")
                            : null,
                        child: profile!['photo'] == null
                            ? Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.green.shade700,
                        )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Name
                    Text(
                      profile!['name'].toString(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Email
                    Text(
                      profile!['email'].toString(),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Profile Information Section
              Container(
                width: double.infinity,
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
                    const Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          "Personal Information",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Profile Items in Grid
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 1.5,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      children: [
                        _buildInfoCard(Icons.phone, "Phone", profile!['phone']),
                        _buildInfoCard(Icons.person, "Gender", profile!['gender']),
                        _buildInfoCard(Icons.location_city, "Place", profile!['place']),
                        _buildInfoCard(Icons.location_on, "Post", profile!['post']),
                        _buildInfoCard(Icons.pin, "PIN", profile!['pin']),
                        _buildInfoCard(Icons.map, "District", profile!['district']),
                        _buildInfoCard(Icons.calendar_today, "Joined", profile!['date']),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Action Buttons
              Row(
                children: [
                  // Edit Profile Button
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final updated = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditProfilePage(profile: profile!),
                          ),
                        );

                        if (updated == true) {
                          loadProfile();
                        }
                      },
                      icon: const Icon(Icons.edit, color: Colors.white),
                      label: const Text(
                        "Edit Profile",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Change Password Button
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ChangePasswordCustomer(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.lock, color: Colors.white),
                      label: const Text(
                        "Change Password",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Bottom Navigation Bar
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
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  /// Reusable Info Card Widget
  Widget _buildInfoCard(IconData icon, String label, dynamic value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: Colors.green.shade700),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}