import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:http_parser/http_parser.dart';
import 'package:crypto/crypto.dart'; // توليد التوقيع لـ Cloudinary

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'login.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة المكتبة
import 'addArticlePage.dart';
import 'package:image_picker/image_picker.dart';

class AddAccountPage extends StatefulWidget {
  final String lawyerId;

  const AddAccountPage({super.key, required this.lawyerId});

  @override
  State<AddAccountPage> createState() => _AddAccountPageState();
}

class _AddAccountPageState extends State<AddAccountPage> {
  final accountNameController = TextEditingController();
  final accountNumberController = TextEditingController();
  final balanceController = TextEditingController();
  bool isSubmitting = false;

  Future<void> submitAccount() async {
    setState(() => isSubmitting = true);
    final url = Uri.parse('http://ayham9987.atwebpages.com/insert_account.php'); // أنشئ هذا الملف لاحقًا

    final response = await http.post(url, body: {
      'lawyer_id': widget.lawyerId,
      'account_name': accountNameController.text,
      'account_number': accountNumberController.text,
      'balance': balanceController.text,
    });

    setState(() => isSubmitting = false);
    final data = jsonDecode(response.body);

    if (data['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("تم إضافة الحساب بنجاح")));
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("فشل الإضافة: ${data['error']}")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("إضافة حساب للمحامي")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: accountNameController,
              decoration: InputDecoration(labelText: "اسم الحساب"),
            ),
            TextField(
              controller: accountNumberController,
              decoration: InputDecoration(labelText: "رقم الحساب"),
            ),
            TextField(
              controller: balanceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "الرصيد الحالي"),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.save),
              label: Text(isSubmitting ? "جاري الإرسال..." : "إضافة"),
              onPressed: isSubmitting ? null : submitAccount,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class ReplyPage extends StatefulWidget {
  final int inquiryId;
  final String userName;
  final String inquiryText;

  const ReplyPage({
    super.key,
    required this.inquiryId,
    required this.userName,
    required this.inquiryText,
  });

  @override
  State<ReplyPage> createState() => _ReplyPageState();
}

class _ReplyPageState extends State<ReplyPage> {
  TextEditingController replyController = TextEditingController();
  bool isSending = false;

  Future<void> sendReply() async {
    final url = Uri.parse('http://ayham9987.atwebpages.com/update_reply.php');

    if (replyController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("يرجى إدخال الرد قبل الإرسال")),
      );
      return;
    }

    setState(() => isSending = true);

    final response = await http.post(url, body: {
      'inquiry_id': widget.inquiryId.toString(),
      'reply': replyController.text,
    });

    setState(() => isSending = false);

    final responseData = jsonDecode(response.body);
     ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response.body)),
      );
    print(response.body); // يساعد على معرفة النتيجة في الكونسول

    if (responseData['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("تم إرسال الرد بنجاح ✅")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("فشل في إرسال الرد ❌")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الرد على الاستفسار")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("👤 من: ${widget.userName}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(14),
              child: Text(widget.inquiryText,
                  style: TextStyle(fontSize: 17, height: 1.6)),
            ),
            SizedBox(height: 24),
            Text("✏️ ردك على الاستفسار:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            SizedBox(height: 10),
            TextField(
              controller: replyController,
              maxLines: 6,
              decoration: InputDecoration(
                hintText: "اكتب ردًا واضحًا ومهنيًا...",
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                icon: Icon(Icons.send),
                label: Text(isSending ? "جاري الإرسال..." : "إرسال الرد"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  textStyle: TextStyle(fontSize: 16),
                ),
                onPressed: isSending ? null : sendReply,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Lawyerdashboard extends StatefulWidget {
  final String lawyerId;

  const Lawyerdashboard({super.key, required this.lawyerId});

  @override
  _LawyerdashboardState createState() => _LawyerdashboardState();
}

class _LawyerdashboardState extends State<Lawyerdashboard> {
  int _selectedIndex = 0;

  late Future<List<Map<String, dynamic>>> inquiries;
  late Future<List<Map<String, dynamic>>> authorizations;
final TextEditingController firstNameController = TextEditingController();
final TextEditingController lastNameController = TextEditingController();
final TextEditingController emailController = TextEditingController();
final TextEditingController phoneController = TextEditingController();
final TextEditingController passwordController = TextEditingController();
final TextEditingController syndicateNumberController = TextEditingController();
final TextEditingController specializationController = TextEditingController();
   Uint8List? imageBytes;
  XFile? pickedFile;
    bool isLoading = false;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      setState(() {
        imageBytes = bytes;
        pickedFile = picked;
      });
    }
  }

Future<String?> uploadImageToAwardSpace(XFile imageFile) async {
    final uri = Uri.parse("http://ayham9987.atwebpages.com/upload.php");
    final request = http.MultipartRequest('POST', uri);

    request.files.add(
      await http.MultipartFile.fromPath(
        'image',
        imageFile.path,
        contentType: MediaType('image', 'jpeg'),
      ),
    );

    final response = await request.send();
    if (response.statusCode == 200) {
      final responseBody = await response.stream.bytesToString();
      return responseBody.trim(); // رابط الصورة
    } else {
      print("فشل رفع الصورة: ${response.statusCode}");
      return null;
    }
  }

  Future<void> submitForm() async {
    String? imageUrl;
    if (pickedFile != null) {
      imageUrl = await uploadImageToAwardSpace(pickedFile!);
      if (imageUrl == null) {
        print("فشل رفع الصورة");
        return;
      }
    }

    final uri = Uri.parse("http://ayham9987.atwebpages.com/update_lawyer.php");
    final response = await http.post(uri, body: {
      'first_name': firstNameController.text,
      'last_name': lastNameController.text,
      'email': emailController.text,
      'phone': phoneController.text,
      'password': passwordController.text,
      'syndicate_number': syndicateNumberController.text,
      'specialization': specializationController.text,
      'image_url': imageUrl ?? '',
    });

    if (response.statusCode == 200) {
      print("✅ تم حفظ التعديلات بنجاح");
    } else {
      print("❌ فشل حفظ التعديلات: ${response.statusCode}");
    }
  }
  final accountNameController = TextEditingController();
  final accountNumberController = TextEditingController();
  final balanceController = TextEditingController();
  bool isSubmittingAccount = false;
Future<void> submitLawyerUpdate() async {
  if (firstNameController.text.isEmpty ||
      lastNameController.text.isEmpty ||
      emailController.text.isEmpty ||
      phoneController.text.isEmpty ||
      passwordController.text.isEmpty ||
     syndicateNumberController.text.isEmpty ||
      specializationController.text.isEmpty ||
      imageBytes == null ||
      pickedFile == null 
     ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("يرجى ملء جميع الحقول")),
    );
    return;
  }

  setState(() => isLoading = true);

  try {
    // رفع الصورة إلى Cloudinary
    final cloudName = 'dgpmzr7yy';
    final apiKey = '691443823129556';
    final apiSecret = 'NvWUPVkl_EPvlEVgVPMpKv8a9wE';

    final timestamp = (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString();
    final signatureRaw = 'timestamp=$timestamp$apiSecret';
    final signature = sha1.convert(utf8.encode(signatureRaw)).toString();

    final cloudinaryUri = Uri.parse("https://api.cloudinary.com/v1_1/$cloudName/image/upload");

    final cloudRequest = http.MultipartRequest('POST', cloudinaryUri)
      ..fields['api_key'] = apiKey
      ..fields['timestamp'] = timestamp
      ..fields['signature'] = signature
      ..files.add(http.MultipartFile.fromBytes(
        'file',
        imageBytes!,
        filename: pickedFile!.name,
      ));

    final cloudResponse = await cloudRequest.send();
    final cloudRespStr = await cloudResponse.stream.bytesToString();
    final cloudResult = jsonDecode(cloudRespStr);

    if (cloudResponse.statusCode == 200 && cloudResult['secure_url'] != null) {
      final imageUrl = cloudResult['secure_url'];

      // إرسال البيانات إلى السيرفر
      final serverUri = Uri.parse("http://ayham9987.atwebpages.com/update_lawyer.php");
      final serverResponse = await http.post(serverUri, body: {
        'first_name': firstNameController.text,
        'last_name': lastNameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
        'password': passwordController.text,
        'N_id': syndicateNumberController.text,
        'specialty': specializationController.text,
        'image_url': imageUrl,
        'id': widget.lawyerId.toString(),
      });

      final serverResult = jsonDecode(serverResponse.body);
      setState(() => isLoading = false);

      if (serverResponse.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("✅ تم تحديث بيانات المحامي بنجاح")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ ${serverResult['message']}")),
        );
      }
    } else {
      setState(() => isLoading = false);
      final errorMsg = cloudResult['error']?['message'] ?? 'خطأ غير معروف';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ فشل رفع الصورة: $errorMsg")),
      );
    }
  } catch (e) {
    setState(() => isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("❌ خطأ في الاتصال: $e")),
    );
  }
}
  @override
  void initState() {
    super.initState();
    inquiries = fetchInquiries();
    authorizations = fetchAuthorizations();
  }

  Future<List<Map<String, dynamic>>> fetchInquiries() async {
    final response = await http.get(Uri.parse(
        'http://ayham9987.atwebpages.com/fetch_inquiries.php?lawyer_id=${widget.lawyerId}'));

    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(jsonDecode(response.body));
    } else {
      throw Exception("فشل في تحميل الاستفسارات");
    }
  }

  Future<List<Map<String, dynamic>>> fetchAuthorizations() async {
    final response = await http.get(Uri.parse(
        'http://ayham9987.atwebpages.com/fetch_authorizations.php?lawyer_id=${widget.lawyerId}'));

    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(jsonDecode(response.body));
    } else {
      throw Exception("فشل في تحميل طلبات التوكيل");
    }
  }

  Future<void> submitAccount() async {
    if (accountNameController.text.isEmpty ||
        accountNumberController.text.isEmpty ||
        balanceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("يرجى تعبئة جميع الحقول")),
      );
      return;
    }

    setState(() => isSubmittingAccount = true);

    final response = await http.post(
      Uri.parse("http://ayham9987.atwebpages.com/insert_account.php"),
      body: {
        "lawyer_id": widget.lawyerId,
        "account_name": accountNameController.text,
        "account_number": accountNumberController.text,
        "balance": balanceController.text,
      },
    );

    setState(() => isSubmittingAccount = false);
    final result = jsonDecode(response.body);

    if (result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("تمت الإضافة بنجاح ✅")),
      );
      accountNameController.clear();
      accountNumberController.clear();
      balanceController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("فشل في الإضافة ❌")),
      );
    }
  }

  List<Widget> getPages() {
    return [
      // صفحة عرض الاستفسارات
      FutureBuilder<List<Map<String, dynamic>>>(
        future: inquiries,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("حدث خطأ: ${snapshot.error}"));
          } else if (snapshot.data!.isEmpty) {
            return Center(child: Text("لا توجد استفسارات بعد."));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final inquiry = snapshot.data![index];
                bool isProcessed = inquiry['i_status'] == 'done';

                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("من: ${inquiry['user_name']}",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 4),
                        Text(inquiry['inquiry'],
                            style: TextStyle(fontSize: 15)),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(inquiry['created_at'] ?? '',
                                style: TextStyle(color: Colors.grey)),
                            isProcessed
                                ? Chip(
                                    label: Text("تمت المعالجة",
                                        style: TextStyle(color: Colors.white)),
                                    backgroundColor: Colors.green,
                                  )
                                : ElevatedButton.icon(
                                    icon: Icon(Icons.reply),
                                    label: Text("الرد"),
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ReplyPage(
                                            inquiryId: inquiry['id'],
                                            userName: inquiry['user_name'],
                                            inquiryText: inquiry['inquiry'],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),

      // صفحة طلبات التوكيل
      FutureBuilder<List<Map<String, dynamic>>>(
        future: authorizations,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("حدث خطأ: ${snapshot.error}"));
          } else if (snapshot.data!.isEmpty) {
            return Center(child: Text("لا توجد طلبات توكيل بعد."));
          } else {
           return ListView.builder(
  itemCount: snapshot.data!.length,
  itemBuilder: (context, index) {
    final auth = snapshot.data![index];
    final isPending = auth['a_status'] == 'في انتظار الموافقة';

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("من: ${auth['user_name']}",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 4),
            Text("القضية: ${auth['case_description']}",
                style: TextStyle(fontSize: 15)),
            SizedBox(height: 4),
            Text("الدفع عبر: ${auth['payment_method']}"),
            Text("المبلغ: ${auth['payment_amount']}"),
            Text("العملية: ${auth['transaction_number']}"),
            SizedBox(height: 6),
            Text("حالة الطلب: ${auth['a_status'] ?? ''}",
                style: TextStyle(color: Colors.grey)),
            SizedBox(height: 6),
            Text("بتاريخ: ${auth['created_at'] ?? ''}",
                style: TextStyle(color: Colors.grey)),
            SizedBox(height: 12),

            // ✅ عرض زرَي القبول والرفض إذا كانت الحالة "في انتظار الموافقة"
            if (isPending)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                 ElevatedButton.icon(
  icon: Icon(Icons.check),
  label: Text("قبول"),
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.green,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  ),
  onPressed: () async {
    final response = await http.post(
      Uri.parse('http://ayham9987.atwebpages.com/accept.php'),
      body: {
        'auth_id': auth['id'].toString(),           // معرف الطلب
        'lawyer_id': auth['lawyer_id'].toString(),  // معرف المحامي
      },
    );

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("تم قبول الطلب ✅")),
      );
      setState(() {
        auth['a_status'] = 'تم القبول'; // تحديث الحالة محليًا
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("حدث خطأ أثناء قبول الطلب ❌")),
      );
    }
  },
),
                 ElevatedButton.icon(
  icon: Icon(Icons.close),
  label: Text("رفض"),
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.red,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  ),
  onPressed: () async {
    final response = await http.post(
      Uri.parse('http://ayham9987.atwebpages.com/reject_request.php'),
      body: {
        'auth_id': auth['id'].toString(), // معرف الطلب
      },
    );

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("تم رفض الطلب وحذفه ❌")),
      );
      setState(() {
        snapshot.data!.removeAt(index); // إزالة العنصر من الواجهة
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("حدث خطأ أثناء رفض الطلب ❌")),
      );
    }
  },
),
                ],
              ),
          ],
        ),
      ),
    );
  },
);
          }
        },
      ),

      // صفحة تعديل البيانات
