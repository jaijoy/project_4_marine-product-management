// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// class EditProfilePage extends StatefulWidget {
//   final Map<String, dynamic> profile;
//
//   const EditProfilePage({Key? key, required this.profile}) : super(key: key);
//
//   @override
//   State<EditProfilePage> createState() => _EditProfilePageState();
// }
//
// class _EditProfilePageState extends State<EditProfilePage> {
//   final _formKey = GlobalKey<FormState>();
//   final ImagePicker _picker = ImagePicker();
//
//   late TextEditingController nameController;
//   late TextEditingController emailController;
//   late TextEditingController phoneController;
//   late TextEditingController placeController;
//   late TextEditingController postController;
//   late TextEditingController pinController;
//   late TextEditingController districtController;
//
//   String? baseUrl;
//   String? lid;
//   String? imgurl;
//   bool loading = false;
//
//   File? _selectedImage;
//   String? _currentPhotoPath;
//   bool _photoChanged = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize controllers with profile data
//     nameController = TextEditingController(text: widget.profile['name']?.toString() ?? '');
//     emailController = TextEditingController(text: widget.profile['email']?.toString() ?? '');
//     phoneController = TextEditingController(text: widget.profile['phone']?.toString() ?? '');
//     placeController = TextEditingController(text: widget.profile['place']?.toString() ?? '');
//     postController = TextEditingController(text: widget.profile['post']?.toString() ?? '');
//     pinController = TextEditingController(text: widget.profile['pin']?.toString() ?? '');
//     districtController = TextEditingController(text: widget.profile['district']?.toString() ?? '');
//
//     // Store current photo path
//     _currentPhotoPath = widget.profile['photo']?.toString();
//
//     loadPrefs();
//   }
//
//   Future<void> loadPrefs() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     baseUrl = sh.getString("url");
//     lid = sh.getString("lid");
//     imgurl = sh.getString("imgurl");
//   }
//
//   Future<void> _pickImage() async {
//     final XFile? pickedFile = await _picker.pickImage(
//       source: ImageSource.gallery,
//       imageQuality: 80,
//     );
//
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = File(pickedFile.path);
//         _photoChanged = true;
//       });
//     }
//   }
//
//   Future<void> _takePhoto() async {
//     final XFile? pickedFile = await _picker.pickImage(
//       source: ImageSource.camera,
//       imageQuality: 80,
//     );
//
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = File(pickedFile.path);
//         _photoChanged = true;
//       });
//     }
//   }
//
//   Future<void> updateProfile() async {
//     if (!_formKey.currentState!.validate()) {
//       Fluttertoast.showToast(
//         msg: "Please correct the errors",
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }
//
//     setState(() => loading = true);
//
//     try {
//       var request = http.MultipartRequest(
//         'POST',
//         Uri.parse("$baseUrl/myapp/user_edit_profile/"),
//       );
//
//       // Add text fields
//       request.fields['lid'] = lid ?? '';
//       request.fields['name'] = nameController.text.trim();
//       request.fields['email'] = emailController.text.trim();
//       request.fields['phone'] = phoneController.text.trim();
//       request.fields['place'] = placeController.text.trim();
//       request.fields['post'] = postController.text.trim();
//       request.fields['pin'] = pinController.text.trim();
//       request.fields['district'] = districtController.text.trim();
//
//       // Add photo if changed
//       if (_photoChanged && _selectedImage != null) {
//         request.files.add(await http.MultipartFile.fromPath(
//           'photo',
//           _selectedImage!.path,
//         ));
//       }
//
//       var response = await request.send();
//       var responseData = await response.stream.bytesToString();
//       var jsonData = json.decode(responseData);
//
//       setState(() => loading = false);
//
//       if (jsonData['status'] == 'ok') {
//         // Update SharedPreferences with new data
//         SharedPreferences sh = await SharedPreferences.getInstance();
//         await sh.setString('name', nameController.text);
//         await sh.setString('email', emailController.text);
//
//         // If photo was updated and returned new path, update it
//         if (jsonData['photo'] != null) {
//           await sh.setString('photo', jsonData['photo']);
//         }
//
//         Fluttertoast.showToast(
//           msg: "Profile updated successfully!",
//           backgroundColor: Colors.green,
//           textColor: Colors.white,
//         );
//
//         // Return to previous page with success flag
//         Navigator.pop(context, true);
//       } else {
//         Fluttertoast.showToast(
//           msg: "Update failed: ${jsonData['message'] ?? 'Unknown error'}",
//           backgroundColor: Colors.red,
//           textColor: Colors.white,
//         );
//       }
//     } catch (e) {
//       setState(() => loading = false);
//       Fluttertoast.showToast(
//         msg: "Network error: $e",
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//     }
//   }
//
//   void _showImageSourceDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Change Profile Picture"),
//         content: const Text("Choose image source"),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               _pickImage();
//             },
//             child: const Text("Gallery"),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               _takePhoto();
//             },
//             child: const Text("Camera"),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel", style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Edit Profile"),
//         backgroundColor: Colors.green[700],
//         actions: [
//           if (loading)
//             const Padding(
//               padding: EdgeInsets.only(right: 16.0),
//               child: SizedBox(
//                 width: 24,
//                 height: 24,
//                 child: CircularProgressIndicator(strokeWidth: 2),
//               ),
//             ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               // Profile Picture Section
//               Container(
//                 margin: const EdgeInsets.only(bottom: 24),
//                 child: Column(
//                   children: [
//                     Stack(
//                       alignment: Alignment.bottomRight,
//                       children: [
//                         CircleAvatar(
//                           radius: 60,
//                           backgroundColor: Colors.grey[200],
//                           backgroundImage: _buildProfileImage(),
//                         ),
//                         Container(
//                           decoration: BoxDecoration(
//                             color: Colors.green[700],
//                             shape: BoxShape.circle,
//                             border: Border.all(color: Colors.white, width: 2),
//                           ),
//                           child: IconButton(
//                             icon: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
//                             onPressed: _showImageSourceDialog,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       _photoChanged ? "New photo selected" : "Tap camera icon to change",
//                       style: TextStyle(
//                         color: _photoChanged ? Colors.green : Colors.grey,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Form Fields
//               _buildField(nameController, "Name", Icons.person_outline, (value) {
//                 if (value == null || value.trim().isEmpty) return "Name is required";
//                 if (value.trim().length < 3) return "Name must be at least 3 characters";
//                 return null;
//               }),
//
//               _buildField(emailController, "Email", Icons.email_outlined, (value) {
//                 if (value == null || value.trim().isEmpty) return "Email is required";
//                 String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
//                 if (!RegExp(pattern).hasMatch(value.trim())) return "Enter a valid email";
//                 return null;
//               }, keyboardType: TextInputType.emailAddress),
//
//               _buildField(phoneController, "Phone", Icons.phone_outlined, (value) {
//                 if (value == null || value.trim().isEmpty) return "Phone is required";
//                 String pattern = r'^[6-9]\d{9}$';
//                 if (!RegExp(pattern).hasMatch(value.trim())) return "Enter valid 10-digit number";
//                 return null;
//               }, keyboardType: TextInputType.phone),
//
//               _buildField(placeController, "Place", Icons.location_city_outlined, (value) {
//                 if (value == null || value.trim().isEmpty) return "Place is required";
//                 return null;
//               }),
//
//               _buildField(postController, "Post", Icons.local_post_office_outlined, (value) {
//                 if (value == null || value.trim().isEmpty) return "Post is required";
//                 return null;
//               }),
//
//               _buildField(districtController, "District", Icons.map_outlined, (value) {
//                 if (value == null || value.trim().isEmpty) return "District is required";
//                 return null;
//               }),
//
//               _buildField(pinController, "PIN Code", Icons.pin_outlined, (value) {
//                 if (value == null || value.trim().isEmpty) return "PIN is required";
//                 String pattern = r'^[0-9]{6}$';
//                 if (!RegExp(pattern).hasMatch(value.trim())) return "Enter valid 6-digit PIN";
//                 return null;
//               }, keyboardType: TextInputType.number),
//
//               const SizedBox(height: 30),
//
//               // Save Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: loading ? null : updateProfile,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green[700],
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: loading
//                       ? const SizedBox(
//                     width: 20,
//                     height: 20,
//                     child: CircularProgressIndicator(
//                       strokeWidth: 2,
//                       color: Colors.white,
//                     ),
//                   )
//                       : const Text(
//                     "SAVE CHANGES",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 10),
//
//               // Cancel Button
//               SizedBox(
//                 width: double.infinity,
//                 child: TextButton(
//                   onPressed: loading ? null : () => Navigator.pop(context),
//                   style: TextButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                   ),
//                   child: const Text(
//                     "CANCEL",
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.red,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   ImageProvider? _buildProfileImage() {
//     if (_photoChanged && _selectedImage != null) {
//       return FileImage(_selectedImage!);
//     } else if (_currentPhotoPath != null && _currentPhotoPath!.isNotEmpty) {
//       return NetworkImage('$imgurl$_currentPhotoPath');
//     }
//     return const AssetImage('assets/default_user.png');
//   }
//
//   Widget _buildField(
//       TextEditingController controller,
//       String label,
//       IconData icon,
//       String? Function(String?)? validator, {
//         TextInputType keyboardType = TextInputType.text,
//       }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 16),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType,
//         validator: validator,
//         style: const TextStyle(color: Colors.black87),
//         decoration: InputDecoration(
//           labelText: label,
//           labelStyle: const TextStyle(color: Colors.black54),
//           prefixIcon: Icon(icon, color: Colors.green[700]),
//           filled: true,
//           fillColor: Colors.grey[50],
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.grey[300]!),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.grey[300]!),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.green[700]!, width: 2),
//           ),
//           errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: Colors.red, width: 1),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     placeController.dispose();
//     postController.dispose();
//     pinController.dispose();
//     districtController.dispose();
//     super.dispose();
//   }
// }

