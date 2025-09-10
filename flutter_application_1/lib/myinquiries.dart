import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UserInquiriesPage extends StatefulWidget {
  final String email;

  const UserInquiriesPage({super.key, required this.email});

  @override
  State<UserInquiriesPage> createState() => _UserInquiriesPageState();
}

class _UserInquiriesPageState extends State<UserInquiriesPage> {
  List<dynamic> inquiries = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchInquiries();
  }

  Future<void> fetchInquiries() async {
    final response = await http.get(Uri.parse(
        "http://ayham9987.atwebpages.com/myinquiries.php?email=${widget.email}"));

    final result = jsonDecode(response.body);
    if (result['success'] == true) {
      setState(() {
        inquiries = result['data'];
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("فشل في جلب البيانات: ${result['error']}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("استفساراتي"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : inquiries.isEmpty
              ? Center(child: Text("لا توجد استفسارات حتى الآن"))
              : ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: inquiries.length,
                  itemBuilder: (context, index) {
                    final inquiry = inquiries[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      elevation: 3,
                      child: ListTile(
                        title: Text(inquiry['inquiry'] ?? "بدون عنوان"),
                        subtitle: Text(inquiry['reply'] ?? "لا يوجد محتوى"),
                        trailing: Text(inquiry['created_at'] ?? ""),
                      ),
                    );
                  },
                ),
    );
  }
}