// import 'package:doctor_appointment/Screens/ChatScreen.dart';
// import 'package:doctor_appointment/Screens/Notifications.dart';
// import 'package:doctor_appointment/Screens/PatientProfile.dart';
// import 'package:doctor_appointment/widgets/k_toggle_button.dart';
// import 'package:flutter/material.dart';

// class BookAppointment extends StatefulWidget {
//   const BookAppointment({super.key});

//   @override
//   State<BookAppointment> createState() => _BookAppointmentState();
// }

// class _BookAppointmentState extends State<BookAppointment> {
//   bool isUpcoming = true;
//   int selectedDateIndex = 0;
//   int selectedTimeIndex = -1;

//   final List<String> dates = ['12', '13', '14', '15', '16', '17', '18'];
//   final List<String> weekdays = [ 'Mon','Tue','Wed','Thu','Fri', 'Sat', 'Sun',];
//   final List<String> times = ['09:00 AM', '09:30 AM', '10:00 AM', '11:15 AM'];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 1, 19, 9),

//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 24),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 10),

//               // Title
//               Row(
//                 children: [
//                   IconButton(
//                     icon: const Icon(
//                       Icons.arrow_back_ios_new,
//                       color: Colors.white,
//                       size: 20,
//                     ),
//                     onPressed: () => Navigator.pop(context),
//                   ),
//                   const Spacer(),
//                   const Text(
//                     'Book Appointment',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const Spacer(),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               // Upcoming / Past
//               Container(
//                 padding: const EdgeInsets.all(4),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade300,
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: Row(
//                   children: [
//                     KToggleButton(
//                       text: "Upcoming",
//                       isActive: isUpcoming,
//                       onTap: () => setState(() => isUpcoming = true),
//                     ),
//                     KToggleButton(
//                       text: "Past",
//                       isActive: !isUpcoming,
//                       onTap: () => setState(() => isUpcoming = false),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // Month
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: const [
//                   Text(
//                     "October",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Icon(Icons.calendar_month, color: Colors.white),
//                 ],
//               ),

//               const SizedBox(height: 15),

//               // Dates
//               SizedBox(
//                 height: 75,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: dates.length,
//                   itemBuilder: (context, index) {
//                     final isSelected = index == selectedDateIndex;

//                     return GestureDetector(
//                       onTap: () => setState(() => selectedDateIndex = index),
//                       child: Container(
//                         width: 60,
//                         margin: const EdgeInsets.only(right: 12),
//                         decoration: BoxDecoration(
//                           color: isSelected
//                               ? const Color(0xFF30E87A)
//                               : Colors.white,
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               dates[index],
//                               style: TextStyle(
//                                 color:
//                                     isSelected ? Colors.black : Colors.black87,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 6),
//                             Text(
//                               weekdays[index],
//                               style: TextStyle(
//                                 color:
//                                     isSelected ? Colors.black : Colors.black54,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               const SizedBox(height: 24),

//               const Text(
//                 "Available Doctors",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),

//               const SizedBox(height: 15),

//               _doctorCard(
//                 name: "Dr. Sarah Smith",
//                 specialization: "Cardiologist",
//                 rating: "4.9",
//                 distance: "1.2 km",
//                 slots: times,
//                 image: Image.asset('assets/images/reena.png'),
//               ),

//               const SizedBox(height: 16),

//               _doctorCard(
//                 name: "Dr. Mark Davis",
//                 specialization: "General Practitioner",
//                 rating: "4.7",
//                 distance: "3.5 km",
//                 slots: ['02:00 PM', '02:30 PM', '04:45 PM'],
//                 image: Image.asset('assets/images/raviani.png'),
//               ),

//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),

//       // BottomNavigationBar 
//       bottomNavigationBar: _bottomNav(),
//     );
//   }

//   Widget _doctorCard({
//     required String name,
//     required String specialization,
//     required String rating,
//     required String distance,
//     required List<String> slots,
//     required Image image,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 28,
//                 backgroundImage: image.image,
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       name,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       specialization,
//                       style: TextStyle(color: Colors.grey[600]),
//                     ),
//                     Text("• $distance",
//                         style: const TextStyle(fontSize: 12)),
//                   ],
//                 ),
//               ),
//               Row(
//                 children: [
//                   const Icon(Icons.star,
//                       color: Colors.orange, size: 16),
//                   Text(rating),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Wrap(
//             spacing: 8,
//             children: List.generate(slots.length, (index) {
//               final isSelected = index == selectedTimeIndex;
//               return ChoiceChip(
//                 label: Text(
//                   slots[index],
//                   style: TextStyle(
//                     color: isSelected ? Colors.black : Colors.black87,
//                   ),
//                 ),
//                 selected: isSelected,
//                 selectedColor:
//                     const Color.fromARGB(255, 31, 182, 91),
//                 backgroundColor: Colors.grey.shade200,
//                 onSelected: (_) =>
//                     setState(() => selectedTimeIndex = index),
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }

//   // bottom navigation bar
//   Widget _bottomNav() {
//     return BottomNavigationBar(
//       currentIndex: 3,
//       selectedItemColor: const Color(0xFF36E27B),
//       unselectedItemColor: Colors.grey,
//       onTap: (index){
//         if(index == 3){
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const PatientProfile()),
//           );
//         }
      
