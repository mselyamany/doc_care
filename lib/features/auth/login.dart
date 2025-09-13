import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:show_hide_password/show_hide_password_text_field.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool rememberMe = true;

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
          child: Container(
        margin: EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            SizedBox(
              height: 10,
            ),
            Text(
              'Welcome Back',
              style: TextStyle(
                  color: Color(0xFF247CFF),
                  fontWeight: FontWeight.bold,
                  fontSize: 25),
            ),
            Text(
              'We\'re excited to have you back, can\'t wait to see what you\'ve been up to since you last logged in.',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: email,
              decoration: InputDecoration(
                  border: OutlineInputBorder(), labelText: 'Email'),
            ),
            ShowHidePasswordTextField(
              controller: password,
              decoration: InputDecoration(
                  border: OutlineInputBorder(), labelText: 'Password'),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Checkbox(
                        checkColor: Colors.white,
                        activeColor: Color(0xFF247CFF),
                        value: rememberMe,
                        onChanged: (bool? value) {
                          setState(() {
                            rememberMe = value!;
                          });
                        }),
                    Text(
                      'Remember Me',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                TextButton(
                    onPressed: () {
                      context.go(Approuter.forgotPassword);
                    },
                    child: Text(
                      'Forgot Password ?',
                      style: TextStyle(
                          color: Color(0xFF247CFF),
                          fontWeight: FontWeight.bold),
                    ))
              ],
            ),
            ElevatedButton(
              onPressed: () async {
                final supabase = Supabase.instance.client;
                try {
                  await supabase.auth.signInWithPassword(
                      email: email.text, password: password.text);
                  context.go(Approuter.main);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('successfully Login'),
                    backgroundColor: Colors.green,
                  ));
                } on AuthException catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Erorr:${e.message}')));
                }
              },
              child: Text(
                'Login',
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF247CFF), fixedSize: Size(400, 40)),
            ),
            SizedBox(height: 10),
            Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('--------', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Or sign in with',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text('--------', style: TextStyle(fontWeight: FontWeight.bold))
              ],
            ),
            Row(
              spacing: 30,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/search.png',
                  width: 30,
                ),
                Image.asset(
                  'assets/images/facebook.png',
                  width: 30,
                ),
                Image.asset(
                  'assets/images/apple.png',
                  width: 30,
                )
              ],
            ),
            SizedBox(height: 10),
            Text(
              'By logging, you agree to our Terms & Conditions and PrivacyPolicy.',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Don\'t have an account ?',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                TextButton(
                    onPressed: () {
                      context.go(Approuter.register);
                    },
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                          color: Color(0xFF247CFF),
                          fontWeight: FontWeight.bold),
                    ))
              ],
            )
          ],
        ),
      )),
    );
  }
}