//
// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// class EditProfilePage extends StatefulWidget {
//   final Map<String, dynamic> profile;
//
//   const EditProfilePage({Key? key, required this.profile}) : super(key: key);
//
//   @override
//   State<EditProfilePage> createState() => _EditProfilePageState();
// }
//
// class _EditProfilePageState extends State<EditProfilePage> {
//   final _formKey = GlobalKey<FormState>();
//   final ImagePicker _picker = ImagePicker();
//
//   late TextEditingController nameController;
//   late TextEditingController emailController;
//   late TextEditingController phoneController;
//   late TextEditingController placeController;
//   late TextEditingController postController;
//   late TextEditingController pinController;
//   late TextEditingController districtController;
//
//   String? baseUrl;
//   String? lid;
//   String? imgurl;
//   bool loading = false;
//
//   File? _selectedImage;
//   String? _currentPhotoPath;
//   String? _originalPhotoPath;  // Store the original photo separately
//   bool _photoChanged = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize controllers with profile data
//     nameController = TextEditingController(text: widget.profile['name']?.toString() ?? '');
//     emailController = TextEditingController(text: widget.profile['email']?.toString() ?? '');
//     phoneController = TextEditingController(text: widget.profile['phone']?.toString() ?? '');
//     placeController = TextEditingController(text: widget.profile['place']?.toString() ?? '');
//     postController = TextEditingController(text: widget.profile['post']?.toString() ?? '');
//     pinController = TextEditingController(text: widget.profile['pin']?.toString() ?? '');
//     districtController = TextEditingController(text: widget.profile['district']?.toString() ?? '');
//
//     // Store current and original photo paths
//     _currentPhotoPath = widget.profile['photo']?.toString();
//     _originalPhotoPath = widget.profile['photo']?.toString();  // Store original separately
//
//     loadPrefs();
//   }
//
//   Future<void> loadPrefs() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     setState(() {
//       baseUrl = sh.getString("url");
//       lid = sh.getString("lid");
//       imgurl = sh.getString("imgurl");
//     });
//   }
//
//   Future<void> _pickImage() async {
//     final XFile? pickedFile = await _picker.pickImage(
//       source: ImageSource.gallery,
//       imageQuality: 80,
//     );
//
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = File(pickedFile.path);
//         _photoChanged = true;
//       });
//     }
//   }
//
//   Future<void> _takePhoto() async {
//     final XFile? pickedFile = await _picker.pickImage(
//       source: ImageSource.camera,
//       imageQuality: 80,
//     );
//
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = File(pickedFile.path);
//         _photoChanged = true;
//       });
//     }
//   }
//
//   void _showOriginalPhoto() {
//     if (_originalPhotoPath == null || _originalPhotoPath!.isEmpty) {
//       Fluttertoast.showToast(
//         msg: "No original photo available",
//         backgroundColor: Colors.orange,
//         textColor: Colors.white,
//       );
//       return;
//     }
//
//     if (imgurl == null) {
//       Fluttertoast.showToast(
//         msg: "Image URL not loaded",
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }
//
//     showDialog(
//       context: context,
//       builder: (context) => Dialog(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             AppBar(
//               title: const Text("Original Photo"),
//               backgroundColor: Colors.blue[700],
//               centerTitle: true,
//               actions: [
//                 IconButton(
//                   icon: const Icon(Icons.close),
//                   onPressed: () => Navigator.pop(context),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Container(
//                 width: 250,
//                 height: 250,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: Colors.blue, width: 2),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.network(
//                     '$imgurl$_originalPhotoPath',
//                     fit: BoxFit.cover,
//                     loadingBuilder: (context, child, loadingProgress) {
//                       if (loadingProgress == null) return child;
//                       return Center(
//                         child: CircularProgressIndicator(
//                           value: loadingProgress.expectedTotalBytes != null
//                               ? loadingProgress.cumulativeBytesLoaded /
//                               loadingProgress.expectedTotalBytes!
//                               : null,
//                         ),
//                       );
//                     },
//                     errorBuilder: (context, error, stackTrace) {
//                       return Container(
//                         color: Colors.grey[200],
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Icon(Icons.error_outline, color: Colors.red, size: 50),
//                             const SizedBox(height: 10),
//                             Text(
//                               'Failed to load image',
//                               style: TextStyle(color: Colors.grey[600]),
//                             ),
//                             const SizedBox(height: 5),
//                             Text(
//                               'URL: ${imgurl!}$_originalPhotoPath',
//                               style: const TextStyle(fontSize: 10, color: Colors.grey),
//                               textAlign: TextAlign.center,
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 16.0, left: 16.0, right: 16.0),
//               child: SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () => Navigator.pop(context),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue[700],
//                     padding: const EdgeInsets.symmetric(vertical: 12),
//                   ),
//                   child: const Text("Close"),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> updateProfile() async {
//     if (!_formKey.currentState!.validate()) {
//       Fluttertoast.showToast(
//         msg: "Please correct the errors",
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }
//
//     setState(() => loading = true);
//
//     try {
//       var request = http.MultipartRequest(
//         'POST',
//         Uri.parse("$baseUrl/myapp/user_edit_profile/"),
//       );
//
//       // Add text fields
//       request.fields['lid'] = lid ?? '';
//       request.fields['name'] = nameController.text.trim();
//       request.fields['email'] = emailController.text.trim();
//       request.fields['phone'] = phoneController.text.trim();
//       request.fields['place'] = placeController.text.trim();
//       request.fields['post'] = postController.text.trim();
//       request.fields['pin'] = pinController.text.trim();
//       request.fields['district'] = districtController.text.trim();
//
//       // Add photo if changed
//       if (_photoChanged && _selectedImage != null) {
//         request.files.add(await http.MultipartFile.fromPath(
//           'photo',
//           _selectedImage!.path,
//         ));
//       }
//
//       var response = await request.send();
//       var responseData = await response.stream.bytesToString();
//       var jsonData = json.decode(responseData);
//
//       setState(() => loading = false);
//
//       if (jsonData['status'] == 'ok') {
//         // Update SharedPreferences with new data
//         SharedPreferences sh = await SharedPreferences.getInstance();
//         await sh.setString('name', nameController.text);
//         await sh.setString('email', emailController.text);
//
//         // If photo was updated and returned new path, update it
//         if (jsonData['photo'] != null) {
//           await sh.setString('photo', jsonData['photo']);
//           // Update current photo path but keep original for reference
//           _currentPhotoPath = jsonData['photo'];
//         }
//
//         Fluttertoast.showToast(
//           msg: "Profile updated successfully!",
//           backgroundColor: Colors.green,
//           textColor: Colors.white,
//         );
//
//         // Return to previous page with success flag
//         Navigator.pop(context, true);
//       } else {
//         Fluttertoast.showToast(
//           msg: "Update failed: ${jsonData['message'] ?? 'Unknown error'}",
//           backgroundColor: Colors.red,
//           textColor: Colors.white,
//         );
//       }
//     } catch (e) {
//       setState(() => loading = false);
//       Fluttertoast.showToast(
//         msg: "Network error: $e",
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//     }
//   }
//
//   void _showImageSourceDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Change Profile Picture"),
//         content: const Text("Choose image source"),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               _pickImage();
//             },
//             child: const Text("Gallery"),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               _takePhoto();
//             },
//             child: const Text("Camera"),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel", style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Edit Profile"),
//         backgroundColor: Colors.green[700],
//         actions: [
//           if (loading)
//             const Padding(
//               padding: EdgeInsets.only(right: 16.0),
//               child: SizedBox(
//                 width: 24,
//                 height: 24,
//                 child: CircularProgressIndicator(strokeWidth: 2),
//               ),
//             ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               // Profile Picture Section
//               Container(
//                 margin: const EdgeInsets.only(bottom: 24),
//                 child: Column(
//                   children: [
//                     Stack(
//                       alignment: Alignment.bottomRight,
//                       children: [
//                         CircleAvatar(
//                           radius: 60,
//                           backgroundColor: Colors.grey[200],
//                           backgroundImage: _buildProfileImage(),
//                         ),
//                         Container(
//                           decoration: BoxDecoration(
//                             color: Colors.green[700],
//                             shape: BoxShape.circle,
//                             border: Border.all(color: Colors.white, width: 2),
//                           ),
//                           child: IconButton(
//                             icon: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
//                             onPressed: _showImageSourceDialog,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       _photoChanged ? "New photo selected" : "Tap camera icon to change",
//                       style: TextStyle(
//                         color: _photoChanged ? Colors.green : Colors.grey,
//                         fontSize: 12,
//                       ),
//                     ),
//
//                     // View Original Photo Button
//                     if (_originalPhotoPath != null && _originalPhotoPath!.isNotEmpty && !_photoChanged)
//                       Padding(
//                         padding: const EdgeInsets.only(top: 10),
//                         child: OutlinedButton.icon(
//                           onPressed: _showOriginalPhoto,
//                           icon: const Icon(Icons.photo_library_outlined, size: 18),
//                           label: const Text("View Original Photo"),
//                           style: OutlinedButton.styleFrom(
//                             side: BorderSide(color: Colors.blue[700]!),
//                             foregroundColor: Colors.blue[700],
//                           ),
//                         ),
//                       ),
//
//                     // Compare Photos Button (when new photo is selected)
//                     if (_photoChanged && _selectedImage != null && _originalPhotoPath != null && _originalPhotoPath!.isNotEmpty)
//                       Padding(
//                         padding: const EdgeInsets.only(top: 10),
//                         child: OutlinedButton.icon(
//                           onPressed: _showPhotoComparison,
//                           icon: const Icon(Icons.compare, size: 18),
//                           label: const Text("Compare Photos"),
//                           style: OutlinedButton.styleFrom(
//                             side: BorderSide(color: Colors.orange[700]!),
//                             foregroundColor: Colors.orange[700],
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//
//               // Form Fields
//               // _buildField(nameController, "Name", Icons.person_outline, (value) {
//               //   if (value == null || value.trim().isEmpty) return "Name is required";
//               //   if (value.trim().length < 3) return "Name must be at least 3 characters";
//               //   return null;
//               // }),
//
//               _buildField(
//                 nameController,
//                 "Name",
//                 Icons.person_outline,
//                     (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Name is required";
//                   }
//
//                   if (value.trim().length < 3) {
//                     return "Name must be at least 3 characters";
//                   }
//
//                   // Regex: only alphabets and spaces
//                   if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) {
//                     return "Name can contain only letters";
//                   }
//
//                   return null;
//                 },
//               ),
//
//               _buildField(emailController, "Email", Icons.email_outlined, (value) {
//                 if (value == null || value.trim().isEmpty) return "Email is required";
//                 String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
//                 if (!RegExp(pattern).hasMatch(value.trim())) return "Enter a valid email";
//                 return null;
//               }, keyboardType: TextInputType.emailAddress),
//
//               _buildField(phoneController, "Phone", Icons.phone_outlined, (value) {
//                 if (value == null || value.trim().isEmpty) return "Phone is required";
//                 String pattern = r'^[6-9]\d{9}$';
//                 if (!RegExp(pattern).hasMatch(value.trim())) return "Enter valid 10-digit number";
//                 return null;
//               }, keyboardType: TextInputType.phone),
//
//               _buildField(
//                 placeController,
//                 "Place",
//                 Icons.location_city_outlined,
//                     (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Place is required";
//                   }
//
//                   if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) {
//                     return "Place can contain only letters";
//                   }
//
//                   return null;
//                 },
//               ),
//
//               _buildField(
//                 postController,
//                 "Post",
//                 Icons.local_post_office_outlined,
//                     (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Post is required";
//                   }
//
//                   if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) {
//                     return "Post can contain only letters";
//                   }
//
//                   return null;
//                 },
//               ),
//
//               _buildField(
//                 districtController,
//                 "District",
//                 Icons.map_outlined,
//                     (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "District is required";
//                   }
//
//                   if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) {
//                     return "District can contain only letters";
//                   }
//
//                   return null;
//                 },
//               ),
//
//
//               _buildField(pinController, "PIN Code", Icons.pin_outlined, (value) {
//                 if (value == null || value.trim().isEmpty) return "PIN is required";
//                 String pattern = r'^[0-9]{6}$';
//                 if (!RegExp(pattern).hasMatch(value.trim())) return "Enter valid 6-digit PIN";
//                 return null;
//               }, keyboardType: TextInputType.number),
//
//               const SizedBox(height: 30),
//
//               // Save Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: loading ? null : updateProfile,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green[700],
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: loading
//                       ? const SizedBox(
//                     width: 20,
//                     height: 20,
//                     child: CircularProgressIndicator(
//                       strokeWidth: 2,
//                       color: Colors.white,
//                     ),
//                   )
//                       : const Text(
//                     "SAVE CHANGES",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 10),
//
//               // Cancel Button
//               SizedBox(
//                 width: double.infinity,
//                 child: TextButton(
//                   onPressed: loading ? null : () => Navigator.pop(context),
//                   style: TextButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                   ),
//                   child: const Text(
//                     "CANCEL",
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.red,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   ImageProvider? _buildProfileImage() {
//     // If user selected a new photo, show it
//     if (_photoChanged && _selectedImage != null) {
//       return FileImage(_selectedImage!);
//     }
//     // Otherwise show the current photo from server
//     else if (_currentPhotoPath != null && _currentPhotoPath!.isNotEmpty && imgurl != null) {
//       return NetworkImage('$imgurl$_currentPhotoPath');
//     }
//     // Default image (make sure you have this asset or use a placeholder)
//     return const AssetImage('assets/default_user.png');
//   }
//
//   void _showPhotoComparison() {
//     showDialog(
//       context: context,
//       builder: (context) => Dialog(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             AppBar(
//               title: const Text("Photo Comparison"),
//               backgroundColor: Colors.orange[700],
//               centerTitle: true,
//               actions: [
//                 IconButton(
//                   icon: const Icon(Icons.close),
//                   onPressed: () => Navigator.pop(context),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   // Original Photo
//                   Column(
//                     children: [
//                       const Text(
//                         "Original",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Colors.blue,
//                         ),
//                       ),
//                       const SizedBox(height: 5),
//                       Container(
//                         width: 120,
//                         height: 120,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(color: Colors.blue, width: 2),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(6),
//                           child: Image.network(
//                             '$imgurl$_originalPhotoPath',
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) {
//                               return Container(
//                                 color: Colors.grey[200],
//                                 child: const Center(
//                                   child: Icon(Icons.error, color: Colors.red),
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   // New Photo
//                   Column(
//                     children: [
//                       const Text(
//                         "New",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Colors.green,
//                         ),
//                       ),
//                       const SizedBox(height: 5),
//                       Container(
//                         width: 120,
//                         height: 120,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(color: Colors.green, width: 2),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(6),
//                           child: Image.file(
//                             _selectedImage!,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 16.0, left: 16.0, right: 16.0),
//               child: SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () => Navigator.pop(context),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.orange[700],
//                     padding: const EdgeInsets.symmetric(vertical: 12),
//                   ),
//                   child: const Text("Close"),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildField(
//       TextEditingController controller,
//       String label,
//       IconData icon,
//       String? Function(String?)? validator, {
//         TextInputType keyboardType = TextInputType.text,
//       }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 16),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType,
//         validator: validator,
//         style: const TextStyle(color: Colors.black87),
//         decoration: InputDecoration(
//           labelText: label,
//           labelStyle: const TextStyle(color: Colors.black54),
//           prefixIcon: Icon(icon, color: Colors.green[700]),
//           filled: true,
//           fillColor: Colors.grey[50],
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.grey[300]!),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.grey[300]!),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.green[700]!, width: 2),
//           ),
//           errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: Colors.red, width: 1),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     placeController.dispose();
//     postController.dispose();
//     pinController.dispose();
//     districtController.dispose();
//     super.dispose();
//   }
// }



