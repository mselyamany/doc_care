import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RecDoctor extends StatelessWidget {
  const RecDoctor({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    Future<List<dynamic>> datadoctors() async {
      final response = await supabase.from('doctors').select();
      return response;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text('Recommendation Doctor'),
      ),
      body: FutureBuilder(
          future: datadoctors(),
          builder: (conext, res) {
            if (res.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (res.hasError) {
              return Text('Error: ${res.error}');
            }
            final doctors = res.data ?? [];

            if (doctors.isEmpty) {
              return Center(child: Text("No specialties found"));
            }

            return ListView.builder(
                itemCount: doctors.length,
                itemBuilder: (conext, index) {
                  final doc = doctors[index];
                  return Row(
                    spacing: 10,
                    children: [
                      CachedNetworkImage(
                        imageUrl: doc['image'],
                        width: 200,
                        height: 180,
                      ),
                      Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doc['name'],
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(doc['speciality'],
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Row(
                            spacing: 10,
                            children: [
                              CachedNetworkImage(
                                imageUrl:
                                    'https://lpuqhsgcbjjrbbocljqy.supabase.co/storage/v1/object/public/images/icons/star.png',
                                width: 20,
                                height: 20,
                              ),
                              Text(doc['evaluation']),
                            ],
                          )
                        ],
                      )
                    ],
                  );
                });
          }),
    );
  }
}
