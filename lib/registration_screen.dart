import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // UID Validation Pattern
  final RegExp uidPattern = RegExp(r'^[0-9]{2}[A-Z]{3}20[0-9]{3}$');
  // Password Validation Pattern
  final RegExp passwordPattern = RegExp(r'^[0-9]{2}[A-Z]{3}[0-9]{4}$');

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
                  // Email Field
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email, color: Colors.orange),
                        hintText: "Email (e.g. 24mca20513@cuchd.in)",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your Email";
                        }
                        final uid = usernameController.text;
                        final expectedEmail = '${uid.toLowerCase()}@cuchd.in';
                        if (value.toLowerCase() != expectedEmail) {
                          return "Email must be in the format: StudentUID@cuchd.in";
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 15),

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

            const SizedBox(height: 20),

            // ---------- Register Button ----------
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
                    // Perform registration
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Registration Successful ✅")),
                    );
                    Navigator.pop(context); // Go back to login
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
                    Text("Register", style: TextStyle(fontSize: 16)),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
             const SizedBox(height: 15),

            // ---------- Back to Login ----------
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Already have an account? Sign In"),
            ),

            const SizedBox(height: 30),

            // ---------- Bottom Banner ----------
            Container(
              width: double.infinity,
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
