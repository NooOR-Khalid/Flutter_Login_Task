import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(), // البداية من صفحة تسجيل الدخول
    ),
  );
}

// --- الشاشة الأولى: تسجيل الدخول (تطبيق المحاضرة الرابعة) ---
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // المفتاح والمراقبين (كما جاء في تطبيق عملي المحاضرة الرابعة)
  final _myKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Screen")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _myKey, // ربط الحقول بالفورم
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // حقل البريد الإلكتروني
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                // التحقق من الحقل (Validator)
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter email";
                  }
                  if (!value.contains('@')) {
                    return "Email must contain @";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              // حقل كلمة المرور
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter password";
                  }
                  if (value.length < 6) {
                    return "Too short (min 6 chars)";
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),

              // زر الإرسال والانتقال (تطبيق المحاضرة الخامسة)
              ElevatedButton(
                onPressed: () {
                  // التحقق من صحة جميع الحقول
                  if (_myKey.currentState!.validate()) {
                    // الانتقال للشاشة الثانية وتمرير البيانات عبر الـ Constructor
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            HomePage(userEmail: _emailController.text),
                      ),
                    );
                  }
                },
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- الشاشة الثانية: شاشة الصفحة الرئيسية (تطبيق المحاضرة الخامسة) ---
class HomePage extends StatelessWidget {
  final String userEmail;

  // استقبال البيانات (Constructor) كما ورد في سلايدات المحاضرة 5
  HomePage({required this.userEmail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome Back", style: TextStyle(fontSize: 22)),
            SizedBox(height: 10),
            Text(
              userEmail,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // العودة للخلف (Navigator.pop)
              },
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
