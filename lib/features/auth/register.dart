import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_intl_phone_field/flutter_intl_phone_field.dart';
import 'package:go_router/go_router.dart';
import 'package:show_hide_password/show_hide_password_text_field.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    TextEditingController email = TextEditingController();
    TextEditingController username = TextEditingController();
    TextEditingController phone = TextEditingController();
    TextEditingController password = TextEditingController();
    TextEditingController confirmpassword = TextEditingController();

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
                'Create Account',
                style: TextStyle(
                    fontSize: 25,
                    color: Color(0xFF247CFF),
                    fontWeight: FontWeight.bold),
              ),
              Text(
                'Sign up now and start exploring all that our app has to offer. We\'re excited to welcome you to our community.',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: email,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Email'),
              ),
              TextField(
                controller: username,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'User Name'),
              ),
              ShowHidePasswordTextField(
                controller: password,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Password'),
              ),
              ShowHidePasswordTextField(
                controller: confirmpassword,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Confirm Password'),
              ),
              IntlPhoneField(
                initialCountryCode: 'EG',
                controller: phone,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Phone Number'),
              ),
              ElevatedButton(
                onPressed: () async {
                  try {
                    await supabase.auth
                        .signUp(email: email.text, password: password.text);
                    await supabase.from('userinfo').insert({
                      'uid': supabase.auth.currentUser!.id,
                      'user_name': username.text,
                      'email': email.text,
                      'phone': phone.text,
                      'password': password.text
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Successfully Register'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } on AuthException catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${e.message}')),
                    );
                  }
                },
                child: Text(
                  'Create Account',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                    fixedSize: Size(400, 40),
                    backgroundColor: Color(0xFF247CFF)),
              ),
              Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('--------',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Or sign in with',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('--------',
                      style: TextStyle(fontWeight: FontWeight.bold))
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
                  Text('Already have an account',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  TextButton(
                      onPressed: () {
                        context.go(Approuter.login);
                      },
                      child: Text(
                        'Sign In',
                        style: TextStyle(
                            color: Color(0xFF247CFF),
                            fontWeight: FontWeight.bold),
                      ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
