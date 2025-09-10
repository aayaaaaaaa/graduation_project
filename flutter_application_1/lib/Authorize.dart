import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthorizePage extends StatefulWidget {
  final String lawyerId;
  final String lawyerName;
  final String id;
final String user_name;
  const AuthorizePage({
    super.key,
    required this.lawyerId,
    required this.lawyerName,
    required this.user_name,
    required this.id,
  });

  @override
  State<AuthorizePage> createState() => _AuthorizePageState();
}

class _AuthorizePageState extends State<AuthorizePage> {
  final caseController = TextEditingController();
  final amountController = TextEditingController();
  final transactionController = TextEditingController();
  String? selectedAccount;
  List<String> accounts = [];
  bool isSending = false;

  @override
  void initState() {
    super.initState();
    fetchAccounts();
  }

  Future<void> fetchAccounts() async {
    final response = await http.get(Uri.parse(
        "http://ayham9987.atwebpages.com/fetch_lawyer_accounts.php?lawyer_id=${widget.lawyerId}"));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      setState(() {
        accounts = data
            .map<String>((item) => item['account_name'].toString())
            .toList();
      });
    }
  }

  Future<void> sendAuthorization() async {
    if (selectedAccount == null ||
        caseController.text.isEmpty ||
        amountController.text.isEmpty ||
        transactionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("يرجى تعبئة جميع الحقول")),
      );
      return;
    }

    setState(() => isSending = true);

    final response = await http.post(
      Uri.parse("http://ayham9987.atwebpages.com/insert_authorization.php"),
      body: {
        "lawyer_id": widget.lawyerId,
        "full_name": widget.user_name, // يمكن ربطه بحساب المستخدم
        "case_description": caseController.text,
        "payment_method": selectedAccount!,
        "payment_amount": amountController.text,
        "transaction_number": transactionController.text,
        "user_id": widget.id, // ضع هنا معرف المستخدم الحقيقي
      },
    );

    setState(() => isSending = false);
    final result = jsonDecode(response.body);

    if (result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✅ تم إرسال التوكيل بنجاح")),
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
        title: Text("توكيل ${widget.lawyerName}"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        color: Colors.grey[100],
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "يرجى تعبئة بيانات التوكيل بدقة",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[800],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24),
              TextField(
                controller: caseController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: "شرح القضية",
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: selectedAccount,
                items: accounts
                    .map((acc) => DropdownMenuItem(
                          value: acc,
                          child: Text(acc),
                        ))
                    .toList(),
                onChanged: (val) => setState(() => selectedAccount = val),
                decoration: InputDecoration(
                  labelText: "طريقة الدفع",
                  prefixIcon: Icon(Icons.payment),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "قيمة الدفع",
                  prefixIcon: Icon(Icons.attach_money),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: transactionController,
                decoration: InputDecoration(
                  labelText: "رقم عملية الدفع",
                  prefixIcon: Icon(Icons.confirmation_number),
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
                  isSending ? "جاري الإرسال..." : "إرسال التوكيل",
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