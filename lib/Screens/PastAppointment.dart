// import 'package:doctor_appointment/Screens/ChatScreen.dart';
// import 'package:flutter/material.dart';

// class PastAppointment extends StatelessWidget {
//   const PastAppointment({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [Color(0xFF0B0B0B), Color(0xFF013220)],
//         ),
//       ),
//       child: Scaffold(
//         backgroundColor: Colors.transparent,

//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
//             onPressed: () => Navigator.pop(context),
//           ),
//           title: const Text(
//             "Past Appointments",
//             style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//           ),
//           centerTitle: true,
//         ),

//         body: Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
//                 children: const [
//                   AppointmentCard(
//                     name: "Dr. Sarah Smith",
//                     specialty: "Cardiologist",
//                     date: "Oct 24, 2023 • 10:00 AM",
//                     status: AppointmentStatus.completed,
//                     imagepath: 'assets/image/reena.jpg',
//                   ),
//                   AppointmentCard(
//                     name: "Dr. John Doe",
//                     specialty: "General Practitioner",
//                     date: "Sep 12, 2023 • 2:30 PM",
//                     status: AppointmentStatus.missed,
//                     imagepath: 'assets/image/doctor2.jpg',
//                   ),
//                   AppointmentCard(
//                     name: "Dr. Emily Yu",
//                     specialty: "Dermatologist",
//                     date: "Aug 05, 2023 • 9:15 AM",
//                     status: AppointmentStatus.completed,
//                     imagepath: 'assets/image/girl.jpg',
//                   ),
//                   AppointmentCard(
//                     name: "Dr. Michael Brown",
//                     specialty: "Neurologist",
//                     date: "Jul 18, 2023 • 11:45 AM",
//                     status: AppointmentStatus.cancelled,
//                     imagepath: 'assets/image/brown.jpg',
//                   ),
//                   SizedBox(height: 24),
//                   Center(
//                     child: Column(
//                       children: [
//                         Icon(Icons.history, color: Colors.grey),
//                         SizedBox(height: 4),
//                         Text(
//                           "No more past appointments",
//                           style: TextStyle(color: Colors.grey, fontSize: 12),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),

//         floatingActionButton: FloatingActionButton(
//           backgroundColor: const Color(0xFF38E07B),
//           onPressed: () {},
//           child: const Icon(Icons.add, color: Colors.black),
//         ),

//         bottomNavigationBar: const _BottomNav(),
//       ),
//     );
//   }
// }

// enum AppointmentStatus { completed, missed, cancelled }

// class AppointmentCard extends StatelessWidget {
//   final String name;
//   final String specialty;
//   final String date;
//   final AppointmentStatus status;
//   final String imagepath;

//   const AppointmentCard({
//     super.key,
//     required this.name,
//     required this.specialty,
//     required this.date,
//     required this.status,
//     required this.imagepath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     Color statusColor;
//     String statusText;
//     IconData icon;

//     switch (status) {
//       case AppointmentStatus.completed:
//         statusColor = Colors.green;
//         statusText = "Completed";
//         icon = Icons.check_circle;
//         break;
//       case AppointmentStatus.missed:
//         statusColor = Colors.red;
//         statusText = "Missed";
//         icon = Icons.error;
//         break;
//       case AppointmentStatus.cancelled:
//         statusColor = Colors.grey;
//         statusText = "Cancelled";
//         icon = Icons.cancel;
//         break;
//     }

//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Colors.black.withOpacity(0.75),
//             const Color(0xFF013220).withOpacity(0.85),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFF38E07B).withOpacity(0.15)),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 28,
//                 backgroundImage: AssetImage(imagepath),
//                 backgroundColor: Colors.grey[800],
//                 child: ClipOval(
//                   child: Image.asset(
//                     imagepath,
//                     fit: BoxFit.cover,
//                     width: 56,
//                     height: 56,
//                     errorBuilder: (context, error, stackTrace) {
//                       return const Icon(
//                         Icons.person,
//                         size: 32,
//                         color: Colors.white,
//                       );
//                     },
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       name,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: Colors.white,
//                       ),
//                     ),
//                     Text(
//                       specialty,
//                       style: const TextStyle(fontSize: 12, color: Colors.grey),
//                     ),
//                     const SizedBox(height: 4),
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.calendar_today,
//                           size: 14,
//                           color: statusColor,
//                         ),
//                         const SizedBox(width: 4),
//                         Text(
//                           date,
//                           style: const TextStyle(
//                             fontSize: 13,
//                             color: Colors.white70,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 16),
//           const Divider(height: 24, color: Colors.white12),
//           const SizedBox(height: 12),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               TextButton(
//                 onPressed: () {},
//                 child: Text(
//                   status == AppointmentStatus.missed
//                       ? "Reschedule"
//                       : "View Details",
//                   style: const TextStyle(color: Color(0xFF38E07B)),
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 12,
//                   vertical: 4,
//                 ),
//                 decoration: BoxDecoration(
//                   color: statusColor.withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(icon, size: 16, color: statusColor),
//                     const SizedBox(width: 4),
//                     Text(
//                       statusText,
//                       style: TextStyle(
//                         color: statusColor,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _BottomNav extends StatelessWidget {
//   const _BottomNav();

  


