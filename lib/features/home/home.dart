import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    Future<List<dynamic>> datauser() async {
      final response = await supabase
          .from('userinfo')
          .select()
          .eq('uid', supabase.auth.currentUser!.id);
      return response;
    }

    Future<List<dynamic>> dataspecialties() async {
      final response = await supabase.from('specialties').select();
      return response;
    }

    Future<List<dynamic>> datadoctors() async {
      final response = await supabase.from('doctors').select();
      return response;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        title: FutureBuilder<List<dynamic>>(
            future: datauser(),
            builder: (context, res) {
              if (res.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
              }
              if (res.hasError) {
                return Text('${res.error}');
              }
              final userList = res.data ?? [];
              final username = userList.isNotEmpty
                  ? userList[0]['user_name'] ?? 'Guest'
                  : 'Guest';
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 10,
                        children: [
                          Text(
                            'Hi,',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            username,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                      Icon(Icons.notifications)
                    ],
                  ),
                  Text(
                    'How Are you Today?',
                    style: TextStyle(fontSize: 15, color: Colors.black54),
                  )
                ],
              );
            }),
      ),
      body: Column(
        children: [
          Container(
            height: 180,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF247CFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Book and\nschedule with\nnearest doctor',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.push(Approuter.map);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF247CFF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text('Find Nearby'),
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  'assets/images/doctor.png',
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.only(right: 20, left: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Doctor Speciality',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    context.push(Approuter.speciality);
                  },
                  child: Text(
                    'See All',
                    style: TextStyle(color: Color(0xFF247CFF)),
                  ),
                ),
              ],
            ),
          ),
          FutureBuilder(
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

                return SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: specialties.length,
                    itemBuilder: (context, index) {
                      final spec = specialties[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: InkWell(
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
                              const SizedBox(height: 5),
                              Text(
                                spec['name'],
                                style: const TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
          Container(
            padding: EdgeInsets.only(right: 20, left: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recommendation Doctor',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    context.push(Approuter.recdoctor);
                  },
                  child: Text(
                    'See All',
                    style: TextStyle(color: Color(0xFF247CFF)),
                  ),
                ),
              ],
            ),
          ),
          FutureBuilder(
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

                return Expanded(
                  child: ListView.builder(
                      itemCount: doctors.length,
                      itemBuilder: (conext, index) {
                        final doc = doctors[index];
                        return InkWell(
                          onTap: () {
                            conext.push(Approuter.prodoctor, extra: doc);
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
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Text(doc['speciality'],
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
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
                      }),
                );
              })
        ],
      ),
    );
  }
}
