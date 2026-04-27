// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class FeedbackPage extends StatefulWidget {
//   const FeedbackPage({super.key});
//
//   @override
//   State<FeedbackPage> createState() => _FeedbackPageState();
// }
//
// class _FeedbackPageState extends State<FeedbackPage> {
//
//   // Controller for feedback text
//   TextEditingController feedbackController = TextEditingController();
//
//   void submitFeedback()  async{
//     String feedback = feedbackController.text;
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String urls = sh.getString("url") ?? " ";
//     String lid= sh.getString("lid") ?? "";
//
//     var url = Uri.parse("$urls/myapp/user_feedback/");
//
//     if (feedback.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Please enter feedback")),
//       );
//       return;
//     }
//
//     var response = await http.post(url, body: {
//       "lid": lid,
//       "feedback":feedback,
//
//     });
//     print("Response: ${response.body}");
//
//     var jsonData = jsonDecode(response.body);
//
//     if (jsonData['status'] == 'ok') {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Feedback Added Successfully")),
//       );
//
//       // Navigator.pop(context); // back to order list
//     }
//
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Feedback submitted")),
//     );
//
//     feedbackController.clear();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Update Order Status"),
//         backgroundColor: Colors.blue,
//       ),
//
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // --- Feedback Text ---
//             Text(
//               "Write your feedback:",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//
//             SizedBox(height: 10),
//
//             // --- Feedback TextField ---
//             TextField(
//               controller: feedbackController,
//               maxLines: 5,
//               decoration: InputDecoration(
//                 hintText: "Enter your feedback here...",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//
//             SizedBox(height: 30),
//
//             Center(
//               child: ElevatedButton(
//                 onPressed: submitFeedback,
//                 child: Text("Submit"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  // Controller for feedback text
  TextEditingController feedbackController = TextEditingController();
  bool _isLoading = false;

  void submitFeedback() async {
    String feedback = feedbackController.text;

    if (feedback.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: const [
              Icon(Icons.warning, color: Colors.white),
              SizedBox(width: 8),
              Text("Please enter feedback"),
            ],
          ),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString("url") ?? "";
      String lid = sh.getString("lid") ?? "";

      var url = Uri.parse("$urls/myapp/user_feedback/");

      var response = await http.post(url, body: {
        "lid": lid,
        "feedback": feedback,
      });

      print("Response: ${response.body}");
      var jsonData = jsonDecode(response.body);

      if (jsonData['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 8),
                Text("Feedback Added Successfully"),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
        feedbackController.clear();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.error_outline, color: Colors.white),
                SizedBox(width: 8),
                Text("Failed to submit feedback"),
              ],
            ),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } catch (e) {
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
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "App Feedback",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.green.shade700,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              // Header
              Text(
                "We Value Your Feedback",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Help us improve your experience by sharing your thoughts and suggestions.",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 30),

              // Feedback Label
              Row(
                children: [
                  Icon(
                    Icons.rate_review,
                    color: Colors.green.shade700,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Write your feedback",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Feedback TextField
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: TextField(
                  controller: feedbackController,
                  maxLines: 6,
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    hintText: "Enter your feedback here...",
                    hintStyle: TextStyle(color: Colors.grey.shade400),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Icon(
                        Icons.feedback_outlined,
                        color: Colors.green.shade700,
                        size: 24,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : submitFeedback,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    foregroundColor: Colors.white,
                    elevation: 5,
                    shadowColor: Colors.green.withOpacity(0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                      : const Text(
                    "SUBMIT FEEDBACK",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),

              // Add bottom padding to ensure content doesn't touch the bottom
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
//
// def user_feedback(request):
// lid = request.POST["lid"]
// user = user_Tbl.objects.get(LOGIN=lid)
// fk = request.POST["feedback"]
//
// old_fb = feedback.objects.filter(USER=user).first()
//
// if old_fb:
// old_fb.feedback = fk
// old_fb.date = datetime.datetime.now().today()
// old_fb.save()
// else:
// obj = feedback()
// obj.feedback = fk
// obj.date = datetime.datetime.now().today()
// obj.USER = user
// obj.save()
// return JsonResponse({'status': 'ok'})