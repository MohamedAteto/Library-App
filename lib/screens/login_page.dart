import 'package:flutter/material.dart';
import 'package:library_app/providers/auth_provider.dart';
import 'package:library_app/screens/homepage.dart';
import 'package:library_app/screens/signup_page.dart';
import 'package:library_app/widgets/textfield_componat.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up", style: TextStyle(fontSize: 25)),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          mainAxisSize: .min,

          children: [
            Icon(Icons.person, size: 110),
            SizedBox(height: 5),

            Form(
              key: _globalKey,
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  TextfieldComponat(
                    controller: _emailController,
                    label: "Email",
                    prefixIcon: Icons.email,
                  ),
                  SizedBox(),

                  TextfieldComponat(
                    controller: _passwordController,
                    label: "Password",
                    prefixIcon: Icons.person,
                  ),
                  SizedBox(),

                  ElevatedButton(
                    onPressed: () async {
                      if (!_globalKey.currentState!.validate()) return null;

                      await providerObject.LoginFromProvider(
                        email: _emailController.text,
                        password: _passwordController.text,
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(providerObject.authModel!.message),
                        ),
                      );

                      if (providerObject.authModel?.statusCode == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Homepage()),
                        );
                      }
                    },
                    child: Text("Login Up"),
                  ),

                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  TextButton(
                    onPressed: () {
                      // Navigate to Sign Up screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SignupPage()),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
