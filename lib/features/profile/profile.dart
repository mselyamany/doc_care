import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  TextEditingController email = TextEditingController();
  TextEditingController username = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController birthday = TextEditingController();

  File? image;
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) return;

    setState(() {
      image = File(pickedFile.path);
    });
  }

  final supabase = Supabase.instance.client;
  Future<List<dynamic>> fetchdata() async {
    final respon = await supabase
        .from('userinfo')
        .select()
        .eq('uid', supabase.auth.currentUser!.id);
    return respon;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF247CFF),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children: [
            Text(
              'My Profile',
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
            IconButton(
                onPressed: () {
                  context.push(Approuter.setting);
                },
                icon: Icon(
                  Icons.settings,
                  color: Colors.white,
                ))
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: [
            FutureBuilder(
                future: fetchdata(),
                builder: (context, res) {
                  if (res.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (res.hasError) {
                    return Center(child: Text('Error: ${res.error}'));
                  }

                  final users = res.data ?? [];
                  if (users.isEmpty) {
                    return const Center(child: Text("No user found"));
                  }
                  return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];
                        return Column(
                          children: [
                            SizedBox(
                              height: 15,
                            ),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(200),
                              child: CachedNetworkImage(
                                imageUrl: user['image'],
                                width: 200,
                                height: 200,
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              user['user_name'],
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              user['email'],
                              style: TextStyle(fontWeight: FontWeight.bold),
                            )
                          ],
                        );
                      });
                }),
            SizedBox(
              height: 20,
            ),
            Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    context.push(Approuter.calendar);
                  },
                  child: Container(
                    width: 200,
                    height: 50,
                    decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(15)),
                    child: Center(
                      child: Text('My Appointment'),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.push(Approuter.calendar);
                  },
                  child: Container(
                    width: 200,
                    height: 50,
                    decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(15)),
                    child: Center(
                      child: Text('Medical records'),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 10,
            ),
            GestureDetector(
              onTap: () {
                context.push(Approuter.personalInformation);
              },
              child: Row(
                spacing: 10,
                children: [
                  SizedBox(
                    width: 10,
                  ),
                  Image.asset(
                    'assets/images/userinfo.png',
                    width: 50,
                  ),
                  Text(
                    'Personal Information',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
            const Divider(),
            GestureDetector(
              onTap: () {},
              child: Row(
                spacing: 10,
                children: [
                  SizedBox(
                    width: 10,
                  ),
                  Image.asset(
                    'assets/images/Diagnostic-test.png',
                    width: 50,
                  ),
                  Text(
                    'My Test & Diagnostic',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
            const Divider(),
            GestureDetector(
              onTap: () {},
              child: Row(
                spacing: 10,
                children: [
                  SizedBox(
                    width: 10,
                  ),
                  Image.asset(
                    'assets/images/Payment.png',
                    width: 50,
                  ),
                  Text(
                    'Payment',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
