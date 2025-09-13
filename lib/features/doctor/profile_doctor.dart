import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_care/core/routing/appRouter.dart';
import 'package:doc_care/features/chat/repo/room.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileDoctor extends StatefulWidget {
  final Map<String, dynamic> spec;

  const ProfileDoctor({super.key, required this.spec});

  @override
  State<ProfileDoctor> createState() => _ProfileDoctorState();
}

class _ProfileDoctorState extends State<ProfileDoctor> {
  // ignore: unused_field
  GoogleMapController? _mapController;

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;

    // تحديد إحداثيات الخريطة من بيانات الدكتور
    final CameraPosition _kGooglePlex = CameraPosition(
      target: LatLng(
        double.tryParse(spec['lat']?.toString() ?? '') ??
            37.42796133580664, // fallback
        double.tryParse(spec['lng']?.toString() ?? '') ??
            -122.085749655962, // fallback
      ),
      zoom: 14.4746,
    );

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(spec['name'] ?? "Unknown"),
              IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz))
            ],
          ),
        ),
        body: Column(
          children: [
            Row(
              children: [
                CachedNetworkImage(
                  imageUrl: spec['image'] ?? "",
                  width: 160,
                  height: 180,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      spec['name'] ?? "",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      spec['speciality'] ?? "",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        CachedNetworkImage(
                          imageUrl:
                              'https://lpuqhsgcbjjrbbocljqy.supabase.co/storage/v1/object/public/images/icons/star.png',
                          width: 20,
                          height: 20,
                        ),
                        const SizedBox(width: 5),
                        Text(spec['evaluation']?.toString() ?? "0"),
                      ],
                    ),
                    Text(spec['price']?.toString() ?? ""),
                    Row(
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF247CFF),
                          ),
                          onPressed: () {
                            context.push(Approuter.appointment, extra: spec);
                          },
                          child: const Text(
                            'Make Appointment',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        IconButton(
                          onPressed: () async {
                            final supabase = Supabase.instance.client;
                            final currentUser = supabase.auth.currentUser;
                            if (currentUser == null) return;

                            final uid = spec['id']?.toString();
                            final name = (spec['name'] ?? 'Unknown').toString();
                            final image = (spec['image'] ?? '').toString();
                            if (uid == null) return;

                            final room = await Roomrepo().getOrCreateRoom(
                              myId: currentUser.id,
                              otherId: uid,
                              name: name,
                              image: image,
                            );

                            if (!mounted) return;
                            context.push(Approuter.chatscreen, extra: room);
                          },
                          icon: const Icon(
                            Icons.chat,
                            size: 35,
                            color: Color(0xFF247CFF),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ],
            ),
            TabBar(
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.black,
              indicatorColor: Colors.blue,
              tabs: const [
                Tab(text: "About"),
                Tab(text: "Location"),
                Tab(text: "Reviews"),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // Tab 1: About
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("About me",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 8),
                        Text(
                            "Dr. Jenny Watson is the top most Immunologists specialist in Christ Hospital at London. She achieved several awards for her wonderful contribution in medical field. She is available for private consultation."),
                        SizedBox(height: 16),
                        Text("Working Time",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 8),
                        Text("Monday - Friday, 08.00 AM - 20.00 PM"),
                        SizedBox(height: 16),
                        Text("STR",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 8),
                        Text("4726482464"),
                        SizedBox(height: 16),
                        Text("Pengalaman Praktik",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 8),
                        Text("RSPAD Gatot Soebroto"),
                        Text("2017 - sekarang"),
                      ],
                    ),
                  ),

                  // Tab 2: Location
                  GoogleMap(
                    mapType: MapType.normal,
                    initialCameraPosition: _kGooglePlex,
                    onMapCreated: (controller) {
                      _mapController = controller;
                    },
                  ),

                  // Tab 3: Reviews

                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF247CFF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.white,
                          shape: const RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          builder: (ctx) {
                            final TextEditingController reviewCtrl =
                                TextEditingController();
                            int rating = 0;

                            return Padding(
                              padding: EdgeInsets.only(
                                left: 20,
                                right: 20,
                                top: 12,
                                bottom:
                                    MediaQuery.of(ctx).viewInsets.bottom + 20,
                              ),
                              child: StatefulBuilder(
                                builder: (context, setState) {
                                  return Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 40,
                                        height: 5,
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade300,
                                          borderRadius:
                                              BorderRadius.circular(3),
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      const Text(
                                        "Give Rate",
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 12),
                                      Divider(
                                          height: 1,
                                          color: Colors.grey.shade300),
                                      const SizedBox(height: 16),

                                      // النجوم
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: List.generate(5, (i) {
                                          final idx = i + 1;
                                          final filled = idx <= rating;
                                          return IconButton(
                                            iconSize: 36,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 4),
                                            onPressed: () =>
                                                setState(() => rating = idx),
                                            icon: Icon(
                                              filled
                                                  ? Icons.star
                                                  : Icons.star_border,
                                              color: filled
                                                  ? Colors.amber
                                                  : Colors.grey.shade300,
                                            ),
                                          );
                                        }),
                                      ),

                                      const SizedBox(height: 8),
                                      const Text(
                                        "Share your feedback about\nthe doctor",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(color: Colors.black54),
                                      ),

                                      const SizedBox(height: 16),

                                      // صندوق النص
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade100,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12),
                                        child: TextField(
                                          controller: reviewCtrl,
                                          minLines: 4,
                                          maxLines: 6,
                                          decoration: const InputDecoration(
                                            hintText: "Your review",
                                            border: InputBorder.none,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 20),

                                      // زر Done
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xFF247CFF),
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 14),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                          ),
                                          onPressed: rating == 0
                                              ? null
                                              : () {
                                                  // TODO: احفظ الريفيو في قاعدة البيانات (مثلاً Supabase)
                                                  Navigator.of(context).pop();
                                                },
                                          child: const Text(
                                            "Done",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                    ],
                                  );
                                },
                              ),
                            );
                          },
                        );
                      },
                      child: const Text("Give Rate",
                          style: TextStyle(color: Colors.white)),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
