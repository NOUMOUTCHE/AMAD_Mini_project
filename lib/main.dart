
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'homepage.dart';
import 'forgot_password.dart';
import 'registration_screen.dart';

void main() {
  runApp(const MyApp());
}

// ---------------- MyApp ----------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cu Login',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const SplashScreen(), // Start with Splash
      debugShowCheckedModeBanner: false,
    );
  }
}

// ---------------- Splash Screen ----------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade400,
      body: Center(
        child: Image.asset("assets/logo.png", height: 100),
      ),
    );
  }
}

// ---------------- Login Screen ----------------
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _rememberMe = false;

  // UID Validation Pattern
  final RegExp uidPattern = RegExp(r'^[0-9]{2}[A-Z]{3}20[0-9]{3}$');
  // Password Validation Pattern
  final RegExp passwordPattern = RegExp(r'^[0-9]{2}[A-Z]{3}[0-9]{4}$');

  @override
  void initState() {
    super.initState();
    _loadUserCredentials();
  }

  Future<void> _loadUserCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username');
    final password = prefs.getString('password');
    final rememberMe = prefs.getBool('rememberMe');

    if (rememberMe != null && rememberMe) {
      setState(() {
        usernameController.text = username ?? '';
        passwordController.text = password ?? '';
        _rememberMe = rememberMe;
      });
    }
  }

  Future<void> _saveUserCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    if (_rememberMe) {
      await prefs.setString('username', usernameController.text);
      await prefs.setString('password', passwordController.text);
      await prefs.setBool('rememberMe', _rememberMe);
    } else {
      await prefs.remove('username');
      await prefs.remove('password');
      await prefs.remove('rememberMe');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------- Top Gradient Header ----------
            Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orangeAccent, Colors.deepOrange],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Placeholder for logo
                  SizedBox(
                    width: 400,
                    height: 160,
                    child: Image.asset("assets/logo.png", height: 100),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Transforming Education Transforming India",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ---------- Form Fields ----------
            Form(
              key: _formKey,
              child: Column(
                children: [
                  // UID Field
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: TextFormField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.person, color: Colors.orange),
                        hintText: "Student UID (e.g. 24MCA20513)",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter Student UID";
                        } else if (!uidPattern.hasMatch(value)) {
                          return "Invalid UID format (e.g. 24MCA20513)";
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Password Field
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock, color: Colors.orange),
                        suffixIcon: const Icon(Icons.visibility, color: Colors.grey),
                        hintText: "Password (e.g. 24OCT2002)",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter Password";
                        } else if (!passwordPattern.hasMatch(value)) {
                          return "Invalid format: DDMMMYYYY (e.g. 24OCT2002)";
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ),

            // ---------- Remember Me Checkbox ----------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Checkbox(
                    value: _rememberMe,
                    onChanged: (value) {
                      setState(() {
                        _rememberMe = value!;
                      });
                    },
                  ),
                  const Text("Remember Me"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ---------- Sign In Button ----------
            Container(
              width: 200,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [Colors.orangeAccent, Colors.deepOrange],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _saveUserCredentials();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Login Successful ✅")),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Sign In", style: TextStyle(fontSize: 16)),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ---------- Forgot Password and Register----------
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ForgotPasswordScreen()),
                    );
                  },
                  child: const Text("Forgot Password ?"),
                ),
                const Text("|"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const RegistrationScreen()),
                    );
                  },
                  child: const Text("Register"),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ---------- Bottom Banner ----------
            Container(
              width: double.infinity,
              height: 260,
              padding: const EdgeInsets.all(20),
              color: Colors.orange.shade50,
              child: Column(
                children: [
                  const Text("CU RECEIVES HIGHEST GRADE",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                  Image.asset("assets/naac.png", height: 100),
                  const SizedBox(height: 20),
                  const Text("NAAC GRADE A++ WITH 3.68 SCORE ON 4 POINT SCALE",
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 5),
                  const Text(
                    "Highest Score in 1st Cycle of Accreditation Among All Government and Private Universities",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
