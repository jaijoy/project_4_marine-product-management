// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:trawldoor/complaint.dart';
//
//
// class ComplaintView extends StatefulWidget {
//   const ComplaintView({super.key});
//
//   @override
//   State<ComplaintView> createState() =>
//       _ComplaintViewState();
// }
//
// class _ComplaintViewState extends State<ComplaintView> {
//   List complaints = [];
//   bool isLoading = true;
//
//   // 🔹 Fetch complaint data from Django
//   Future<void> fetchComplaints() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//
//       final response = await http.post(
//         Uri.parse("$urls/myapp/user_complaint_view/"),
//         body: {'lid': lid},
//       );
//
//       if (response.statusCode == 200) {
//         final jsonData = jsonDecode(response.body);
//
//         if (jsonData['status'] == 'ok') {
//           setState(() {
//             complaints = jsonData['data'];
//             isLoading = false;
//           });
//         } else {
//           setState(() {
//             isLoading = false;
//             complaints = [];
//           });
//         }
//       } else {
//         throw Exception('Failed to load complaints');
//       }
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: $e")),
//       );
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     fetchComplaints();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("View Complaints"),
//         backgroundColor: Colors.blue,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : complaints.isEmpty
//           ? const Center(child: Text("No complaints found"))
//           : RefreshIndicator(
//         onRefresh: fetchComplaints,
//         child: ListView.builder(
//           padding: const EdgeInsets.all(12),
//           itemCount: complaints.length,
//           itemBuilder: (context, index) {
//             final item = complaints[index];
//             return Card(
//               elevation: 4,
//               margin: const EdgeInsets.symmetric(vertical: 8),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Date: ${item['date']}",
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: Colors.grey,
//                       ),
//                     ),
//                     const SizedBox(height: 6),
//                     const Text(
//                       "Complaint:",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     Text(item['complaint']),
//                     const SizedBox(height: 10),
//                     const Text(
//                       "Reply:",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     Text(
//                       item['reply'].isNotEmpty
//                           ? item['reply']
//                           : "No reply yet",
//                       style: TextStyle(
//                         color: item['reply'].isNotEmpty
//                             ? Colors.black
//                             : Colors.redAccent,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           // Go to Add Complaint Page
//           bool? added = await Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const ComplaintForm()),
//           );
//
//           if (added == true) {
//             fetchComplaints(); // refresh list when a new complaint is added
//           }
//         },
//         backgroundColor: Colors.blue,
//         child: const Icon(Icons.add_comment),
//       ),
//     );
//   }
// }





import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trawldoor/complaint.dart';

class ComplaintView extends StatefulWidget {
  const ComplaintView({super.key});

  @override
  State<ComplaintView> createState() => _ComplaintViewState();
}

class _ComplaintViewState extends State<ComplaintView> {
  List complaints = [];
  bool isLoading = true;

  // 🔹 Fetch complaint data from Django
  Future<void> fetchComplaints() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();

      final response = await http.post(
        Uri.parse("$urls/myapp/user_complaint_view/"),
        body: {'lid': lid},
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        if (jsonData['status'] == 'ok') {
          setState(() {
            complaints = jsonData['data'];
            isLoading = false;
          });
        } else {
          setState(() {
            isLoading = false;
            complaints = [];
          });
        }
      } else {
        throw Exception('Failed to load complaints');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white),
              const SizedBox(width: 8),
              Text("Error: $e"),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    fetchComplaints();
  }

  // Helper methods for status
  Color _getStatusColor(String reply) {
    if (reply.isEmpty) {
      return Colors.orange;
    } else {
      return Colors.green;
    }
  }

  String _getStatusText(String reply) {
    if (reply.isEmpty) {
      return "Pending";
    } else {
      return "";
    }
  }

  IconData _getStatusIcon(String reply) {
    if (reply.isEmpty) {
      return Icons.pending_actions;
    } else {
      return Icons.check_circle;
    }
  }

  // Format date
  String _formatDate(String dateStr) {
    try {
      DateTime date = DateTime.parse(dateStr);
      return "${date.day}/${date.month}/${date.year}";
    } catch (e) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "My Complaints",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.green.shade700,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: isLoading
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.green.shade700),
            const SizedBox(height: 16),
            Text(
              "Loading complaints...",
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      )
          : complaints.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox,
              size: 80,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              "No complaints found",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Tap the + button to add a complaint",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      )
          : RefreshIndicator(
        onRefresh: fetchComplaints,
        color: Colors.green.shade700,
        backgroundColor: Colors.white,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: complaints.length,
          itemBuilder: (context, index) {
            final item = complaints[index];
            final statusColor = _getStatusColor(item['reply'] ?? '');
            final statusText = _getStatusText(item['reply'] ?? '');
            final statusIcon = _getStatusIcon(item['reply'] ?? '');

            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: Card(
                elevation: 4,
                shadowColor: Colors.green.withOpacity(0.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with date and status
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_today,
                                size: 14,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _formatDate(item['date'] ?? ''),
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: statusColor.withOpacity(0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  statusIcon,
                                  size: 14,
                                  color: statusColor,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  statusText,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: statusColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Complaint Section
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.red.shade200,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.report,
                                  size: 18,
                                  color: Colors.red.shade700,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Your Complaint',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red.shade700,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['complaint'] ?? 'No complaint text',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Reply Section
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: item['reply'].isNotEmpty
                              ? Colors.green.shade50
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: item['reply'].isNotEmpty
                                ? Colors.green.shade200
                                : Colors.grey.shade300,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  item['reply'].isNotEmpty
                                      ? Icons.reply
                                      : Icons.access_time,
                                  size: 18,
                                  color: item['reply'].isNotEmpty
                                      ? Colors.green.shade700
                                      : Colors.grey.shade600,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  item['reply'].isNotEmpty
                                      ? 'Admin Reply'
                                      : 'Waiting for Reply',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: item['reply'].isNotEmpty
                                        ? Colors.green.shade700
                                        : Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                            if (item['reply'].isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                item['reply'],
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          bool? added = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ComplaintForm()),
          );

          if (added == true) {
            fetchComplaints();
          }
        },
        backgroundColor: Colors.green.shade700,
        child: const Icon(Icons.add_comment),
      ),
    );
  }
}









// def user_complaint_view(request):
// login_id = request.POST["lid"]
// user = user_Tbl.objects.get(LOGIN=login_id)
// data = complaint_Tbll.objects.filter(LOGIN=user.LOGIN)
// l=[]
// for i in data:
// l.append({
// 'id': i.id,
// 'date': str(i.date),
// 'complaint': str(i.complaint),
// 'reply': str(i.reply)
// })
//
// return JsonResponse({'status': 'ok','data':l})
