import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Calendar extends StatelessWidget {
  const Calendar({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    Future<List<dynamic>> fetchMyAppointmentPending() async {
      final respon = await supabase
          .from('appointment')
          .select()
          .eq('uid', supabase.auth.currentUser!.id)
          .eq('status', 'Pending');
      return respon;
    }

    Future<List<dynamic>> fetchMyAppointmentCompleted() async {
      final respon = await supabase
          .from('appointment')
          .select()
          .eq('uid', supabase.auth.currentUser!.id)
          .eq('status', 'Completed');
      return respon;
    }

    Future<List<dynamic>> fetchMyAppointmentCancelled() async {
      final respon = await supabase
          .from('appointment')
          .select()
          .eq('uid', supabase.auth.currentUser!.id)
          .eq('status', 'Cancel');
      return respon;
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.white,
            title: Row(
              spacing: 10,
              children: [
                Icon(Icons.calendar_month),
                Text(
                  'My Appointment',
                  style: TextStyle(fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
          body: Column(
            children: [
              TabBar(
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.black,
                indicatorColor: Colors.blue,
                tabs: [
                  Tab(text: "Pending"),
                  Tab(text: "Completed"),
                  Tab(text: "Cancelled"),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    // Tab 1: Pending
                    FutureBuilder(
                        future: fetchMyAppointmentPending(),
                        builder: (context, res) {
                          if (res.connectionState == ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          }
                          if (res.hasError) {
                            return Center(child: Text('${res.error}'));
                          }
                          final myAppointment = res.data ?? [];
                          if (myAppointment.isEmpty) {
                            return Center(
                              child:
                                  Text('There is No Appointment For You Yet'),
                            );
                          }
                          return ListView.builder(
                              itemCount: myAppointment.length,
                              itemBuilder: (context, index) {
                                final appointment = myAppointment[index];
                                return Card(
                                  color: Colors.white,
                                  margin: EdgeInsets.all(20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    spacing: 10,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          CachedNetworkImage(
                                            imageUrl: appointment['image'],
                                            width: 80,
                                            height: 80,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                appointment['name'],
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              Text(appointment['speciality'],
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold)),
                                              Text(
                                                  '${appointment['date']} | ${appointment['time']} ',
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold)),
                                            ],
                                          ),
                                          IconButton(
                                            onPressed: () async {
                                              context.push(Approuter.chatscreen,
                                                  extra: appointment);
                                            },
                                            icon: const Icon(Icons.chat,
                                                color: Color(0xFF247CFF)),
                                          )
                                        ],
                                      ),
                                      line(),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        spacing: 10,
                                        children: [
                                          ElevatedButton(
                                            onPressed: () async {
                                              final supabase =
                                                  Supabase.instance.client;
                                              await supabase
                                                  .from('appointment')
                                                  .update({
                                                'status': 'Cancel'
                                              }).eq('id', appointment['id']);
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(SnackBar(
                                                      content: Text(
                                                          'Appointment Has Been Cancelled')));
                                            },
                                            child: Text(
                                              'Cancel Appointment',
                                              style: TextStyle(
                                                  color: Colors.white),
                                            ),
                                            style: ElevatedButton.styleFrom(
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12)),
                                                backgroundColor:
                                                    Color(0xFF247CFF),
                                                fixedSize: Size(190, 40)),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              context.push(
                                                  Approuter.appointment,
                                                  extra: appointment);
                                            },
                                            child: Text(
                                              'Reschedule',
                                              style: TextStyle(
                                                  color: Colors.white),
                                            ),
                                            style: ElevatedButton.styleFrom(
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12)),
                                                backgroundColor:
                                                    Color(0xFF247CFF),
                                                fixedSize: Size(160, 40)),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      )
                                    ],
                                  ),
                                );
                              });
                        }),

                    // Tab 2: Completed
                    FutureBuilder(
                        future: fetchMyAppointmentCompleted(),
                        builder: (context, res) {
                          if (res.connectionState == ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          }
                          if (res.hasError) {
                            return Center(child: Text('${res.error}'));
                          }
                          final myAppointment = res.data ?? [];
                          if (myAppointment.isEmpty) {
                            return Center(
                              child: Text(
                                  'There is No Appointment Completed For You Yet'),
                            );
                          }
                          return ListView.builder(
                              itemCount: myAppointment.length,
                              itemBuilder: (context, index) {
                                final appointment = myAppointment[index];
                                return Card(
                                  color: Colors.white,
                                  margin: EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            children: [
                                              Text(
                                                ' Appointment ${appointment['status']}',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: appointment[
                                                              'status'] ==
                                                          'Completed'
                                                      ? Colors.green
                                                      : appointment['status'] ==
                                                              'Cancel'
                                                          ? Colors.red
                                                          : Colors.grey,
                                                ),
                                              ),
                                              Text(
                                                  '${appointment['date']} | ${appointment['time']} ',
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold)),
                                            ],
                                          ),
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(Icons.more_vert))
                                        ],
                                      ),
                                      line(),
                                      Row(
                                        children: [
                                          CachedNetworkImage(
                                            imageUrl: appointment['image'],
                                            width: 80,
                                            height: 80,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                appointment['name'],
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              Text(appointment['speciality'],
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              });
                        }),

                    // Tab 3: Cancelled
                    FutureBuilder(
                        future: fetchMyAppointmentCancelled(),
                        builder: (context, res) {
                          if (res.connectionState == ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          }
                          if (res.hasError) {
                            return Center(child: Text('${res.error}'));
                          }
                          final myAppointment = res.data ?? [];
                          if (myAppointment.isEmpty) {
                            return Center(
                              child: Text(
                                  'There is No Appointment Cancelled For You Yet'),
                            );
                          }
                          return ListView.builder(
                              itemCount: myAppointment.length,
                              itemBuilder: (context, index) {
                                final appointment = myAppointment[index];
                                return Card(
                                  color: Colors.white,
                                  margin: EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            children: [
                                              Text(
                                                ' Appointment ${appointment['status']}',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: appointment[
                                                              'status'] ==
                                                          'Pending'
                                                      ? Colors.green
                                                      : appointment['status'] ==
                                                              'Cancel'
                                                          ? Colors.red
                                                          : Colors.grey,
                                                ),
                                              ),
                                              Text(
                                                  '${appointment['date']} | ${appointment['time']} ',
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold)),
                                            ],
                                          ),
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(Icons.more_vert))
                                        ],
                                      ),
                                      line(),
                                      Row(
                                        children: [
                                          CachedNetworkImage(
                                            imageUrl: appointment['image'],
                                            width: 80,
                                            height: 80,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                appointment['name'],
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              Text(appointment['speciality'],
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              });
                        }),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}

Widget line() {
  return Container(
    width: 350,
    height: 2,
    color: Colors.grey[300],
  );
}