//       else if (index == 4) {
//         // Chat
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => const PatientEnquiries(),
//           ),
//         );
//       }
//        else if (index == 2) {
//         // Chat
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => const NotificationsPage(),
//           ),
//         );
//       }

//     },
//       items: const [
//         BottomNavigationBarItem(
//           icon: Icon(Icons.home),
//           label: 'Home',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.calendar_month),
//           label: 'Calendar',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.notifications),
//           label: 'Alerts',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.person),
//           label: 'Profile',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.chat),
//           label: 'Chats',
//         ),
//       ],
//     );
//   }
// }
// ==================== 3. BookAppointment.dart ====================

import 'package:doctor_appointment/Screens/ChatScreen.dart';
import 'package:doctor_appointment/Screens/Notifications.dart';
import 'package:doctor_appointment/Screens/PatientProfile.dart';
import 'package:doctor_appointment/Screens/PastAppointment.dart';
import 'package:doctor_appointment/Screens/LoginScreen.dart';
import 'package:doctor_appointment/widgets/k_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BookAppointment extends StatefulWidget {
  const BookAppointment({super.key});

  @override
  State<BookAppointment> createState() => _BookAppointmentState();
}

class _BookAppointmentState extends State<BookAppointment> {
  bool isUpcoming = true;
  int selectedDateIndex = 0;
  int selectedTimeIndex = -1;
  
  late List<DateTime> upcomingDates;
  late List<String> weekdays;
  late String monthYear;

  final List<String> times = ['09:00 AM', '09:30 AM', '10:00 AM', '11:15 AM'];

  @override
  void initState() {
    super.initState();
    _generateUpcomingDates();
  }

  void _generateUpcomingDates() {
    upcomingDates = [];
    weekdays = [];
    
    // Generate next 7 days starting from today
    DateTime now = DateTime.now();
    for (int i = 0; i < 7; i++) {
      DateTime date = now.add(Duration(days: i));
      upcomingDates.add(date);
      weekdays.add(DateFormat('EEE').format(date)); // Mon, Tue, Wed, etc.
    }
    
    // Set initial month-year
    _updateMonthYear(upcomingDates[0]);
  }

  void _updateMonthYear(DateTime date) {
    monthYear = DateFormat('MMMM').format(date); // Get month name
  }

