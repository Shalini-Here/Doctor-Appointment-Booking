// import 'package:doctor_appointment/Screens/BookAppointment.dart';
// import 'package:doctor_appointment/Screens/RegistrationScreen.dart';
// import 'package:doctor_appointment/widgets/k_password_field.dart';
// import 'package:doctor_appointment/widgets/k_toggle_button.dart';
// import 'package:flutter/material.dart';
// import 'package:doctor_appointment/widgets/k_socialbutton.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   bool isPatient = true;
//   bool obscurePassword = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color.fromARGB(255, 2, 50, 27),
//               Color.fromARGB(255, 4, 36, 22),
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: Stack(
//             children: [
//               // Main Content (FIRST)
//               Center(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.symmetric(horizontal: 24),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       const SizedBox(height: 20),
//                       Container(
//                         padding: const EdgeInsets.all(14),
//                         decoration: BoxDecoration(
//                           color: Colors.green.withOpacity(0.2),
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: const CircleAvatar(
//                           radius: 20,
//                           backgroundColor: Colors.transparent,
//                           backgroundImage:
//                               AssetImage("assets/images/doctor.png"),
//                         ),
//                       ),
//                       const SizedBox(height: 24),
//                       const Text(
//                         "Welcome Back",
//                         style: TextStyle(
//                           fontSize: 26,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       const Text(
//                         "Manage your health journey securely.",
//                         style:
//                             TextStyle(fontSize: 14, color: Colors.white70),
//                       ),
//                       const SizedBox(height: 28),
//                       Container(
//                         padding: const EdgeInsets.all(4),
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.3),
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                         child: Row(
//                           children: [
//                             KToggleButton(
//                               text: "Patient",
//                               isActive: isPatient,
//                               onTap: () {
//                                 setState(() => isPatient = true);
//                               },
//                             ),
//                             KToggleButton(
//                               text: "Doctor",
//                               isActive: !isPatient,
//                               onTap: () {
//                                 setState(() => isPatient = false);
//                               },
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 24),
//                       _buildLabel("Email Address"),
//                       const SizedBox(height: 8),
//                       _buildTextField(
//                         hint: "name@example.com",
//                         icon: Icons.email_outlined,
//                       ),
//                       const SizedBox(height: 20),
//                       _buildLabel("Password"),
//                       const SizedBox(height: 8),
//                       KPasswordField(
//                         obscureText: obscurePassword,
//                         onToggle: () {
//                           setState(() {
//                             obscurePassword = !obscurePassword;
//                           });
//                         },
//                       ),
//                       const SizedBox(height: 12),
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: TextButton(
//                           onPressed: () {},
//                           child: const Text(
//                             "Forgot Password?",
//                             style:
//                                 TextStyle(color: Colors.greenAccent),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       SizedBox(
//                         width: double.infinity,
//                         height: 52,
//                         child: ElevatedButton(
//                           onPressed: (
                          
//                           ) {},
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.greenAccent,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(30),
//                             ),
//                           ),
//                           child: const Text(
//                             "Log In",
//                             style: TextStyle(
//                               color: Colors.black,
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 28),
//                       Row(
//                         children: const [
//                           Expanded(child: Divider(color: Colors.white24)),
//                           Padding(
//                             padding:
//                                 EdgeInsets.symmetric(horizontal: 10),
//                             child: Text(
//                               "OR CONTINUE WITH",
//                               style: TextStyle(
//                                   color: Colors.white54, fontSize: 12),
//                             ),
//                           ),
//                           Expanded(child: Divider(color: Colors.white24)),
//                         ],
//                       ),
//                       const SizedBox(height: 20),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const SizedBox(width: 16),
//                           SocialIconButton(
//                             icon: Icons.g_mobiledata,
//                             onTap: () {
//                               print("Google clicked");
//                             },
//                           ),
//                           const SizedBox(width: 16),
//                           SocialIconButton(
//                             icon: Icons.apple,
//                             onTap: () {
//                               print("Apple clicked");
//                             },
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 24),
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) =>
//                                   RegistrationScreen(),
//                             ),
//                           );
//                         },
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: const [
//                             Text(
//                               "Don't have an account? ",
//                               style:
//                                   TextStyle(color: Colors.white70),
//                             ),
//                             Text(
//                               "Sign Up",
//                               style: TextStyle(
//                                 color: Colors.greenAccent,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
//               ),

//               // Dataset Icon 
//               Positioned(
//                 top: 16,
//                 right: 16,
//                 child: IconButton(
//                   icon: const Icon(Icons.dataset_linked,
//                       color: Colors.white),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) =>
//                             BookAppointment(),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildLabel(String text) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Text(text,
//           style: const TextStyle(color: Colors.white)),
//     );
//   }

//   Widget _buildTextField(
//       {required String hint, required IconData icon}) {
//     return TextField(
//       style: const TextStyle(color: Colors.white),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: Colors.white38),
//         prefixIcon: Icon(icon, color: Colors.white54),
//         filled: true,
//         fillColor: Colors.black.withOpacity(0.25),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(30),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }
import 'package:doctor_appointment/Screens/BookAppointment.dart';
import 'package:doctor_appointment/Screens/RegistrationScreen.dart';
import 'package:doctor_appointment/Screens/DoctorProfile.dart';
import 'package:doctor_appointment/Screens/PatientProfile.dart';
import 'package:doctor_appointment/widgets/k_password_field.dart';
import 'package:doctor_appointment/widgets/k_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:doctor_appointment/widgets/k_socialbutton.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isPatient = true;
  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 2, 50, 27),
              Color.fromARGB(255, 4, 36, 22),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.transparent,
                      backgroundImage:
                          AssetImage("assets/images/doctor.png"),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "Welcome Back",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Manage your health journey securely.",
                    style:
                        TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        KToggleButton(
                          text: "Patient",
                          isActive: isPatient,
                          onTap: () {
                            setState(() => isPatient = true);
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PatientProfile(),
                              ),
                            );
                          },
                        ),
                        KToggleButton(
                          text: "Doctor",
                          isActive: !isPatient,
                          onTap: () {
                            setState(() => isPatient = false);
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const DoctorProfileScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildLabel("Email Address"),
                  const SizedBox(height: 8),
                  _buildTextField(
                    hint: "name@example.com",
                    icon: Icons.email_outlined,
                  ),
                  const SizedBox(height: 20),
                  _buildLabel("Password"),
                  const SizedBox(height: 8),
                  KPasswordField(
                    obscureText: obscurePassword,
                    onToggle: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Forgot Password?",
                        style:
                            TextStyle(color: Colors.greenAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BookAppointment(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.greenAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        "Log In",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: const [
                      Expanded(child: Divider(color: Colors.white24)),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "OR CONTINUE WITH",
                          style: TextStyle(
                              color: Colors.white54, fontSize: 12),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.white24)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(width: 16),
                      SocialIconButton(
                        icon: Icons.g_mobiledata,
                        onTap: () {
                          print("Google clicked");
                        },
                      ),
                      const SizedBox(width: 16),
                      SocialIconButton(
                        icon: Icons.apple,
                        onTap: () {
                          print("Apple clicked");
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const RegistrationScreen(),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          "Don't have an account? ",
                          style:
                              TextStyle(color: Colors.white70),
                        ),
                        Text(
                          "Sign Up",
                          style: TextStyle(
                            color: Colors.greenAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(text,
          style: const TextStyle(color: Colors.white)),
    );
  }

  Widget _buildTextField(
      {required String hint, required IconData icon}) {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38),
        prefixIcon: Icon(icon, color: Colors.white54),
        filled: true,
        fillColor: Colors.black.withOpacity(0.25),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}