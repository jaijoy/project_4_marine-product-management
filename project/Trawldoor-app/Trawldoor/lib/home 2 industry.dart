// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;
// // import 'dart:convert';
// // import 'package:shared_preferences/shared_preferences.dart';
// //
// // import 'home 3 products.dart';
// //
// // class IndustriesPage extends StatefulWidget {
// //   final int categoryId;
// //   final String categoryName;
// //
// //   const IndustriesPage({
// //     Key? key,
// //     required this.categoryId,
// //     required this.categoryName,
// //   }) : super(key: key);
// //
// //   @override
// //   State<IndustriesPage> createState() => _IndustriesPageState();
// // }
// //
// // class _IndustriesPageState extends State<IndustriesPage> {
// //   List<dynamic> industries = [];
// //   bool isLoading = true;
// //   String baseUrl = '';
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadBaseUrlAndFetchIndustries();
// //   }
// //
// //   Future<void> _loadBaseUrlAndFetchIndustries() async {
// //     SharedPreferences sh = await SharedPreferences.getInstance();
// //     setState(() {
// //       baseUrl = sh.getString('url') ?? 'http://192.168.1.100:8000';
// //     });
// //     fetchIndustries();
// //   }
// //
// //   Future<void> fetchIndustries() async {
// //     try {
// //       var url = Uri.parse('$baseUrl/myapp/user_view_industries_by_category/');
// //       var response = await http.post(
// //         url,
// //         body: {
// //           'cid': widget.categoryId.toString(),
// //         },
// //       );
// //
// //       if (response.statusCode == 200) {
// //         var jsonResponse = json.decode(response.body);
// //         if (jsonResponse['status'] == 'ok') {
// //           setState(() {
// //             industries = jsonResponse['data'];
// //             isLoading = false;
// //           });
// //         } else {
// //           _showError('Failed to load industries');
// //         }
// //       } else {
// //         _showError('Server error: ${response.statusCode}');
// //       }
// //     } catch (e) {
// //       print('Error fetching industries: $e');
// //       _showError('Network error. Please check your connection.');
// //       setState(() {
// //         isLoading = false;
// //       });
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
// //       appBar: AppBar(
// //         title: Text(
// //           widget.categoryName,
// //           style: const TextStyle(fontSize: 18),
// //         ),
// //         backgroundColor: Colors.blue[700],
// //         elevation: 0,
// //         bottom: PreferredSize(
// //           preferredSize: const Size.fromHeight(30),
// //           child: Container(
// //             alignment: Alignment.centerLeft,
// //             padding: const EdgeInsets.only(left: 16, bottom: 8),
// //             child: Text(
// //               'Industries',
// //               style: TextStyle(
// //                 color: Colors.white.withOpacity(0.9),
// //                 fontSize: 14,
// //                 fontWeight: FontWeight.w500,
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //       body: Container(
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Color(0xFF0D47A1), Color(0xFF2196F3)],
// //             begin: Alignment.topCenter,
// //             end: Alignment.bottomCenter,
// //           ),
// //         ),
// //         child: isLoading
// //             ? const Center(
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               CircularProgressIndicator(color: Colors.white),
// //               SizedBox(height: 16),
// //               Text(
// //                 "Loading industries...",
// //                 style: TextStyle(color: Colors.white, fontSize: 16),
// //               ),
// //             ],
// //           ),
// //         )
// //             : industries.isEmpty
// //             ? Center(
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               Icon(
// //                 Icons.business_outlined,
// //                 size: 80,
// //                 color: Colors.white.withOpacity(0.5),
// //               ),
// //               const SizedBox(height: 16),
// //               Text(
// //                 "No industries available",
// //                 style: TextStyle(color: Colors.white, fontSize: 18),
// //               ),
// //               const SizedBox(height: 8),
// //               Text(
// //                 "for ${widget.categoryName}",
// //                 style: TextStyle(
// //                   color: Colors.white.withOpacity(0.7),
// //                   fontSize: 16,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         )
// //             : RefreshIndicator(
// //           onRefresh: fetchIndustries,
// //           color: Colors.blue[700],
// //           backgroundColor: Colors.white,
// //           child: ListView.builder(
// //             padding: const EdgeInsets.all(16),
// //             itemCount: industries.length,
// //             itemBuilder: (context, index) {
// //               var industry = industries[index];
// //               return Card(
// //                 elevation: 4,
// //                 margin: const EdgeInsets.only(bottom: 16),
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(12),
// //                 ),
// //                 child: InkWell(
// //                   onTap: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(
// //                         builder: (context) => ViewProductsindustrybased(
// //                           industryId: industry['id'],
// //                           categoryId: widget.categoryId,
// //                           industryName: industry['industry_name'],
// //                           categoryName: widget.categoryName,
// //                         ),
// //                       ),
// //                     );
// //                   },
// //                   borderRadius: BorderRadius.circular(12),
// //                   child: Padding(
// //                     padding: const EdgeInsets.all(16),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Row(
// //                           children: [
// //                             Expanded(
// //                               child: Text(
// //                                 industry['industry_name'],
// //                                 style: const TextStyle(
// //                                   fontSize: 18,
// //                                   fontWeight: FontWeight.bold,
// //                                 ),
// //                               ),
// //                             ),
// //                             Container(
// //                               padding: const EdgeInsets.all(8),
// //                               decoration: BoxDecoration(
// //                                 color: Colors.blue[50],
// //                                 borderRadius: BorderRadius.circular(8),
// //                               ),
// //                               child: const Icon(
// //                                 Icons.arrow_forward,
// //                                 size: 16,
// //                                 color: Colors.blue,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                         const SizedBox(height: 12),
// //                         if (industry['address'] != null && industry['address'].toString().isNotEmpty)
// //                           Padding(
// //                             padding: const EdgeInsets.only(bottom: 8),
// //                             child: Row(
// //                               crossAxisAlignment: CrossAxisAlignment.start,
// //                               children: [
// //                                 Icon(Icons.location_on,
// //                                     size: 18, color: Colors.grey[600]),
// //                                 const SizedBox(width: 8),
// //                                 Expanded(
// //                                   child: Text(
// //                                     industry['address'],
// //                                     style: TextStyle(
// //                                       color: Colors.grey[600],
// //                                       fontSize: 14,
// //                                     ),
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                         if (industry['phone'] != null && industry['phone'].toString().isNotEmpty)
// //                           Padding(
// //                             padding: const EdgeInsets.only(bottom: 8),
// //                             child: Row(
// //                               children: [
// //                                 Icon(Icons.phone,
// //                                     size: 18, color: Colors.grey[600]),
// //                                 const SizedBox(width: 8),
// //                                 Text(
// //                                   industry['phone'],
// //                                   style: TextStyle(
// //                                     color: Colors.grey[600],
// //                                     fontSize: 14,
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                         if (industry['email'] != null && industry['email'].toString().isNotEmpty)
// //                           Padding(
// //                             padding: const EdgeInsets.only(bottom: 8),
// //                             child: Row(
// //                               children: [
// //                                 Icon(Icons.email,
// //                                     size: 18, color: Colors.grey[600]),
// //                                 const SizedBox(width: 8),
// //                                 Expanded(
// //                                   child: Text(
// //                                     industry['email'],
// //                                     style: TextStyle(
// //                                       color: Colors.grey[600],
// //                                       fontSize: 14,
// //                                     ),
// //                                     maxLines: 1,
// //                                     overflow: TextOverflow.ellipsis,
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
//
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'home 3 products.dart';
//
// class IndustriesPage extends StatefulWidget {
//   final int categoryId;
//   final String categoryName;
//
//   const IndustriesPage({
//     Key? key,
//     required this.categoryId,
//     required this.categoryName,
//   }) : super(key: key);
//
//   @override
//   State<IndustriesPage> createState() => _IndustriesPageState();
// }
//
// class _IndustriesPageState extends State<IndustriesPage> with SingleTickerProviderStateMixin {
//   List<dynamic> industries = [];
//   bool isLoading = true;
//   String baseUrl = '';
//
//   // Animation Controller
//   late AnimationController _animationController;
//
//   // Search functionality
//   final TextEditingController _searchController = TextEditingController();
//   List<dynamic> _filteredIndustries = [];
//   bool _isSearching = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );
//     _loadBaseUrlAndFetchIndustries();
//     _searchController.addListener(_filterIndustries);
//   }
//
//   @override
//   void dispose() {
//     _searchController.dispose();
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   void _filterIndustries() {
//     String query = _searchController.text.toLowerCase();
//     setState(() {
//       if (query.isEmpty) {
//         _filteredIndustries = industries;
//         _isSearching = false;
//       } else {
//         _filteredIndustries = industries.where((industry) {
//           return industry['industry_name'].toLowerCase().contains(query) ||
//               (industry['address']?.toLowerCase() ?? '').contains(query);
//         }).toList();
//         _isSearching = true;
//       }
//     });
//   }
//
//   Future<void> _loadBaseUrlAndFetchIndustries() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       baseUrl = sh.getString('url') ?? 'http://192.168.1.100:8000';
//     });
//     fetchIndustries();
//   }
//
//   Future<void> fetchIndustries() async {
//     try {
//       var url = Uri.parse('$baseUrl/myapp/user_view_industries_by_category/');
//       var response = await http.post(
//         url,
//         body: {
//           'cid': widget.categoryId.toString(),
//         },
//       );
//
//       if (response.statusCode == 200) {
//         var jsonResponse = json.decode(response.body);
//         if (jsonResponse['status'] == 'ok') {
//           setState(() {
//             industries = jsonResponse['data'];
//             _filteredIndustries = industries;
//             isLoading = false;
//           });
//         } else {
//           _showError('Failed to load industries');
//         }
//       } else {
//         _showError('Server error: ${response.statusCode}');
//       }
//     } catch (e) {
//       print('Error fetching industries: $e');
//       _showError('Network error. Please check your connection.');
//       setState(() {
//         isLoading = false;
//       });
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
//   // Generate consistent gradient colors based on index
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
//   // Get icon based on industry name or index
//   IconData _getIndustryIcon(String industryName, int index) {
//     String name = industryName.toLowerCase();
//     if (name.contains('fish') || name.contains('seafood')) {
//       return Icons.set_meal;
//     } else if (name.contains('boat') || name.contains('ship')) {
//       return Icons.directions_boat;
//     } else if (name.contains('equipment') || name.contains('gear')) {
//       return Icons.build;
//     } else if (name.contains('tech') || name.contains('technology')) {
//       return Icons.computer;
//     } else if (name.contains('service')) {
//       return Icons.support_agent;
//     } else if (name.contains('transport') || name.contains('logistics')) {
//       return Icons.local_shipping;
//     } else {
//       // Return icon based on index as fallback
//       final icons = [
//         Icons.business,
//         Icons.factory,
//         Icons.store,
//         Icons.engineering,
//         Icons.agriculture,
//         Icons.water,
//       ];
//       return icons[index % icons.length];
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade50,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.green.shade700,
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               widget.categoryName,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const Text(
//               'Industries',
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.normal,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           // Search button
//           IconButton(
//             icon: const Icon(Icons.search),
//             onPressed: () {
//               // Focus search field
//               FocusScope.of(context).requestFocus(FocusNode());
//             },
//           ),
//         ],
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(1),
//           child: Container(
//             color: Colors.white.withOpacity(0.2),
//             height: 1,
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           // Search Bar
//           Padding(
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
//                   hintText: 'Search industries...',
//                   prefixIcon: Icon(Icons.search, color: Colors.green.shade700),
//                   suffixIcon: _isSearching
//                       ? IconButton(
//                     icon: const Icon(Icons.clear, color: Colors.grey),
//                     onPressed: () {
//                       _searchController.clear();
//                       setState(() {
//                         _isSearching = false;
//                         _filteredIndustries = industries;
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
//
//           // Results count
//           if (!isLoading && _filteredIndustries.isNotEmpty)
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//               child: Row(
//                 children: [
//                   Text(
//                     _isSearching
//                         ? 'Found ${_filteredIndustries.length} industries'
//                         : '${_filteredIndustries.length} industries available',
//                     style: TextStyle(
//                       color: Colors.grey.shade600,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//           // Main content
//           Expanded(
//             child: isLoading
//                 ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(color: Colors.green.shade700),
//                   const SizedBox(height: 16),
//                   Text(
//                     "Loading industries...",
//                     style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
//                   ),
//                 ],
//               ),
//             )
//                 : _filteredIndustries.isEmpty
//                 ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     _isSearching ? Icons.search_off : Icons.business_outlined,
//                     size: 80,
//                     color: Colors.grey.shade400,
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     _isSearching ? "No matching industries" : "No industries available",
//                     style: TextStyle(
//                       color: Colors.grey.shade600,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   if (_isSearching) ...[
//                     const SizedBox(height: 8),
//                     Text(
//                       "Try different keywords",
//                       style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
//                     ),
//                   ] else ...[
//                     const SizedBox(height: 8),
//                     Text(
//                       "for ${widget.categoryName}",
//                       style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
//                     ),
//                   ],
//                 ],
//               ),
//             )
//                 : RefreshIndicator(
//               onRefresh: fetchIndustries,
//               color: Colors.green.shade700,
//               backgroundColor: Colors.white,
//               child: ListView.builder(
//                 padding: const EdgeInsets.all(16),
//                 itemCount: _filteredIndustries.length,
//                 itemBuilder: (context, index) {
//                   var industry = _filteredIndustries[index];
//                   final gradient = _getGradientForIndex(index);
//                   final icon = _getIndustryIcon(industry['industry_name'], index);
//
//                   return AnimatedContainer(
//                     duration: Duration(milliseconds: 300 + (index * 50)),
//                     curve: Curves.easeOut,
//                     margin: const EdgeInsets.only(bottom: 16),
//                     child: Card(
//                       elevation: 4,
//                       shadowColor: gradient[0].withOpacity(0.3),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                       child: InkWell(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => ViewProductsindustrybased(
//                                 industryId: industry['id'],
//                                 categoryId: widget.categoryId,
//                                 industryName: industry['industry_name'],
//                                 categoryName: widget.categoryName,
//                               ),
//                             ),
//                           );
//                         },
//                         borderRadius: BorderRadius.circular(16),
//                         child: Padding(
//                           padding: const EdgeInsets.all(16),
//                           child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   // Industry Icon with gradient background
//                                   Container(
//                                     width: 60,
//                                     height: 60,
//                                     decoration: BoxDecoration(
//                                       gradient: LinearGradient(
//                                         colors: [gradient[0], gradient[1]],
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                       ),
//                                       borderRadius: BorderRadius.circular(16),
//                                       boxShadow: [
//                                         BoxShadow(
//                                           color: gradient[0].withOpacity(0.3),
//                                           blurRadius: 8,
//                                           offset: const Offset(0, 4),
//                                         ),
//                                       ],
//                                     ),
//                                     child: Icon(
//                                       icon,
//                                       color: Colors.white,
//                                       size: 30,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 16),
//                                   // Industry Name
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           industry['industry_name'],
//                                           style: const TextStyle(
//                                             fontSize: 18,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                         const SizedBox(height: 4),
//                                         Row(
//                                           children: [
//                                             Container(
//                                               padding: const EdgeInsets.symmetric(
//                                                 horizontal: 8,
//                                                 vertical: 2,
//                                               ),
//                                               decoration: BoxDecoration(
//                                                 color: Colors.green.shade50,
//                                                 borderRadius: BorderRadius.circular(12),
//                                               ),
//                                               child: Text(
//                                                 '${industry['products_count'] ?? 'Multiple'} Products',
//                                                 style: TextStyle(
//                                                   fontSize: 11,
//                                                   color: Colors.green.shade700,
//                                                   fontWeight: FontWeight.w600,
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   // Arrow button with gradient
//                                   Container(
//                                     padding: const EdgeInsets.all(8),
//                                     decoration: BoxDecoration(
//                                       gradient: LinearGradient(
//                                         colors: [gradient[0], gradient[1]],
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                       ),
//                                       borderRadius: BorderRadius.circular(12),
//                                     ),
//                                     child: const Icon(
//                                       Icons.arrow_forward,
//                                       size: 18,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//
//                               // Contact Details Section
//                               if ((industry['address'] != null && industry['address'].toString().isNotEmpty) ||
//                                   (industry['phone'] != null && industry['phone'].toString().isNotEmpty) ||
//                                   (industry['email'] != null && industry['email'].toString().isNotEmpty))
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 16),
//                                   child: Container(
//                                     padding: const EdgeInsets.all(12),
//                                     decoration: BoxDecoration(
//                                       color: Colors.grey.shade50,
//                                       borderRadius: BorderRadius.circular(12),
//                                       border: Border.all(color: Colors.grey.shade200),
//                                     ),
//                                     child: Column(
//                                       children: [
//                                         if (industry['address'] != null && industry['address'].toString().isNotEmpty)
//                                           Padding(
//                                             padding: const EdgeInsets.only(bottom: 8),
//                                             child: Row(
//                                               crossAxisAlignment: CrossAxisAlignment.start,
//                                               children: [
//                                                 Icon(
//                                                   Icons.location_on,
//                                                   size: 16,
//                                                   color: Colors.grey.shade600,
//                                                 ),
//                                                 const SizedBox(width: 8),
//                                                 Expanded(
//                                                   child: Text(
//                                                     industry['address'],
//                                                     style: TextStyle(
//                                                       color: Colors.grey.shade700,
//                                                       fontSize: 13,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         if (industry['phone'] != null && industry['phone'].toString().isNotEmpty)
//                                           Padding(
//                                             padding: const EdgeInsets.only(bottom: 8),
//                                             child: Row(
//                                               children: [
//                                                 Icon(
//                                                   Icons.phone,
//                                                   size: 16,
//                                                   color: Colors.grey.shade600,
//                                                 ),
//                                                 const SizedBox(width: 8),
//                                                 Text(
//                                                   industry['phone'],
//                                                   style: TextStyle(
//                                                     color: Colors.grey.shade700,
//                                                     fontSize: 13,
//                                                   ),
//                                                 ),
//                                                 const Spacer(),
//                                                 Container(
//                                                   padding: const EdgeInsets.symmetric(
//                                                     horizontal: 8,
//                                                     vertical: 2,
//                                                   ),
//                                                   decoration: BoxDecoration(
//                                                     color: Colors.green.shade50,
//                                                     borderRadius: BorderRadius.circular(12),
//                                                   ),
//                                                   child: const Text(
//                                                     'Call',
//                                                     style: TextStyle(
//                                                       fontSize: 10,
//                                                       color: Colors.green,
//                                                       fontWeight: FontWeight.w600,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         if (industry['email'] != null && industry['email'].toString().isNotEmpty)
//                                           Padding(
//                                             padding: const EdgeInsets.only(bottom: 8),
//                                             child: Row(
//                                               children: [
//                                                 Icon(
//                                                   Icons.email,
//                                                   size: 16,
//                                                   color: Colors.grey.shade600,
//                                                 ),
//                                                 const SizedBox(width: 8),
//                                                 Expanded(
//                                                   child: Text(
//                                                     industry['email'],
//                                                     style: TextStyle(
//                                                       color: Colors.grey.shade700,
//                                                       fontSize: 13,
//                                                     ),
//                                                     maxLines: 1,
//                                                     overflow: TextOverflow.ellipsis,
//                                                   ),
//                                                 ),
//                                                 const Spacer(),
//                                                 Container(
//                                                   padding: const EdgeInsets.symmetric(
//                                                     horizontal: 8,
//                                                     vertical: 2,
//                                                   ),
//                                                   decoration: BoxDecoration(
//                                                     color: Colors.blue.shade50,
//                                                     borderRadius: BorderRadius.circular(12),
//                                                   ),
//                                                   child: const Text(
//                                                     'Email',
//                                                     style: TextStyle(
//                                                       fontSize: 10,
//                                                       color: Colors.blue,
//                                                       fontWeight: FontWeight.w600,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'home 3 products.dart';
import 'home.dart';
import 'view product category 1.dart';
import 'wishlist.dart';
import 'view_cart.dart';
import 'view user order details.dart';

