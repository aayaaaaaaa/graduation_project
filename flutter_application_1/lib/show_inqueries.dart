import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'reply.dart';
class LawyerInqDashboard extends StatefulWidget {
  final String lawyerId;

  const LawyerInqDashboard({super.key, required this.lawyerId});

  @override
  _LawyerDashboardState createState() => _LawyerDashboardState();
}

class _LawyerDashboardState extends State<LawyerInqDashboard> {
  late Future<List<Map<String, dynamic>>> inquiries;

  @override
  void initState() {
    super.initState();
    inquiries = fetchInquiries();
  }

  Future<List<Map<String, dynamic>>> fetchInquiries() async {
    var url = Uri.parse("http://ayham9987.atwebpages.com/get_inqueries.php?lawyer_id=${widget.lawyerId}");
    var response = await http.get(url);

    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load inquiries");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("استفسارات المحامي")),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: inquiries,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("حدث خطأ: ${snapshot.error}"));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                var inquiry = snapshot.data![index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(inquiry["user_name"]),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("الاستفسار: ${inquiry["inquiry"]}"),
                        Text("الرد: ${inquiry["reply"] ?? "لم يتم الرد بعد"}"),
                      ],
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ReplyPage(inquiry)),
                        );
                      },
                      child: Text("رد"),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}