//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [Color(0xFF0B0B0B), Color(0xFF013220)],
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 10,
//             offset: const Offset(0, -2),
//           ),
//         ],
//       ),
//       child: BottomNavigationBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         type: BottomNavigationBarType.fixed,
//         currentIndex: 2,
//         selectedItemColor: const Color(0xFF38E07B),
//         unselectedItemColor: Colors.grey,
//         onTap: (index) {
//           if (index == 4) {
//             // Chat icon tapped
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) => const PatientEnquiries(),
//               ),
//             );
//           }
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calendar_month),
//             label: "Apps",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.notifications),
//             label: "Alerts",
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//           BottomNavigationBarItem(icon: Icon(Icons.chat), label: "chat"),
//         ],
//       ),
//     );
//   }
// }
import 'package:doctor_appointment/Screens/ChatScreen.dart';
import 'package:doctor_appointment/Screens/Notifications.dart';
import 'package:doctor_appointment/Screens/PatientProfile.dart';
import 'package:doctor_appointment/Screens/BookAppointment.dart';
import 'package:doctor_appointment/Screens/LoginScreen.dart';
import 'package:flutter/material.dart';

class PastAppointment extends StatelessWidget {
  const PastAppointment({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0B0B0B), Color(0xFF013220)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "Past Appointments",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
                children: const [
                  AppointmentCard(
                    name: "Dr. Sarah Smith",
                    specialty: "Cardiologist",
                    date: "Oct 24, 2023 • 10:00 AM",
                    status: AppointmentStatus.completed,
                    imagepath: 'assets/images/reena.png',
                  ),
                  AppointmentCard(
                    name: "Dr. John Doe",
                    specialty: "General Practitioner",
                    date: "Sep 12, 2023 • 2:30 PM",
                    status: AppointmentStatus.missed,
                    imagepath: 'assets/images/doctor.png',
                  ),
                  AppointmentCard(
                    name: "Dr. Emily Yu",
                    specialty: "Dermatologist",
                    date: "Aug 05, 2023 • 9:15 AM",
                    status: AppointmentStatus.completed,
                    imagepath: 'assets/images/raviani.png',
                  ),
                  AppointmentCard(
                    name: "Dr. Michael Brown",
                    specialty: "Neurologist",
                    date: "Jul 18, 2023 • 11:45 AM",
                    status: AppointmentStatus.cancelled,
                    imagepath: 'assets/images/Patient.png',
                  ),
                  SizedBox(height: 24),
                  Center(
                    child: Column(
                      children: [
                        Icon(Icons.history, color: Colors.grey),
                        SizedBox(height: 4),
                        Text(
                          "No more past appointments",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xFF38E07B),
          onPressed: () {},
          child: const Icon(Icons.add, color: Colors.black),
        ),
        bottomNavigationBar: _BottomNav(context: context),
      ),
    );
  }
}

enum AppointmentStatus { completed, missed, cancelled }

class AppointmentCard extends StatelessWidget {
  final String name;
  final String specialty;
  final String date;
  final AppointmentStatus status;
  final String imagepath;

  const AppointmentCard({
    super.key,
    required this.name,
    required this.specialty,
    required this.date,
    required this.status,
    required this.imagepath,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String statusText;
    IconData icon;

    switch (status) {
      case AppointmentStatus.completed:
        statusColor = Colors.green;
        statusText = "Completed";
        icon = Icons.check_circle;
        break;
      case AppointmentStatus.missed:
        statusColor = Colors.red;
        statusText = "Missed";
        icon = Icons.error;
        break;
      case AppointmentStatus.cancelled:
        statusColor = Colors.grey;
        statusText = "Cancelled";
        icon = Icons.cancel;
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black.withOpacity(0.75),
            const Color(0xFF013220).withOpacity(0.85),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF38E07B).withOpacity(0.15)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: AssetImage(imagepath),
                backgroundColor: Colors.grey[800],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      specialty,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 14,
                          color: statusColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          date,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 24, color: Colors.white12),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {},
                child: Text(
                  status == AppointmentStatus.missed ? "Reschedule" : "View Details",
                  style: const TextStyle(color: Color(0xFF38E07B)),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(icon, size: 16, color: statusColor),
                    const SizedBox(width: 4),
                    Text(
                      statusText,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final BuildContext context;

  const _BottomNav({required this.context});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0B0B0B), Color(0xFF013220)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        currentIndex: 1,
        selectedItemColor: const Color(0xFF38E07B),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const BookAppointment(),
              ),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const PatientProfile(),
              ),
            );
          } else if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const PatientEnquiries(),
              ),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const NotificationsPage(),
              ),
            );
          } else if (index == 5) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Apps"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Alerts"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "chat"),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: "Logout"),
        ],
      ),
    );
  }
}