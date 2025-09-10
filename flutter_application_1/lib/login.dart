import 'package:flutter/material.dart';
import 'package:flutter_application_1/lawyers_show.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart'; 
import 'LawyerDashboard.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formkey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLawyerMode = false;

  @override
  void initState() {
    super.initState();
    checkLoginStatus(); // ✅ التحقق من حالة تسجيل الدخول
  }

  Future<void> checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = prefs.getString('email');
    bool? isLawyer = prefs.getBool('isLawyer');
    String? name = prefs.getString('name');
    String? id = prefs.getString('id');

    if (email != null) {
      if (isLawyer == true) {
        String? lawyerId = prefs.getString('lawyer_id');
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Lawyerdashboard(lawyerId: lawyerId!),
          ),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LawyerList(username:name!,email: email,id:id!)),
        );
      }
    }
  }

  Future<void> loginUser(BuildContext context, String email, String password) async {
    String fileName = isLawyerMode ? "lawyerlogin.php" : "login.php";
    var url = Uri.parse("http://ayham9987.atwebpages.com/$fileName");

    var response = await http.post(url, body: {
      "email": email,
      "password": password,
    });

    var data = json.decode(response.body);

    if (response.statusCode == 200 ) {
      String name = data['name'] ?? "المستخدم";

      // ✅ حفظ البيانات
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('email', data['email']);
        await prefs.setString('id', data['id']);

      await prefs.setString('name', data['name']);
      await prefs.setBool('isLawyer', isLawyerMode);
      if (isLawyerMode && data['id'] != null) {
        await prefs.setString('lawyer_id', data['id'].toString());
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("مرحبًا $name 👋 تم تسجيل الدخول بنجاح"),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );

      Future.delayed(Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => isLawyerMode
                ? Lawyerdashboard(lawyerId: data['id'])
                : LawyerList(username: data['name'],email: data['email'],id:data['id']),
          ),
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(data["message"] ?? "فشل تسجيل الدخول"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  appBar: AppBar(title: 
    Text(
  'قانون بلس للاستشارات القانونية خيارك الأفضل',
  style: TextStyle(
    color: Colors.white,       // يجعل الخط أبيض
    fontWeight: FontWeight.bold, // يجعل الخط عريض
    fontSize: 18,              // يمكنك تعديل الحجم حسب الحاجة
  ),
),
       backgroundColor: Colors.deepPurple,
      centerTitle: true,
      ),      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              SizedBox(height: 20),
              Image.asset('assets/logo2.png', width: 200, height: 150),
              SizedBox(height: 20),
              buildTextField(
                controller: emailController,
                label: 'Email',
                icon: Icons.email,
                validator: MultiValidator([
                  RequiredValidator(errorText: 'Enter email address'),
                  EmailValidator(errorText: 'Enter valid email'),
                ]),
              ),
              buildTextField(
                controller: passwordController,
                label: 'Password',
                icon: Icons.lock,
                obscure: true,
                validator: MultiValidator([
                  RequiredValidator(errorText: 'Enter password'),
                  MinLengthValidator(6, errorText: 'Min 6 characters'),
                ]),
              ),
              buildLoginButton('Login as User', Colors.blue, false),
              buildLoginButton('Login as Lawyer', Colors.deepPurple, true),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    bool obscure = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(9.0),
          ),
        ),
      ),
    );
  }

  Widget buildLoginButton(String text, Color color, bool lawyerMode) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: 50,
        child: FloatingActionButton(
          backgroundColor: color,
          onPressed: () {
            setState(() {
              isLawyerMode = lawyerMode;
            });

            if (_formkey.currentState!.validate()) {
              loginUser(
                context,
                emailController.text.trim(),
                passwordController.text.trim(),
              );
            }
          },
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          child: Text(text, style: TextStyle(color: Colors.white, fontSize: 20)),
        ),
      ),
    );
  }
}