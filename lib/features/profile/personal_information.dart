import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_intl_phone_field/flutter_intl_phone_field.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PersonalInformation extends StatefulWidget {
  const PersonalInformation({super.key});

  @override
  State<PersonalInformation> createState() => _PersonalInformationState();
}

class _PersonalInformationState extends State<PersonalInformation> {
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Personal Information'),
      ),
      body: FutureBuilder(
          future: fetchdata(),
          builder: (context, res) {
            if (res.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (res.hasError) {
              return Center(child: Text('${res.error}'));
            }
            final data = res.data ?? [];
            return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final user = data[index];
                  email.text = user['email'];
                  username.text = user['user_name'];
                  phone.text = user['phone'];
                  birthday.text = user['birthday'];

                  return Container(
                    margin: EdgeInsets.all(30),
                    child: Column(spacing: 15, children: [
                      GestureDetector(
                        onTap: pickImage,
                        child: CircleAvatar(
                          radius: 100,
                          backgroundImage:
                              image != null ? FileImage(image!) : null,
                          child: image == null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(200),
                                  child: CachedNetworkImage(
                                    imageUrl: user['image'],
                                    width: 200,
                                    height: 200,
                                  ),
                                )
                              : const Icon(Icons.person, size: 40),
                        ),
                      ),
                      TextField(
                        controller: username,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Full Name'),
                      ),
                      TextField(
                        controller: email,
                        readOnly: true,
                        decoration: InputDecoration(
                            suffixIcon: Icon(Icons.email),
                            border: OutlineInputBorder(),
                            labelText: 'Email'),
                      ),
                      TextField(
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );

                          if (pickedDate != null) {
                            birthday.text =
                                "${pickedDate.year}-${pickedDate.month}-${pickedDate.day}";
                          }
                        },
                        controller: birthday,
                        decoration: InputDecoration(
                            suffixIcon: Icon(Icons.calendar_today),
                            border: OutlineInputBorder(),
                            labelText: 'Birthday'),
                      ),
                      IntlPhoneField(
                        initialCountryCode: 'EG',
                        controller: phone,
                        decoration: InputDecoration(
                            suffixIcon: Icon(Icons.phone),
                            border: OutlineInputBorder(),
                            labelText: 'Phone Number'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Done'),
                            backgroundColor: Colors.green,
                          ));
                        },
                        child: Text(
                          'Save',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                            fixedSize: Size(400, 40),
                            backgroundColor: Color(0xFF247CFF)),
                      ),
                    ]),
                  );
                });
          }),
    );
  }
}
