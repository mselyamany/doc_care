import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Doctor extends StatelessWidget {
  final Map<String, dynamic> spec;

  const Doctor({super.key, required this.spec});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    Future<List<dynamic>> datadoctors() async {
      final response = await supabase
          .from('doctors')
          .select()
          .eq('speciality', spec['name']);
      return response;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text(spec['name']),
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
              return Center(
                  child: Text(
                "There are no doctors in this specialty yet",
                style: TextStyle(fontWeight: FontWeight.bold),
              ));
            }

            return ListView.builder(
                itemCount: doctors.length,
                itemBuilder: (conext, index) {
                  final doc = doctors[index];
                  return InkWell(
                    onTap: () {
                      context.push(Approuter.prodoctor, extra: doc);
                    },
                    child: Row(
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
                    ),
                  );
                });
          }),
    );
  }
}
