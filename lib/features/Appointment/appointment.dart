import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Appointment extends StatefulWidget {
  final Map<String, dynamic> spec;
  const Appointment({super.key, required this.spec});

  @override
  State<Appointment> createState() => _AppointmentState();
}

class _AppointmentState extends State<Appointment> {
  int currentStep = 1;
  int selectedDateIndex = 2;
  int? selectedTimeIndex = 1;
  String appointmentType = "In Person";

  String paymentMethod = "Credit Card";
  String selectedCard = "Master Card";

  final List<String> dates = [
    "Sunday",
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday"
  ];
  final List<String> times = [
    "08.00 AM",
    "08.30 AM",
    "09.00 AM",
    "09.30 AM",
    "10.00 AM",
    "11.00 AM",
    "11.30 AM",
    "12.00 PM",
    "12.30 PM",
    "1.00 PM",
  ];

  final List<String> types = ["In Person", "Phone", "Video"];

  final List<String> creditCards = [
    "Master Card",
    "Visa",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Book Appointment",
            style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// --- Step Indicator with labels ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                stepWithLabel(1, "Date & Time", currentStep),
                line(),
                stepWithLabel(2, "Payment", currentStep),
                line(),
                stepWithLabel(3, "Summary", currentStep),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: _buildStepContent(),
            ),

            Row(
              children: [
                if (currentStep > 1)
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: Color(0xFF247CFF)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          if (currentStep > 1) {
                            currentStep--;
                          }
                        });
                      },
                      child: const Text(
                        "Back",
                        style: TextStyle(
                          color: Color(0xFF247CFF),
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                if (currentStep > 1) const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF247CFF),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      if (currentStep < 3) {
                        setState(() {
                          currentStep++;
                        });
                      } else {
                        final supabase = Supabase.instance.client;

                        await supabase.from('appointment').insert({
                          'uid': supabase.auth.currentUser!.id,
                          'name': widget.spec['name'],
                          'speciality': widget.spec['speciality'],
                          'date': dates[selectedDateIndex],
                          'time': times[selectedTimeIndex ?? 0],
                          'type': appointmentType,
                          'payment_method': paymentMethod,
                          'price': widget.spec['price'],
                          'image': widget.spec['image']
                        });

                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.green,
                              content: Text("Appointment Booked Successfully!"),
                            ),
                          );
                        }
                        context.go(Approuter.main);
                      }
                    },
                    child: Text(
                      currentStep < 3 ? "Continue" : "Confirm",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    if (currentStep == 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Appointment Type",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: types.map((type) {
              bool isSelected = appointmentType == type;
              return ChoiceChip(
                label: Text(type),
                selected: isSelected,
                onSelected: (_) {
                  setState(() {
                    appointmentType = type;
                  });
                },
                selectedColor: const Color(0xFF247CFF),
                backgroundColor: Colors.grey[200],
                labelStyle:
                    TextStyle(color: isSelected ? Colors.white : Colors.black),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Select Date",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("Set Manual",
                  style: TextStyle(color: Color(0xFF247CFF), fontSize: 14)),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: dates.length,
              itemBuilder: (context, index) {
                bool isSelected = selectedDateIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedDateIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF247CFF)
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        dates[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          const Text("Available Time",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: times.length,
              itemBuilder: (context, index) {
                bool isSelected = selectedTimeIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedTimeIndex = index;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF247CFF)
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        times[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    } else if (currentStep == 2) {
      /// --- الخطوة الثانية (وسيلة الدفع) ---
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Payment Option",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          RadioListTile(
            value: "Cash",
            groupValue: paymentMethod,
            activeColor: Color(0xFF247CFF),
            onChanged: (value) {
              setState(() {
                paymentMethod = value.toString();
              });
            },
            title: const Text("Cash"),
          ),
          RadioListTile(
            value: "Credit Card",
            groupValue: paymentMethod,
            activeColor: Color(0xFF247CFF),
            onChanged: (value) {
              setState(() {
                paymentMethod = value.toString();
              });
            },
            title: const Text("Credit Card"),
          ),
          if (paymentMethod == "Credit Card")
            Column(
              children: creditCards.map((card) {
                String logoUrl = "";

                if (card.contains("Master Card")) {
                  logoUrl =
                      "https://lpuqhsgcbjjrbbocljqy.supabase.co/storage/v1/object/public/images/icons/Mastercard-logo.png";
                } else if (card.contains("Visa")) {
                  logoUrl =
                      "https://lpuqhsgcbjjrbbocljqy.supabase.co/storage/v1/object/public/images/icons/Visa_logo.png";
                }

                return ListTile(
                  leading: CachedNetworkImage(
                    width: 50,
                    height: 50,
                    imageUrl: logoUrl,
                  ),
                  title: Text(card),
                  trailing: Radio<String>(
                    value: card,
                    groupValue: selectedCard,
                    activeColor: Color(0xFF247CFF),
                    onChanged: (value) {
                      setState(() {
                        selectedCard = value!;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          RadioListTile(
            value: "Apple Pay",
            groupValue: paymentMethod,
            activeColor: Color(0xFF247CFF),
            onChanged: (value) {
              setState(() {
                paymentMethod = value.toString();
              });
            },
            title: const Text("Apple Pay"),
          ),
          RadioListTile(
            value: "Paypal",
            groupValue: paymentMethod,
            activeColor: Color(0xFF247CFF),
            onChanged: (value) {
              setState(() {
                paymentMethod = value.toString();
              });
            },
            title: const Text("Paypal"),
          ),
        ],
      );
    } else {
      /// --- الخطوة الثالثة (الملخص) ---
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Summary",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Text('Doctor Name : ${widget.spec['name']}'),
          Text('Doctor Speciality : ${widget.spec['speciality']}'),
          Text("Date: ${dates[selectedDateIndex]}"),
          Text("Time: ${times[selectedTimeIndex ?? 0]}"),
          Text("Type: $appointmentType"),
          const SizedBox(height: 20),
          Text("Payment: $paymentMethod"),
          if (paymentMethod == "Credit Card") Text("Card: $selectedCard"),
          Text('Price : ${widget.spec['price']}')
        ],
      );
    }
  }

  /// --- Step Circle with Label ---
  Widget stepWithLabel(int step, String label, int currentStep) {
    bool isCompleted = step < currentStep;
    bool isCurrent = step == currentStep;

    Color circleColor;
    Color textColor;

    if (isCompleted) {
      circleColor = Colors.green;
      textColor = Colors.green;
    } else if (isCurrent) {
      circleColor = const Color(0xFF247CFF);
      textColor = const Color(0xFF247CFF);
    } else {
      circleColor = Colors.grey[300]!;
      textColor = Colors.black54;
    }

    return Column(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: circleColor,
          child: isCompleted
              ? const Icon(Icons.check, color: Colors.white, size: 18)
              : Text(
                  "$step",
                  style: TextStyle(
                    color: isCurrent ? Colors.white : Colors.black,
                    fontSize: 14,
                  ),
                ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
      ],
    );
  }

  Widget line() {
    return Container(
      width: 40,
      height: 2,
      color: Colors.grey[300],
    );
  }
}
