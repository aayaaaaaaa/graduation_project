import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddArticlePage extends StatefulWidget {
  final String lawyerId;
  const AddArticlePage({super.key, required this.lawyerId});

  @override
  State<AddArticlePage> createState() => _AddArticlePageState();
}

class _AddArticlePageState extends State<AddArticlePage> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final imageUrlController = TextEditingController();
  bool isSubmitting = false;

  Future<void> submitArticle() async {
    if (titleController.text.isEmpty ||
        contentController.text.isEmpty ||
        imageUrlController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("يرجى تعبئة جميع الحقول")),
      );
      return;
    }

    setState(() => isSubmitting = true);

    final response = await http.post(
      Uri.parse("http://ayham9987.atwebpages.com/insert_article.php"),
      body: {
        "lawyer_id": widget.lawyerId,
        "title": titleController.text,
        "content": contentController.text,
        "image_url": imageUrlController.text,
      },
    );

    setState(() => isSubmitting = false);
    final result = jsonDecode(response.body);

    if (result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✅ تمت إضافة المقالة بنجاح")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ فشل في إضافة المقالة")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("إضافة مقالة"),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("📝 عنوان المقالة", style: TextStyle(fontSize: 16)),
            SizedBox(height: 6),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "أدخل عنوانًا واضحًا",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            Text("📄 محتوى المقالة", style: TextStyle(fontSize: 16)),
            SizedBox(height: 6),
            TextField(
              controller: contentController,
              maxLines: 8,
              decoration: InputDecoration(
                hintText: "اكتب المحتوى هنا...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            Text("🖼️ رابط الصورة", style: TextStyle(fontSize: 16)),
            SizedBox(height: 6),
            TextField(
              controller: imageUrlController,
              decoration: InputDecoration(
                hintText: "https://example.com/image.jpg",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                icon: Icon(Icons.save, color: Colors.white),
  label: Text(
    isSubmitting ? "جاري الإرسال..." : "حفظ المقالة",
    style: TextStyle(color: Colors.white),
  ),

                onPressed: isSubmitting ? null : submitArticle,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  textStyle: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}