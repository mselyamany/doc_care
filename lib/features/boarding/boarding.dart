import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Boarding extends StatelessWidget {
  const Boarding({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          spacing: 15,
          children: [
            SizedBox(
              height: 40,
            ),
            Image.asset(
              'assets/images/logo.jpeg',
              width: 150,
            ),
            Image.asset(
              'assets/images/doctor.png',
              width: w * 1,
              height: h * 0.5,
            ),
            Container(
              margin: EdgeInsets.only(left: 30, right: 30),
              child: Center(
                child: Column(
                  children: [
                    Text(
                      'Best Doctor',
                      style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF247CFF)),
                    ),
                    Text(
                      'Appointment App',
                      style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF247CFF)),
                    ),
                    Text(
                      'Manage and schedule all of your medical appointments easily ',
                      style:
                          TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'with Docdoc to get a new experience.',
                      style:
                          TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
            ),
            ElevatedButton(
                onPressed: () {
                  context.go(Approuter.login);
                },
                child: Text(
                  'Get Started',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                    fixedSize: Size(250, 40),
                    backgroundColor: Color(0xFF247CFF)))
          ],
        ),
      ),
    );
  }
}
