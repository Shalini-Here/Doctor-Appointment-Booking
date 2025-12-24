 import 'package:doctor_appointment/Screens/LoginScreen.dart';
// import 'package:doctor_appointment/Screens/PatientProfile.dart';
//  import 'package:doctor_appointment/Screens/BookAppointment.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Doctor Appointment Booking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(    
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginScreen(),
    );
  }
}