import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:trawldoor/home.dart';
import 'package:trawldoor/wishlist.dart';
import 'package:trawldoor/view_cart.dart';
import 'package:trawldoor/view user order details.dart';
import 'package:trawldoor/view product category 1.dart';

class EditProfilePage extends StatefulWidget {
  final Map<String, dynamic> profile;

  const EditProfilePage({Key? key, required this.profile}) : super(key: key);

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController placeController;
  late TextEditingController postController;
  late TextEditingController pinController;
  late TextEditingController districtController;

  String? baseUrl;
  String? imgBaseUrl;
  String? lid;
  bool loading = false;

  File? _selectedImage;
  String? _currentPhotoPath;
  String? _originalPhotoPath;
  bool _photoChanged = false;

  int wishlistCount = 0;
  int cartCount = 0;

  // Animation Controller
  late AnimationController _animationController;

  // Bottom Navigation Bar Variables
  int _currentIndex = 4; // 4 = Profile

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // Initialize controllers with profile data
    nameController = TextEditingController(text: widget.profile['name']?.toString() ?? '');
    emailController = TextEditingController(text: widget.profile['email']?.toString() ?? '');
    phoneController = TextEditingController(text: widget.profile['phone']?.toString() ?? '');
    placeController = TextEditingController(text: widget.profile['place']?.toString() ?? '');
    postController = TextEditingController(text: widget.profile['post']?.toString() ?? '');
    pinController = TextEditingController(text: widget.profile['pin']?.toString() ?? '');
    districtController = TextEditingController(text: widget.profile['district']?.toString() ?? '');

