import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class InquiryPage extends StatefulWidget {
  final String lawyerId;
  final String lawyerName;
final String username;
final String email;
  const InquiryPage({super.key, required this.lawyerId, required this.lawyerName,required this.username,required this.email});

  @override
  _InquiryPageState createState() => _InquiryPageState();
}

class _InquiryPageState extends State<InquiryPage> {
  final TextEditingController inquiryController = TextEditingController();
  bool isLoading = false; // مؤشر لتحميل الطلب

  void sendInquiry(String lawyerId, String inquiryText) async {
    setState(() {
      isLoading = true; // بدء تحميل الطلب
    });

    var url = Uri.parse("http://ayham9987.atwebpages.com/send_inquiry.php");
    var response = await http.post(url, body: {
      "lawyer_id": lawyerId,
      "inquiry": inquiryText,
      "user_name":widget.username,
      "email":widget.email,
    });

    setState(() {
      isLoading = false; // إيقاف تحميل الطلب
    });

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("تم إرسال الاستفسار بنجاح!"),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("حدث خطأ أثناء الإرسال."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("إرسال استفسار إلى ${widget.lawyerName}"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "إرسال استفسار إلى المحامي ${widget.lawyerName}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            ),
            SizedBox(height: 15),
            TextField(
              controller: inquiryController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "اكتب استفسارك هنا...",
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  if (inquiryController.text.isNotEmpty) {
                    sendInquiry(widget.lawyerId, inquiryController.text);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("يرجى كتابة الاستفسار قبل الإرسال"), backgroundColor: Colors.orange),
                    );
                  }
                },
                icon: Icon(Icons.send),
                label: isLoading
                    ? CircularProgressIndicator(color: Colors.white) // زر تحميل أثناء الإرسال
                    : Text("إرسال الاستفسار"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}