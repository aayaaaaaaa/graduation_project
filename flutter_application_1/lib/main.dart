import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:http/http.dart' as http;

import 'login.dart';
void main() {
 
 runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SplashScreen(),
    theme: ThemeData(
      fontFamily: 'Cairo',
      
      ),
    ),
  );}
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LegalConsultationApp()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset("assets/images.png", height: 200,width: 200,),
      ),
    );
  }
}



class LegalConsultationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'الاستشارات القانونية',
      theme: ThemeData(
        fontFamily: 'Cairo',
        primarySwatch: Colors.green,
      ),
      home: MarketingPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MarketingPage extends StatelessWidget {
  final TextStyle style = TextStyle(fontSize: 18, color: Colors.black87);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // العنوان الرئيسي
                Text(
                  'استشارتك القانونية تبدأ من هنا',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                SizedBox(height: 24),

                // صورة توضيحية
                Image.asset(
                  'assets/law.png', // تأكد من إضافة الصورة في مجلد assets
                  height: 200,
                ),
                SizedBox(height: 24),

                // العبارات التسويقية
                Text('⚖️ خبراء قانونيون في متناول يدك، على مدار الساعة.', style: style, textAlign: TextAlign.center),
                SizedBox(height: 8),
                Text('📱 استشارات فورية، موثوقة، وسرية تمامًا.', style: style, textAlign: TextAlign.center),
                SizedBox(height: 8),
                Text('🧠 لا تضيع وقتك في البحث، نحن نوصلك بالمختص المناسب فورًا.', style: style, textAlign: TextAlign.center),
                SizedBox(height: 8),
                Text('💼 من القضايا الشخصية إلى التجارية، نحن هنا لدعمك.', style: style, textAlign: TextAlign.center),
                SizedBox(height: 24),

                // عبارة تشجيعية
                Text(
                  'ابدأ رحلتك القانونية الآن – أنشئ حسابك مجانًا واستفد من أول استشارة!',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.green[700]),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32),

                // زر إنشاء حساب
                ElevatedButton(
                  onPressed: () {
 Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => MyApp()),
      );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('إنشاء حساب', style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تسجيل الدخول',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Register(),
    );
  }
}

class Register extends StatefulWidget {
  const Register({super.key});
  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formkey = GlobalKey<FormState>();
  bool isLawyerMode = false;
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void registerUser(String firstName, String lastName, String email, String mobile, String password) async {
    String fileName = isLawyerMode ? "lawyerregister.php" : "register.php";
    var url = Uri.parse("http://ayham9987.atwebpages.com/$fileName");
    var response = await http.post(url, body: {
      "first_name": firstName,
      "last_name": lastName,
      "email": email,
      "mobile": mobile,
      "password": password,
    });
    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ تم التسجيل بنجاح'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
      Future.delayed(Duration(seconds: 3), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Login()),
        );
      });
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
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: _formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Center(
                  child: SizedBox(
                    width: 200,
                    height: 150,
                    child: Image.asset('assets/logo2.png'),
                  ),
                ),
                SizedBox(height: 20),
                buildTextField(
                  controller: firstNameController,
                  label: 'First Name',
                  icon: Icons.person,
                  validator: MultiValidator([
                    RequiredValidator(errorText: 'Enter first name'),
                    MinLengthValidator(3, errorText: 'Minimum 3 characters'),
                  ]),
                ),
                buildTextField(
                  controller: lastNameController,
                  label: 'Last Name',
                  icon: Icons.person,
                  validator: MultiValidator([
                    RequiredValidator(errorText: 'Enter last name'),
                    MinLengthValidator(3, errorText: 'Minimum 3 characters'),
                  ]),
                ),
                buildTextField(
                  controller: emailController,
                  label: 'Email',
                  icon: Icons.email,
                  validator: MultiValidator([
                    RequiredValidator(errorText: 'Enter email address'),
                    EmailValidator(errorText: 'Please enter a valid email'),
                  ]),
                ),
                buildTextField(
                  controller: mobileController,
                  label: 'Mobile',
                  icon: Icons.phone,
                  validator: RequiredValidator(errorText: 'Enter mobile number'),
                ),
                buildTextField(
                  controller: passwordController,
                  label: 'Password',
                  icon: Icons.lock,
                  obscure: true,
                  validator: MultiValidator([
                    RequiredValidator(errorText: 'Enter password'),
                    MinLengthValidator(6, errorText: 'Minimum 6 characters'),
                  ]),
                ),
                SizedBox(height: 20),
                buildActionButton(
                  text: 'Register',
                  color: Colors.blue,
                  onPressed: () {
                    setState(() {
                      isLawyerMode = false;
                    });
                    if (_formkey.currentState!.validate()) {
                      registerUser(
                        firstNameController.text.trim(),
                        lastNameController.text.trim(),
                        emailController.text.trim(),
                        mobileController.text.trim(),
                        passwordController.text.trim(),
                      );
                    }
                  },
                ),
                buildActionButton(
                  text: 'Register As Lawyer',
                  color: Colors.green,
                  onPressed: () {
                    setState(() {
                      isLawyerMode = true;
                    });
                    if (_formkey.currentState!.validate()) {
                      registerUser(
                        firstNameController.text.trim(),
                        lastNameController.text.trim(),
                        emailController.text.trim(),
                        mobileController.text.trim(),
                        passwordController.text.trim(),
                      );
                    }
                  },
                ),
                buildActionButton(
                  text: 'Log in',
                  color: Colors.grey,
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                ),
              ],
            ),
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

  Widget buildActionButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: 50,
        child: FloatingActionButton(
          onPressed: onPressed,
          backgroundColor: color,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30)),
          child: Text(
            text,
            style: TextStyle(color: Colors.white, fontSize: 22),
          ),
        ),
      ),
    );
  }
}