    _currentPhotoPath = widget.profile['photo']?.toString();
    _originalPhotoPath = widget.profile['photo']?.toString();

    loadPrefs();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    placeController.dispose();
    postController.dispose();
    pinController.dispose();
    districtController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> loadPrefs() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      baseUrl = sh.getString("url");
      imgBaseUrl = sh.getString("imgurl") ?? baseUrl;
      lid = sh.getString("lid");
    });
    await Future.wait([
      fetchWishlistCount(),
      fetchCartCount(),
    ]);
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
        );        break;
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

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
        _photoChanged = true;
      });
    }
  }

  Future<void> _takePhoto() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
        _photoChanged = true;
      });
    }
  }

  void _showOriginalPhoto() {
    if (_originalPhotoPath == null || _originalPhotoPath!.isEmpty) {
      Fluttertoast.showToast(
        msg: "No original photo available",
        backgroundColor: Colors.orange,
        textColor: Colors.white,
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade700, Colors.blue.shade500],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.photo_library, color: Colors.white),
                  const SizedBox(width: 10),
                  const Text(
                    "Original Photo",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.blue.shade700, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    '$imgBaseUrl$_originalPhotoPath',
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                              : null,
                          color: Colors.blue.shade700,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline, color: Colors.red.shade700, size: 50),
                            const SizedBox(height: 10),
                            Text(
                              'Failed to load image',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("Close"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> updateProfile() async {
    if (!_formKey.currentState!.validate()) {
      Fluttertoast.showToast(
        msg: "Please correct the errors",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    setState(() => loading = true);

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("$baseUrl/myapp/user_edit_profile/"),
      );

      request.fields['lid'] = lid ?? '';
      request.fields['name'] = nameController.text.trim();
      request.fields['email'] = emailController.text.trim();
      request.fields['phone'] = phoneController.text.trim();
      request.fields['place'] = placeController.text.trim();
      request.fields['post'] = postController.text.trim();
      request.fields['pin'] = pinController.text.trim();
      request.fields['district'] = districtController.text.trim();

      if (_photoChanged && _selectedImage != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'photo',
          _selectedImage!.path,
        ));
      }

      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      var jsonData = json.decode(responseData);

      setState(() => loading = false);

      if (jsonData['status'] == 'ok') {
        SharedPreferences sh = await SharedPreferences.getInstance();
        await sh.setString('name', nameController.text);
        await sh.setString('email', emailController.text);

        if (jsonData['photo'] != null) {
          await sh.setString('photo', jsonData['photo']);
          _currentPhotoPath = jsonData['photo'];
        }

        Fluttertoast.showToast(
          msg: "Profile updated successfully!",
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );

        Navigator.pop(context, true);
      } else {
        Fluttertoast.showToast(
          msg: "Update failed: ${jsonData['message'] ?? 'Unknown error'}",
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      setState(() => loading = false);
      Fluttertoast.showToast(
        msg: "Network error: $e",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

  void _showImageSourceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Change Profile Picture",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text("Choose image source"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _pickImage();
            },
            child: const Text("Gallery"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _takePhoto();
            },
            child: const Text("Camera"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text("Cancel"),
          ),
        ],
      ),
    );
  }

  void _showPhotoComparison() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange.shade700, Colors.orange.shade500],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.compare, color: Colors.white),
                  const SizedBox(width: 10),
                  const Text(
                    "Photo Comparison",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Original Photo
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "Original",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.blue.shade700, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            '$imgBaseUrl$_originalPhotoPath',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[200],
                                child: const Center(
                                  child: Icon(Icons.error, color: Colors.red),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),

                  // New Photo
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "New",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.green.shade700, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            _selectedImage!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("Close"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, false);
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.green.shade700,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context, false),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.edit, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              const Text(
                "Edit Profile",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          // actions: [
          //   // Wishlist Icon with Badge
          //   Stack(
          //     clipBehavior: Clip.none,
          //     children: [
          //       IconButton(
          //         icon: const Icon(Icons.favorite, color: Colors.white),
          //         onPressed: () async {
          //           final newCount = await Navigator.push(
          //             context,
          //             MaterialPageRoute(builder: (context) => const WishlistPage()),
          //           );
          //           if (newCount != null) {
          //             setState(() => wishlistCount = newCount);
          //           }
          //         },
          //       ),
          //       if (wishlistCount > 0)
          //         Positioned(
          //           right: 8,
          //           top: 8,
          //           child: Container(
          //             padding: const EdgeInsets.all(4),
          //             decoration: const BoxDecoration(
          //               color: Colors.red,
          //               shape: BoxShape.circle,
          //             ),
          //             child: Text(
          //               wishlistCount.toString(),
          //               style: const TextStyle(
          //                 color: Colors.white,
          //                 fontSize: 8,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //           ),
          //         ),
          //     ],
          //   ),
          //   // Cart Icon with Badge
          //   Stack(
          //     clipBehavior: Clip.none,
          //     children: [
          //       IconButton(
          //         icon: const Icon(Icons.shopping_cart, color: Colors.white),
          //         onPressed: () {
          //           Navigator.push(
          //             context,
          //             MaterialPageRoute(builder: (context) => ViewCartPage()),
          //           ).then((_) => fetchCartCount());
          //         },
          //       ),
          //       if (cartCount > 0)
          //         Positioned(
          //           right: 8,
          //           top: 8,
          //           child: Container(
          //             padding: const EdgeInsets.all(4),
          //             decoration: const BoxDecoration(
          //               color: Colors.orange,
          //               shape: BoxShape.circle,
          //             ),
          //             child: Text(
          //               cartCount.toString(),
          //               style: const TextStyle(
          //                 color: Colors.white,
          //                 fontSize: 8,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //           ),
          //         ),
          //     ],
          //   ),
          //   const SizedBox(width: 4),
          // ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Profile Picture Section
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
                      children: [
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.green.shade700,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.green.withOpacity(0.3),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: CircleAvatar(
                                radius: 65,
                                backgroundColor: Colors.grey.shade200,
                                backgroundImage: _buildProfileImage(),
                                child: _selectedImage == null && _currentPhotoPath == null
                                    ? Icon(Icons.person, size: 50, color: Colors.grey.shade400)
                                    : null,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.green.shade700,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 3),
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.camera_alt, color: Colors.white, size: 22),
                                onPressed: _showImageSourceDialog,
                                padding: const EdgeInsets.all(10),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _photoChanged ? "✓ New photo selected" : "Tap camera icon to change photo",
                          style: TextStyle(
                            color: _photoChanged ? Colors.green.shade700 : Colors.grey.shade600,
                            fontSize: 13,
                            fontWeight: _photoChanged ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Photo Action Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (_originalPhotoPath != null && _originalPhotoPath!.isNotEmpty)
                              TextButton.icon(
                                onPressed: _showOriginalPhoto,
                                icon: Icon(Icons.photo_library_outlined, size: 18, color: Colors.blue.shade700),
                                label: Text(
                                  "Original",
                                  style: TextStyle(color: Colors.blue.shade700),
                                ),
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.blue.shade50,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            if (_photoChanged && _selectedImage != null)
                              const SizedBox(width: 10),
                            if (_photoChanged && _selectedImage != null)
                              TextButton.icon(
                                onPressed: _showPhotoComparison,
                                icon: Icon(Icons.compare, size: 18, color: Colors.orange.shade700),
                                label: Text(
                                  "Compare",
                                  style: TextStyle(color: Colors.orange.shade700),
                                ),
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.orange.shade50,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Form Fields Section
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
                        const Row(
                          children: [
                            Icon(Icons.person_outline, color: Colors.green),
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
                        const SizedBox(height: 20),

                        _buildField(nameController, "Full Name", Icons.person_outline, (value) {
                          if (value == null || value.trim().isEmpty) return "Name is required";
                          if (value.trim().length < 3) return "Name must be at least 3 characters";
                          if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) return "Name can contain only letters";
                          return null;
                        }),

                        _buildField(emailController, "Email Address", Icons.email_outlined, (value) {
                          if (value == null || value.trim().isEmpty) return "Email is required";
                          String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                          if (!RegExp(pattern).hasMatch(value.trim())) return "Enter a valid email";
                          return null;
                        }, keyboardType: TextInputType.emailAddress),

                        _buildField(phoneController, "Phone Number", Icons.phone_outlined, (value) {
                          if (value == null || value.trim().isEmpty) return "Phone is required";
                          String pattern = r'^[6-9]\d{9}$';
                          if (!RegExp(pattern).hasMatch(value.trim())) return "Enter valid 10-digit number";
                          return null;
                        }, keyboardType: TextInputType.phone),

                        const Divider(height: 30),

                        const Row(
                          children: [
                            Icon(Icons.location_on_outlined, color: Colors.green),
                            SizedBox(width: 8),
                            Text(
                              "Address Information",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        _buildField(placeController, "Place / City", Icons.location_city_outlined, (value) {
                          if (value == null || value.trim().isEmpty) return "Place is required";
                          if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) return "Place can contain only letters";
                          return null;
                        }),

                        _buildField(postController, "Post Office", Icons.local_post_office_outlined, (value) {
                          if (value == null || value.trim().isEmpty) return "Post is required";
                          if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) return "Post can contain only letters";
                          return null;
                        }),

                        _buildField(districtController, "District", Icons.map_outlined, (value) {
                          if (value == null || value.trim().isEmpty) return "District is required";
                          if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) return "District can contain only letters";
                          return null;
                        }),

                        _buildField(pinController, "PIN Code", Icons.pin_outlined, (value) {
                          if (value == null || value.trim().isEmpty) return "PIN is required";
                          String pattern = r'^[0-9]{6}$';
                          if (!RegExp(pattern).hasMatch(value.trim())) return "Enter valid 6-digit PIN";
                          return null;
                        }, keyboardType: TextInputType.number),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: loading ? null : updateProfile,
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
                          child: loading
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
                                "SAVE CHANGES",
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
                          onPressed: loading ? null : () => Navigator.pop(context, false),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red.shade700,
                            side: BorderSide(color: Colors.red.shade700),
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

  ImageProvider? _buildProfileImage() {
    if (_photoChanged && _selectedImage != null) {
      return FileImage(_selectedImage!);
    } else if (_currentPhotoPath != null && _currentPhotoPath!.isNotEmpty && imgBaseUrl != null) {
      return NetworkImage('$imgBaseUrl$_currentPhotoPath');
    }
    return null;
  }

  Widget _buildField(
      TextEditingController controller,
      String label,
      IconData icon,
      String? Function(String?)? validator, {
        TextInputType keyboardType = TextInputType.text,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        style: const TextStyle(color: Colors.black87, fontSize: 15),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          prefixIcon: Icon(icon, color: Colors.green.shade700, size: 22),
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
      ),
    );
  }
}