// المتحكمات الجديدة

SingleChildScrollView(
  padding: EdgeInsets.all(16),
  child: Column(
    children: [
      // اختيار صورة شخصية
 

      SizedBox(height: 16),

      TextField(
        controller: firstNameController,
        decoration: InputDecoration(labelText: "الاسم الأول"),
      ),
      TextField(
        controller: lastNameController,
        decoration: InputDecoration(labelText: "الاسم الأخير"),
      ),
      TextField(
        controller: emailController,
        decoration: InputDecoration(labelText: "البريد الإلكتروني"),
      ),
      TextField(
        controller: phoneController,
        decoration: InputDecoration(labelText: "رقم الهاتف"),
      ),
      TextField(
        controller: passwordController,
        obscureText: true,
        decoration: InputDecoration(labelText: "كلمة المرور"),
      ),
      TextField(
        controller: syndicateNumberController,
        decoration: InputDecoration(labelText: "الرقم النقابي"),
        keyboardType: TextInputType.number,
      ),
      TextField(
        controller: specializationController,
        decoration: InputDecoration(labelText: "التخصص"),
      ),
      SizedBox(height: 20),
imageBytes != null
                ? Image.memory(imageBytes!, height: 140, fit: BoxFit.cover)
                : Text("لم يتم اختيار صورة"),
            ElevatedButton.icon(
              icon: Icon(Icons.image),
              label: Text("اختيار صورة"),
              onPressed: pickImage,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            ),
             SizedBox(height: 20),
      ElevatedButton(
onPressed: submitLawyerUpdate,
        child: Text("حفظ التعديلات"),
      ),
    ],
  ),
),
      // صفحة إضافة طريقة دفع
      SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: accountNameController,
              decoration: InputDecoration(labelText: "اسم الحساب"),
            ),
            TextField(
              controller: accountNumberController,
              decoration: InputDecoration(labelText: "رقم الحساب"),
            ),
            TextField(
              controller: balanceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "الرصيد الحالي"),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.save),
              label:
                  Text(isSubmittingAccount ? "جاري الإرسال..." : "إضافة"),
              onPressed: isSubmittingAccount ? null : submitAccount,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = getPages();

    return Scaffold(
      appBar: AppBar(
    title: Text('لوحة التحكم'),
    centerTitle: true,
    backgroundColor: Colors.indigo, // ✅ لون خلفية جميل
    actions: [
      IconButton(
        icon: Icon(Icons.logout),
        color: Colors.white,
        tooltip: 'تسجيل الخروج',
        onPressed: () async {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.clear(); // ✅ مسح البيانات

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Login()),
          );
        },
      ),
    ],
  ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: pages[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
       onTap: (index) {
  if (index == 4) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddArticlePage(lawyerId: widget.lawyerId),
      ),
    );
  } else {
    setState(() {
      _selectedIndex = index;
    });
  }
},
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'الاستفسارات',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_shopping_cart),
            label: 'طلبات التوكيل',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'تعديل البيانات',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'إضافة طريقة دفع',
          ),
          BottomNavigationBarItem(
  icon: Icon(Icons.article),
  label: 'إضافة مقالة',
),
        ],
      ),
    );
  }
}