import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class EvalPage extends StatefulWidget {
  final String lawyerId;
  final String lawyerName;
final String userId;
  const EvalPage({
    super.key,
    required this.lawyerId,
    required this.lawyerName,
    required this.userId,
  });

  @override
  State<EvalPage> createState() => _EvalPageState();
}

class _EvalPageState extends State<EvalPage> {
  final amountController = TextEditingController();
  bool isSending = false;

  Future<void> sendAuthorization() async {
    if (amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("يرجى تعبئة التقييم")),
      );
      return;
    }

    setState(() => isSending = true);

    final response = await http.post(
      Uri.parse("http://ayham9987.atwebpages.com/evaluate.php"),
      body: {
        "lawyer_id": widget.lawyerId,
        "rate_amount": amountController.text,
        "user_id":widget.userId,
      },
    );

    setState(() => isSending = false);
    final result = jsonDecode(response.body);

    if (result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✅ تم إرسال التقييم بنجاح")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ فشل الإرسال: ${result['error']}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("تقييم ${widget.lawyerName}"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: Colors.white),
            tooltip: 'تسجيل الخروج',
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Container(
        color: Colors.grey[100], // ✅ خلفية ناعمة
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "يرجى إدخال تقييمك للمحامي",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[800],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "التقييم من 1 إلى 5",
                  prefixIcon: Icon(Icons.star, color: Colors.amber),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                icon: Icon(Icons.send),
                label: Text(
                  isSending ? "جاري الإرسال..." : "إرسال التقييم",
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: isSending ? null : sendAuthorization,
              ),
            ],
          ),
        ),
      ),
    );
  }
}