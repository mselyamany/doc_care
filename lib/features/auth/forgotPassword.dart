import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Forgotpassword extends StatelessWidget {
  const Forgotpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        margin: EdgeInsets.all(30),
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 10,
            ),
            Text(
              'Forgot Password',
              style: TextStyle(
                  fontSize: 25,
                  color: Color(0xFF247CFF),
                  fontWeight: FontWeight.bold),
            ),
            Text(
              'At our app, we take the security of your information seriously.',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
            ),
            TextField(
              decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Email or Phone Number'),
            ),
            ElevatedButton(
              onPressed: () {
                context.go(Approuter.login);
              },
              child: Text(
                'Reset Password',
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF247CFF), fixedSize: Size(400, 40)),
            )
          ],
        ),
      ),
    );
  }
}
