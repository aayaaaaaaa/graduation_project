import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'inqueries.dart';
import 'Authorize.dart';
import 'login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'eavaluate.dart';
import 'myinquiries.dart';
import 'dart:async';
class Article {
  final int articleId;
  final String title;
  final String content;
  final String imageUrl;

  Article({
    required this.articleId,
    required this.title,
    required this.content,
    required this.imageUrl,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      articleId: int.parse(json['article_id'].toString()),
      title: json['title'],
      content: json['content'],
      imageUrl: json['image_url'],
    );
  }
}
class LawyerList extends StatefulWidget {
  final String username;
  final String email;
  final String id;

  const LawyerList({
    super.key,
    required this.username,
    required this.email,
    required this.id,
  });

  @override
  _LawyerListState createState() => _LawyerListState();
}

class _LawyerListState extends State<LawyerList> {
  int _selectedIndex = 0;
  PageController _pageController = PageController();
int _currentPage = 0;
List<String> imagePaths = [
  'assets/i1.jpg',
  'assets/i2.png',
];
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = true;

  late Future<List<Map<String, dynamic>>> lawyers;
  late Future<List<Map<String, dynamic>>> authorizations;
  List<Map<String, dynamic>> allLawyers = [];
  List<Map<String, dynamic>> filteredLawyers = [];
  TextEditingController searchController = TextEditingController();
  String searchType = 'الاسم';
  Future<List<Map<String, dynamic>>> fetchTopClusterLawyers() async {
  final response = await http.get(Uri.parse("http://ayham9987.atwebpages.com/algorithm.php"));
  if (response.statusCode == 200) {
    return List<Map<String, dynamic>>.from(jsonDecode(response.body));
  } else {
    throw Exception("فشل في تحميل المحامين من أفضل مجموعة");
  }
}
Future<List<Article>> fetchArticles() async {
  final response = await http.get(Uri.parse('http://ayham9987.atwebpages.com/fetch_articles.php'));

  if (response.statusCode == 200) {
    final List<dynamic> data = json.decode(response.body);
    return data.map((json) => Article.fromJson(json)).toList();
  } else {
    throw Exception('فشل في تحميل المقالات');
  }
}
  Future<List<Map<String, dynamic>>> fetchLawyers() async {
    var url = Uri.parse("http://ayham9987.atwebpages.com/fetch_lawyers.php");
    var response = await http.get(url);
    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(jsonDecode(response.body));
    } else {
      throw Exception("فشل في تحميل قائمة المحامين");
    }
  }

  Future<List<Map<String, dynamic>>> fetchAuthorizations(String userId) async {
    var url = Uri.parse("http://ayham9987.atwebpages.com/fetch_authorizations2.php?user_id=$userId");
    var response = await http.get(url);
    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(jsonDecode(response.body));
    } else {
      throw Exception("فشل في تحميل الطلبات");
    }
  }

  void filterLawyers(String query) {
    setState(() {
      if (searchType == 'الاسم') {
        filteredLawyers = allLawyers.where((lawyer) {
          return lawyer["first_name"].toLowerCase().contains(query.toLowerCase());
        }).toList();
      } else if (searchType == 'الاختصاص') {
        filteredLawyers = allLawyers.where((lawyer) {
          return lawyer["specialty"].toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
Future<void> fetchUserData() async {
    final url = Uri.parse("http://ayham9987.atwebpages.com/get_user.php?id=${widget.id}");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        firstNameController.text = data['first_name'] ?? '';
        lastNameController.text = data['last_name'] ?? '';
        emailController.text = data['email'] ?? '';
        phoneController.text = data['mobile'] ?? '';
        passwordController.text = data['password'] ?? '';
        isLoading = false;
      });
    } else {
      // التعامل مع الخطأ
      setState(() => isLoading = false);
    }
  }

 @override
void initState() {
  super.initState();
   fetchUserData();
  authorizations = fetchAuthorizations(widget.id);
  lawyers = fetchLawyers();
  lawyers.then((data) {
    setState(() {
      allLawyers = data;
      filteredLawyers = allLawyers;
    });
  });

  Timer.periodic(Duration(seconds: 4), (Timer timer) {
    if (_pageController.hasClients) {
      _currentPage = (_currentPage + 1) % imagePaths.length;
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  });
}
  AppBar buildAppBar() {
    String title;
    switch (_selectedIndex) {
      case 0:
        title = 'الرئيسية';
        break;
      case 1:
        title = 'اعثر على محامي';
        break;
      case 2:
        title = 'استفساراتي';
        break;
      case 3:
        title = 'طلباتي';
        break;
      case 4:
        title = 'الملف الشخصي';
        break;
      default:
        title = 'تطبيق المحامي';
    }

    return AppBar(
      backgroundColor: Colors.indigo,
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      centerTitle: true,
      actions: [
        IconButton(
          icon: Icon(Icons.logout, color: Colors.white),
          tooltip: 'تسجيل الخروج',
          onPressed: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.clear();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => Login()),
            );
          },
        ),
      ],
      bottom: _selectedIndex == 1
          ? PreferredSize(
              preferredSize: Size.fromHeight(60),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: "ابحث...",
                          hintStyle: TextStyle(color: Colors.white70),
                          border: InputBorder.none,
                        ),
                        style: TextStyle(color: Colors.white),
                        onChanged: (value) {
                          filterLawyers(value);
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    DropdownButton<String>(
                      dropdownColor: Colors.indigo,
                      value: searchType,
                      underline: SizedBox(),
                      icon: Icon(Icons.arrow_drop_down, color: Colors.white),
                      items: ['الاسم', 'الاختصاص'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value, style: TextStyle(color: Colors.white)),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          searchType = newValue!;
                          filterLawyers(searchController.text);
                        });
                      },
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(),
      body: _selectedIndex == 0
    ? FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchTopClusterLawyers(),
        builder: (context, lawyerSnapshot) {
          if (lawyerSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (lawyerSnapshot.hasError) {
            return Center(child: Text('حدث خطأ في تحميل المحامين: ${lawyerSnapshot.error}'));
          } else {
            final lawyers = lawyerSnapshot.data!;
            return FutureBuilder<List<Article>>(
              future: fetchArticles(),
              builder: (context, articleSnapshot) {
                if (articleSnapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (articleSnapshot.hasError) {
                  return Center(child: Text('حدث خطأ في تحميل المقالات: ${articleSnapshot.error}'));
                } else {
                  final articles = articleSnapshot.data!;
                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 20),
                            Container(
                            height: 400,
                           width: 1000,
                            child: PageView.builder(
                              controller: _pageController,
                              itemCount: imagePaths.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      imagePaths[index],
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 30),
                          Center(child: Icon(Icons.home, size: 80, color: Colors.indigo)),
                          SizedBox(height: 20),
                          Center(
                            child: Text("مرحبًا ${widget.username} 👋",
                                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text("اختر من القائمة السفلية للبدء",
                                style: TextStyle(fontSize: 16, color: Colors.grey[700])),
                          ),
                          SizedBox(height: 30),

                          // ⚖️ عرض المحامين أولًا
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text("⚖️ أفضل المحامين", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                SizedBox(height: 10),
                                ...lawyers.map((lawyer) {
                                  return Card(
                                    elevation: 6,
                                    margin: EdgeInsets.symmetric(vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: ListTile(
                                    leading: CircleAvatar(
  radius: 28,
  backgroundColor: Colors.grey[200],
  backgroundImage: lawyer['image_url'] != null && lawyer['image_url'].toString().isNotEmpty
      ? NetworkImage(lawyer['image_url'])
      : AssetImage('assets/default_lawyer.png') as ImageProvider,
),
                                      title: Text(
                                        "${lawyer['first_name']} ${lawyer['last_name']}",
                                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(Icons.star, color: Colors.amber, size: 20),
                                              SizedBox(width: 4),
                                              Text("التقييم: ${lawyer['rate']}",
                                                  style: TextStyle(fontSize: 16)),
                                            ],
                                          ),
                                          SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(Icons.folder_open, color: Colors.blueAccent, size: 20),
                                              SizedBox(width: 4),
                                              Text("عدد القضايا: ${lawyer['num_of_cases']}",
                                                  style: TextStyle(fontSize: 16)),
                                            ],
                                          ),
                                        ],
                                      ),
                                      trailing: Icon(Icons.chevron_right, color: Colors.grey),
                                    ),
                                  );
                                }).toList(),
                              ],
                            ),
                          ),

                          SizedBox(height: 30),

                          // 📰 ثم عرض المقالات
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text("📚 المقالات", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                SizedBox(height: 10),
                                ...articles.map((article) {
                                  return Card(
                                    elevation: 4,
                                    margin: EdgeInsets.symmetric(vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                                          child: Image.network(
                                            article.imageUrl,
                                            height: 400,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) => Container(
                                              height: 180,
                                              color: Colors.grey[300],
                                              child: Icon(Icons.broken_image,
                                                  size: 60, color: Colors.grey[600]),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(article.title,
                                                  style: TextStyle(
                                                      fontSize: 18, fontWeight: FontWeight.bold)),
                                              SizedBox(height: 8),
                                              Text(article.content,
                                                  style: TextStyle(
                                                      fontSize: 14, color: Colors.grey[800])),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },
            );
          }
        },
      )
          : _selectedIndex == 1
              ? FutureBuilder<List<Map<String, dynamic>>>(
                  future: lawyers,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text("حدث خطأ: ${snapshot.error}"));
                    } else {
                      return ListView.builder(
                        padding: EdgeInsets.all(16),
                        itemCount: filteredLawyers.length,
                        itemBuilder: (context, index) {
                          var lawyer = filteredLawyers[index];
                          return Card(
                            elevation: 4,
                            margin: EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundImage: NetworkImage(lawyer["image_url"]),
                                        radius: 30,
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("${lawyer["first_name"]} ${lawyer["last_name"]}",
                                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                                            SizedBox(height: 4),
                                            Text(lawyer["specialty"], style: TextStyle(color: Colors.grey[700])),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12),
                                  Row(
                                    children: [
                                      ...List.generate(5, (index) {
                                        double rate = double.tryParse(lawyer['rate']) ?? 0;
                                        if (index < rate.floor()) {
                                          return Icon(Icons.star, color: Colors.amber, size: 20);
                                        } else if (index < rate && rate - index >= 0.5) {
                                          return Icon(Icons.star_half, color: Colors.amber, size: 20);
                                        } else {
                                          return Icon(Icons.star_border, color: Colors.amber, size: 20);
                                        }
                                      }),
                                      SizedBox(width: 8),
                                      Text("التقييم: ${lawyer['rate']}", style: TextStyle(color: Colors.grey[700])),
                                    ],
                                  ),
                                  SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => InquiryPage(
                                                lawyerId: lawyer["id"],
                                                lawyerName: lawyer["first_name"],
                                                username: widget.username,
                                                email: widget.email,
                                              ),
                                            ),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                                        child: Text("تواصل"),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>AuthorizePage(
  lawyerId: lawyer["id"],
  lawyerName: "${lawyer["first_name"]} ${lawyer["last_name"]}",
  user_name: widget.username,
  id: widget.id,
),
),
);
},
style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
child: Text("توكيل"),
),
ElevatedButton(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => EvalPage(
lawyerId: lawyer["id"],
lawyerName: "${lawyer["first_name"]} ${lawyer["last_name"]}",
userId: widget.id,
),
),
);
},
style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
child: Text("تقييم"),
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
)
: _selectedIndex == 2
? Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Icon(Icons.question_answer, size: 80, color: Colors.indigo),
SizedBox(height: 20),
Text("استفساراتي", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
SizedBox(height: 10),
Text("هنا يمكنك عرض ومتابعة استفساراتك السابقة", style: TextStyle(fontSize: 16, color: Colors.grey[700])),
SizedBox(height: 20),
ElevatedButton.icon(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => UserInquiriesPage(email: widget.email),
),
);
},
icon: Icon(Icons.open_in_new),
label: Text(
  "عرض الاستفسارات",
  style: TextStyle(color: Colors.white),
),style: ElevatedButton.styleFrom(
backgroundColor: Colors.indigo,
padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
),
),
],
),
)
: _selectedIndex == 3
? FutureBuilder<List<Map<String, dynamic>>>(
future: authorizations,
builder: (context, snapshot) {
if (snapshot.connectionState == ConnectionState.waiting) {
return Center(child: CircularProgressIndicator());
} else if (snapshot.hasError) {
return Center(child: Text("حدث خطأ: ${snapshot.error}"));
} else if (snapshot.data!.isEmpty) {
return Center(child: Text("لا توجد طلبات حالياً"));
} else {
return ListView.builder(
padding: EdgeInsets.all(16),
itemCount: snapshot.data!.length,
itemBuilder: (context, index) {
var auth = snapshot.data![index];
return Card(
elevation: 4,
margin: EdgeInsets.symmetric(vertical: 10),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
child: Padding(
padding: const EdgeInsets.all(16.0),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text("رقم المعاملة: ${auth['transaction_number']}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
SizedBox(height: 8),
Text("المبلغ المدفوع: ${auth['payment_amount']}"),
Text("طريقة الدفع: ${auth['payment_method']}"),
Text("وصف القضية: ${auth['case_description']}"),
Text("الاسم الكامل: ${auth['full_name']}"),
Text("حالة الطلب: ${auth['a_status']}"),
Text("تاريخ الإنشاء: ${auth['created_at']}"),
],
),
),
);
},
);
}
},
)
:// ضع هذا داخل build() أو داخل body في Scaffold


