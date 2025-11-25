import 'package:flutter/material.dart';
import '../widgets/custom_input_decoration.dart';
import 'bottom_nav_screen.dart';
import '../models/user.dart';
import '../services/user_service.dart';

class SignUpScreen extends StatefulWidget {
  static const String routeName = "/signup";

  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> currentKey = GlobalKey<FormState>();

  String username = "";
  String email = "";
  String birthdate = "";
  String address = "";
  String password = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      body: Form(
        key: currentKey,
        child: ListView(
          padding: const EdgeInsets.all(8),
          children: [
            // 1. Image
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Image.asset("assets/images.jpeg", width: 250, height: 200),
            ),

            // 2. Username
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: TextFormField(
                decoration: CustomInputDecoration(
                  "UserName",
                  "Enter Your UserName",
                  const Icon(Icons.person_3_outlined),
                ).customInputDecoration(),
                onSaved: (newValue) => username = newValue ?? "",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "UserName should not be empty";
                  }
                  return null;
                },
              ),
            ),

            // 3. Email
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: TextFormField(
                decoration: CustomInputDecoration(
                  "Email",
                  "Enter Your Email",
                  const Icon(Icons.email_outlined),
                ).customInputDecoration(),
                onSaved: (newValue) => email = newValue ?? "",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email should not be empty";
                  }
                  // simple check
                  if (!value.contains("@")) {
                    return "Invalid email";
                  }
                  return null;
                },
              ),
            ),

            // 4. Birthdate
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: TextFormField(
                decoration: CustomInputDecoration(
                  "Birthdate",
                  "Enter Your Birthdate",
                  const Icon(Icons.calendar_month_outlined),
                ).customInputDecoration(),
                onSaved: (newValue) => birthdate = newValue ?? "",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Birthdate should not be empty";
                  }
                  return null;
                },
              ),
            ),

            // 5. Address
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: TextFormField(
                decoration: CustomInputDecoration(
                  "Address",
                  "Enter Your Address",
                  const Icon(Icons.home_outlined),
                ).customInputDecoration(),
                onSaved: (newValue) => address = newValue ?? "",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Address should not be empty";
                  }
                  return null;
                },
              ),
            ),

            // 6. Password
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: TextFormField(
                obscureText: true,
                decoration: CustomInputDecoration(
                  "Password",
                  "Enter Your Password",
                  const Icon(Icons.lock_outline),
                ).customInputDecoration(),
                onSaved: (newValue) => password = newValue ?? "",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password should not be empty";
                  }
                  if (value.length < 8) {
                    return "Password must be at least 8 characters";
                  }
                  return null;
                },
              ),
            ),

            const SizedBox(height: 20),

            // Submit button with AlertDialog
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (currentKey.currentState!.validate()) {
                    currentKey.currentState!.save();
                    final user = User(fullName: username, email: email);
                    UserService().saveCurrentUser(user);
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("SignUp"),
                          content: const Text(
                            "User added successfully! Check your inbox",
                          ),
                          actions: [
                            TextButton(
                            onPressed: () {
                              Navigator.pop(context); // close dialog
                              Navigator.pushReplacementNamed(
                                context,
                                BottomNavScreen.routeName,
                              );
                            },
                            child: const Text("OK"),
                          )
                          ],
                        );
                      },
                    );
                  }
                },
                child: const Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