  Future<void> _showCalendarPicker(BuildContext context) async {
    // Start with 2026
    DateTime selectedDate = DateTime(2026, 1, 1);
    
    showDialog(
      context: context,
      builder: (context) => _CalendarDialog(
        initialDate: selectedDate,
        onDateSelected: (DateTime date) {
          setState(() {
            upcomingDates = [];
            weekdays = [];
            
            // Generate 7 days from selected date
            for (int i = 0; i < 7; i++) {
              DateTime d = date.add(Duration(days: i));
              upcomingDates.add(d);
              weekdays.add(DateFormat('EEE').format(d));
            }
            
            _updateMonthYear(date);
            selectedDateIndex = 0;
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 1, 19, 9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    'Book Appointment',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    KToggleButton(
                      text: "Upcoming",
                      isActive: isUpcoming,
                      onTap: () {
                        setState(() => isUpcoming = true);
                      },
                    ),
                    KToggleButton(
                      text: "Past",
                      isActive: !isUpcoming,
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PastAppointment(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    monthYear,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _showCalendarPicker(context),
                    child: const Icon(Icons.calendar_month, color: Colors.white, size: 28),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              SizedBox(
                height: 75,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: upcomingDates.length,
                  itemBuilder: (context, index) {
                    final isSelected = index == selectedDateIndex;
                    final date = upcomingDates[index];
                    final day = DateFormat('dd').format(date); // Get day

                    return GestureDetector(
                      onTap: () => setState(() => selectedDateIndex = index),
                      child: Container(
                        width: 60,
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF30E87A) : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              day,
                              style: TextStyle(
                                color: isSelected ? Colors.black : Colors.black87,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              weekdays[index],
                              style: TextStyle(
                                color: isSelected ? Colors.black : Colors.black54,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "Available Doctors",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              _doctorCard(
                name: "Dr. Sarah Smith",
                specialization: "Cardiologist",
                rating: "4.9",
                distance: "1.2 km",
                slots: times,
                image: Image.asset('assets/images/reena.png'),
              ),
              const SizedBox(height: 16),
              _doctorCard(
                name: "Dr. Mark Davis",
                specialization: "General Practitioner",
                rating: "4.7",
                distance: "3.5 km",
                slots: ['02:00 PM', '02:30 PM', '04:45 PM'],
                image: Image.asset('assets/images/raviani.png'),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _bottomNav(),
    );
  }

  Widget _doctorCard({
    required String name,
    required String specialization,
    required String rating,
    required String distance,
    required List<String> slots,
    required Image image,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: image.image,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      specialization,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    Text("• $distance", style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.orange, size: 16),
                  Text(rating),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: List.generate(slots.length, (index) {
              final isSelected = index == selectedTimeIndex;
              return ChoiceChip(
                label: Text(
                  slots[index],
                  style: TextStyle(
                    color: isSelected ? Colors.black : Colors.black87,
                  ),
                ),
                selected: isSelected,
                selectedColor: const Color.fromARGB(255, 31, 182, 91),
                backgroundColor: Colors.grey.shade200,
                onSelected: (_) => setState(() => selectedTimeIndex = index),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: 1,
      selectedItemColor: const Color(0xFF36E27B),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PatientProfile()),
          );
        } else if (index == 4) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PatientEnquiries(),
            ),
          );
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NotificationsPage(),
            ),
          );
        } else if (index == 5) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
            (route) => false,
          );
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Calendar'),
        BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Alerts'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
        BottomNavigationBarItem(icon: Icon(Icons.logout), label: 'Logout'),
      ],
    );
  }
}

// Calendar Dialog Widget
class _CalendarDialog extends StatefulWidget {
  final DateTime initialDate;
  final Function(DateTime) onDateSelected;

  const _CalendarDialog({
    required this.initialDate,
    required this.onDateSelected,
  });

  @override
  State<_CalendarDialog> createState() => _CalendarDialogState();
}

class _CalendarDialogState extends State<_CalendarDialog> {
  late DateTime selectedDate;
  late int selectedMonth;
  late int selectedYear;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.initialDate;
    selectedMonth = selectedDate.month;
    selectedYear = selectedDate.year;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF0F2A1F),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Year selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    if (selectedYear > 2026) {
                      setState(() => selectedYear--);
                    }
                  },
                  child: const Icon(Icons.arrow_left, color: Colors.white),
                ),
                Text(
                  selectedYear.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (selectedYear < 2026) {
                      setState(() => selectedYear++);
                    }
                  },
                  child: const Icon(Icons.arrow_right, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Month grid
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.5,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                final month = index + 1;
                final isSelected = month == selectedMonth && selectedYear == selectedDate.year;
                final monthName = DateFormat('MMM').format(DateTime(2026, month));

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedMonth = month;
                      selectedDate = DateTime(selectedYear, month, 1);
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF30E87A) : Colors.transparent,
                      border: Border.all(
                        color: isSelected ? const Color(0xFF30E87A) : const Color(0xFF326747),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        monthName,
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            // Confirm button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  widget.onDateSelected(selectedDate);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF30E87A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Select Date',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}