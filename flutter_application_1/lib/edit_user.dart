import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class EditLawyerForm extends StatefulWidget {
  @override
  _EditLawyerFormState createState() => _EditLawyerFormState();
}

class _EditLawyerFormState extends State<EditLawyerForm> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController syndicateNumberController = TextEditingController();
  final TextEditingController specializationController = TextEditingController();

  File? selectedImageFile;
  Uint8List? imageBytes;

  Future<void> pickImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final bytes = await file.readAsBytes();
      setState(() {
        selectedImageFile = file;
        imageBytes = bytes;
      });
    }
  }

  Future<String?> uploadImageToAwardSpace(File imageFile) async {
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
    if (selectedImageFile != null) {
      imageUrl = await uploadImageToAwardSpace(selectedImageFile!);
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

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          SizedBox(height: 16),
          TextField(controller: firstNameController, decoration: InputDecoration(labelText: "الاسم الأول")),
          TextField(controller: lastNameController, decoration: InputDecoration(labelText: "الاسم الأخير")),
          TextField(controller: emailController, decoration: InputDecoration(labelText: "البريد الإلكتروني")),
          TextField(controller: phoneController, decoration: InputDecoration(labelText: "رقم الهاتف")),
          TextField(controller: passwordController, obscureText: true, decoration: InputDecoration(labelText: "كلمة المرور")),
          TextField(controller: syndicateNumberController, decoration: InputDecoration(labelText: "الرقم النقابي"), keyboardType: TextInputType.number),
          TextField(controller: specializationController, decoration: InputDecoration(labelText: "التخصص")),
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
            onPressed: submitForm,
            child: Text("حفظ التعديلات"),
          ),
        ],
      ),
    );
  }
}