Center(
  child: SingleChildScrollView(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.person, size: 80, color: Colors.indigo),
        SizedBox(height: 20),
        Text("الملف الشخصي", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),

        // 📝 حقول الإدخال
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              TextField(
                controller: firstNameController,
                decoration: InputDecoration(
                  labelText: " الاسم الأول",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: lastNameController,
                decoration: InputDecoration(
                  labelText: "الاسم الاخير",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "البريد الإلكتروني",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  labelText: "رقم الهاتف",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 20),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                  labelText: "كلمة المرور",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
         onPressed: () async {
  final url = Uri.parse("http://ayham9987.atwebpages.com/update_user.php");

  final response = await http.post(url, body: {
    'id': widget.id.toString(), // تأكد أنك مررته من الأعلى
    'first_name': firstNameController.text,
    'last_name': lastNameController.text,
    'email': emailController.text,
    'phone': phoneController.text,
    'password': passwordController.text,
  });

  if (response.statusCode == 200 && response.body.contains("success")) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("✅ تم حفظ التعديلات بنجاح")),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("❌ فشل في حفظ التعديلات")),
    );
  }
},
                icon: Icon(Icons.save),
                label: Text("حفظ التعديلات"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
),
bottomNavigationBar: BottomNavigationBar(
currentIndex: _selectedIndex,
selectedItemColor: Colors.indigo,
unselectedItemColor: Colors.grey,
onTap: _onItemTapped,
type: BottomNavigationBarType.fixed,
items: const [
BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
BottomNavigationBarItem(icon: Icon(Icons.search), label: 'اعثر على محامي'),
BottomNavigationBarItem(icon: Icon(Icons.question_answer), label: 'استفساراتي'),
BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'طلباتي'),
BottomNavigationBarItem(icon: Icon(Icons.person), label: 'الملف الشخصي'),
],
),
);
}
}