class IndustriesPage extends StatefulWidget {
  final int categoryId;
  final String categoryName;

  const IndustriesPage({
    Key? key,
    required this.categoryId,
    required this.categoryName,
  }) : super(key: key);

  @override
  State<IndustriesPage> createState() => _IndustriesPageState();
}

class _IndustriesPageState extends State<IndustriesPage> with SingleTickerProviderStateMixin {
  List<dynamic> industries = [];
  bool isLoading = true;
  String baseUrl = '';
  String? lid;
  int wishlistCount = 0;
  int cartCount = 0;

  // Animation Controller
  late AnimationController _animationController;

  // Search functionality
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _filteredIndustries = [];
  bool _isSearching = false;

  // Bottom Navigation Bar Variables
  int _currentIndex = 1; // 1 = Categories (since we're in categories flow)

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _loadBaseUrlAndFetchIndustries();
    _searchController.addListener(_filterIndustries);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _filterIndustries() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredIndustries = industries;
        _isSearching = false;
      } else {
        _filteredIndustries = industries.where((industry) {
          return industry['industry_name'].toLowerCase().contains(query) ||
              (industry['address']?.toLowerCase() ?? '').contains(query);
        }).toList();
        _isSearching = true;
      }
    });
  }

  Future<void> _loadBaseUrlAndFetchIndustries() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      baseUrl = sh.getString('url') ?? 'http://192.168.1.100:8000';
      lid = sh.getString('lid');
    });
    await Future.wait([
      fetchIndustries(),
      fetchWishlistCount(),
      fetchCartCount(),
    ]);
  }

  Future<void> fetchIndustries() async {
    try {
      var url = Uri.parse('$baseUrl/myapp/user_view_industries_by_category/');
      var response = await http.post(
        url,
        body: {
          'cid': widget.categoryId.toString(),
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == 'ok') {
          setState(() {
            industries = jsonResponse['data'];
            _filteredIndustries = industries;
            isLoading = false;
          });
        } else {
          _showError('Failed to load industries');
        }
      } else {
        _showError('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching industries: $e');
      _showError('Network error. Please check your connection.');
      setState(() {
        isLoading = false;
      });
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
        // Navigator.popUntil(context, (route) => route.isFirst);
        break;
      case 1: // Categories - already here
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

  // Generate consistent gradient colors based on index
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

  // Get icon based on industry name or index
  IconData _getIndustryIcon(String industryName, int index) {
    String name = industryName.toLowerCase();
    if (name.contains('fish') || name.contains('seafood')) {
      return Icons.set_meal;
    } else if (name.contains('boat') || name.contains('ship')) {
      return Icons.directions_boat;
    } else if (name.contains('equipment') || name.contains('gear')) {
      return Icons.build;
    } else if (name.contains('tech') || name.contains('technology')) {
      return Icons.computer;
    } else if (name.contains('service')) {
      return Icons.support_agent;
    } else if (name.contains('transport') || name.contains('logistics')) {
      return Icons.local_shipping;
    } else {
      final icons = [
        Icons.business,
        Icons.factory,
        Icons.store,
        Icons.engineering,
        Icons.agriculture,
        Icons.water,
      ];
      return icons[index % icons.length];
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
                child: const Icon(Icons.category, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.categoryName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Text(
                      'Industries',
                      style: TextStyle(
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
                    hintText: 'Search industries...',
                    prefixIcon: Icon(Icons.search, color: Colors.green.shade700),
                    suffixIcon: _isSearching
                        ? IconButton(
                      icon: const Icon(Icons.clear, color: Colors.grey),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _isSearching = false;
                          _filteredIndustries = industries;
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
            if (!isLoading && _filteredIndustries.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    Text(
                      _isSearching
                          ? 'Found ${_filteredIndustries.length} industries'
                          : '${_filteredIndustries.length} industries available',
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
              child: isLoading
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.green.shade700),
                    const SizedBox(height: 16),
                    Text(
                      "Loading industries...",
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                    ),
                  ],
                ),
              )
                  : _filteredIndustries.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isSearching ? Icons.search_off : Icons.business_outlined,
                      size: 80,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _isSearching ? "No matching industries" : "No industries available",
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
                        "for ${widget.categoryName}",
                        style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
                      ),
                    ],
                  ],
                ),
              )
                  : RefreshIndicator(
                onRefresh: fetchIndustries,
                color: Colors.green.shade700,
                backgroundColor: Colors.white,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredIndustries.length,
                  itemBuilder: (context, index) {
                    var industry = _filteredIndustries[index];
                    final gradient = _getGradientForIndex(index);
                    final icon = _getIndustryIcon(industry['industry_name'], index);

                    return AnimatedContainer(
                      duration: Duration(milliseconds: 300 + (index * 50)),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Card(
                        elevation: 4,
                        shadowColor: gradient[0].withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ViewProductsindustrybased(
                                  industryId: industry['id'],
                                  categoryId: widget.categoryId,
                                  industryName: industry['industry_name'],
                                  categoryName: widget.categoryName,
                                ),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    // Industry Icon with gradient background
                                    Container(
                                      width: 60,
                                      height: 60,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [gradient[0], gradient[1]],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                        boxShadow: [
                                          BoxShadow(
                                            color: gradient[0].withOpacity(0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        icon,
                                        color: Colors.white,
                                        size: 30,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    // Industry Name
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            industry['industry_name'],
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 2,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.green.shade50,
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Text(
                                                  '${industry['products_count'] ?? 'Multiple'} Products',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    color: Colors.green.shade700,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Arrow button with gradient
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [gradient[0], gradient[1]],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Icon(
                                        Icons.arrow_forward,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),

                                // Contact Details Section
                                if ((industry['address'] != null && industry['address'].toString().isNotEmpty) ||
                                    (industry['phone'] != null && industry['phone'].toString().isNotEmpty) ||
                                    (industry['email'] != null && industry['email'].toString().isNotEmpty))
                                  Padding(
                                    padding: const EdgeInsets.only(top: 16),
                                    child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade50,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.grey.shade200),
                                      ),
                                      child: Column(
                                        children: [
                                          if (industry['address'] != null && industry['address'].toString().isNotEmpty)
                                            Padding(
                                              padding: const EdgeInsets.only(bottom: 8),
                                              child: Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Icon(
                                                    Icons.location_on,
                                                    size: 16,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Expanded(
                                                    child: Text(
                                                      industry['address'],
                                                      style: TextStyle(
                                                        color: Colors.grey.shade700,
                                                        fontSize: 13,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          if (industry['phone'] != null && industry['phone'].toString().isNotEmpty)
                                            Padding(
                                              padding: const EdgeInsets.only(bottom: 8),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.phone,
                                                    size: 16,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    industry['phone'],
                                                    style: TextStyle(
                                                      color: Colors.grey.shade700,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 2,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: Colors.green.shade50,
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: const Text(
                                                      'Call',
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        color: Colors.green,
                                                        fontWeight: FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          if (industry['email'] != null && industry['email'].toString().isNotEmpty)
                                            Padding(
                                              padding: const EdgeInsets.only(bottom: 8),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.email,
                                                    size: 16,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Expanded(
                                                    child: Text(
                                                      industry['email'],
                                                      style: TextStyle(
                                                        color: Colors.grey.shade700,
                                                        fontSize: 13,
                                                      ),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 2,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: Colors.blue.shade50,
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: const Text(
                                                      'Email',
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        color: Colors.blue,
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
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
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