import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Speciality extends StatelessWidget {
  const Speciality({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    Future<List<dynamic>> dataspecialties() async {
      final response = await supabase.from('specialties').select();
      return response;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        title: Text('Doctor Speciality'),
      ),
      body: FutureBuilder(
          future: dataspecialties(),
          builder: (context, res) {
            if (res.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (res.hasError) {
              return Text('Error: ${res.error}');
            }

            final specialties = res.data ?? [];

            if (specialties.isEmpty) {
              return Center(child: Text("No specialties found"));
            }

            return GridView.builder(
                itemCount: specialties.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3),
                itemBuilder: (context, index) {
                  final spec = specialties[index];
                  return InkWell(
                    onTap: () {
                      context.push(Approuter.doctor, extra: spec);
                    },
                    child: Column(
                      children: [
                        CachedNetworkImage(
                          imageUrl: spec['image'],
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          spec['name'],
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                });
          }),
    );
  }
}
