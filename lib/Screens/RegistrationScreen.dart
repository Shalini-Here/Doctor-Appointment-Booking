// // import 'package:flutter/material.dart';

// // class RegistrationScreen extends StatefulWidget {
// //   const RegistrationScreen({super.key});

// //   @override
// //   State<RegistrationScreen> createState() => _RegistrationScreenState();
// // }

// // class _RegistrationScreenState extends State<RegistrationScreen> {
// //   bool isPatient = true;
// //   bool obscurePassword = true;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF0F2A1F),
// //       body: SafeArea(
// //         child: Center(
// //           child: SingleChildScrollView(
// //             padding: const EdgeInsets.symmetric(horizontal: 24),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.center,
// //               children: [

// //                 const SizedBox(height: 10),

// //                 // Title
// //                 const Text(
// //                   "Create Account",
// //                   style: TextStyle(
// //                     fontSize: 26,
// //                     fontWeight: FontWeight.bold,
// //                     color: Colors.white,
// //                   ),
// //                 ),
// //                     const SizedBox(height: 10),

// //                 // Title
// //                 const Text(
// //                   "Join Health Connect",
// //                   style: TextStyle(
// //                     fontSize: 30,
// //                     fontWeight: FontWeight.bold,
// //                     color: Colors.white,
// //                   ),
// //                 ),

// //                 const SizedBox(height: 8),

// //                 const Text(
// //                   "Manage your health journey securely.",
// //                   style: TextStyle(
// //                     fontSize: 14,
// //                     color: Colors.white70,
// //                   ),
// //                 ),

// //                 const SizedBox(height: 28),

// //                 // Patient / Doctor Toggle
// //                 Container(
// //                   padding: const EdgeInsets.all(4),
// //                   decoration: BoxDecoration(
// //                     color: Colors.black.withOpacity(0.3),
// //                     borderRadius: BorderRadius.circular(30),
// //                   ),
// //                   child: Row(
// //                     children: [
// //                       _buildToggleButton("Patient", isPatient, () {
// //                         setState(() => isPatient = true);
// //                       }),
// //                       _buildToggleButton("Doctor", !isPatient, () {
// //                         setState(() => isPatient = false);
// //                       }),
// //                     ],
// //                   ),
// //                 ),

// //                 const SizedBox(height: 24),
// //                   // Email Field
// //                 _buildLabel("Full Name"),
// //                 _buildTextField(hint: "John Doe", icon: Icons.person_outline),
// //                 const SizedBox(height: 8),
// //                 _buildTextField(
// //                   hint: "John Doe",
// //                   icon: Icons.email_outlined,
// //                 ),

// //                 // Email Field
// //                 _buildLabel("Email Address"),
// //                 const SizedBox(height: 8),
// //                 _buildTextField(
// //                   hint: "name@example.com",
// //                   icon: Icons.email_outlined,
// //                 ),

// //                 // Password Field
// //                 _buildLabel("Password"),
// //                 const SizedBox(height: 8),
// //                 _buildPasswordField(),

// //                 const SizedBox(height: 10),

// //                 // Login Button
// //                 SizedBox(
// //                   width: double.infinity,
// //                   height: 52,
// //                   child: ElevatedButton(
// //                     onPressed: () {},
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.greenAccent,
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(30),
// //                       ),
// //                     ),
// //                     child: const Text(
// //                       "Sign Up",
// //                       style: TextStyle(
// //                         color: Colors.black,
// //                         fontSize: 16,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                   ),
// //                 ),

// //                 const SizedBox(height: 28),

// //                 // OR Divider
// //                 Row(
// //                   children: const [
// //                     Expanded(child: Divider(color: Colors.white24)),
// //                     Padding(
// //                       padding: EdgeInsets.symmetric(horizontal: 10),
// //                       child: Text(
// //                         "OR CONTINUE WITH",
// //                         style: TextStyle(color: Colors.white54, fontSize: 12),
// //                       ),
// //                     ),
// //                     Expanded(child: Divider(color: Colors.white24)),
// //                   ],
// //                 ),

// //                 const SizedBox(height: 20),

// //                 // Social Buttons
// //                 Row(
// //                   mainAxisAlignment: MainAxisAlignment.center,
// //                   children: [
// //                     _buildSocialButton(Icons.apple),
// //                     const SizedBox(width: 16),
// //                     _buildSocialButton(Icons.g_mobiledata),
// //                   ],
// //                 ),

// //                 const SizedBox(height: 24),

// //                 // Signup
// //                 Row(
// //                   mainAxisAlignment: MainAxisAlignment.center,
// //                   children: const [
// //                     Text(
// //                       "Already a member? ",
// //                       style: TextStyle(color: Colors.white70),
// //                     ),
// //                     Text(
// //                       "Login",
// //                       style: TextStyle(
// //                         color: Colors.greenAccent,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                   ],
// //                 ),

// //                 const SizedBox(height: 20),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   // Toggle Button Builder

// //   Widget _buildToggleButton(
// //       String text, bool active, VoidCallback onTap) {
// //     return Expanded(
// //       child: GestureDetector(
// //         onTap: onTap,
// //         child: Container(
// //           padding: const EdgeInsets.symmetric(vertical: 12),
// //           decoration: BoxDecoration(
// //             color: active ? Colors.greenAccent : Colors.transparent,
// //             borderRadius: BorderRadius.circular(30),
// //           ),
// //           child: Center(
// //             child: Text(
// //               text,
// //               style: TextStyle(
// //                 color: active ? Colors.black : Colors.white70,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildLabel(String text) {
// //     return Align(
// //       alignment: Alignment.centerLeft,
// //       child: Text(
// //         text,
// //         style: const TextStyle(color: Colors.white),
// //       ),
// //     );
// //   }

// //   Widget _buildTextField({required String hint, required IconData icon}) {
// //     return TextField(
// //       style: const TextStyle(color: Colors.white),
// //       decoration: InputDecoration(
// //         hintText: hint,
// //         hintStyle: const TextStyle(color: Colors.white38),
// //         prefixIcon: Icon(icon, color: Colors.white54),
// //         filled: true,
// //         fillColor: Colors.black.withOpacity(0.25),
// //         border: OutlineInputBorder(
// //           borderRadius: BorderRadius.circular(30),
// //           borderSide: BorderSide.none,
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildPasswordField() {
// //     return TextField(
// //       obscureText: obscurePassword,
// //       style: const TextStyle(color: Colors.white),
// //       decoration: InputDecoration(
// //         hintText: "••••••••",
// //         hintStyle: const TextStyle(color: Colors.white38),
// //         prefixIcon: const Icon(Icons.lock_outline, color: Colors.white54),
// //         suffixIcon: IconButton(
// //           icon: Icon(
// //             obscurePassword ? Icons.visibility_off : Icons.visibility,
// //             color: Colors.white54,
// //           ),
// //           onPressed: () {
// //             setState(() {
// //               obscurePassword = !obscurePassword;
// //             });
// //           },
// //         ),
// //         filled: true,
// //         fillColor: Colors.black.withOpacity(0.25),
// //         border: OutlineInputBorder(
// //           borderRadius: BorderRadius.circular(30),
// //           borderSide: BorderSide.none,
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildSocialButton(IconData icon) {
// //     return Container(
// //       width: 52,
// //       height: 52,
// //       decoration: BoxDecoration(
// //         color: Colors.black.withOpacity(0.25),
// //         borderRadius: BorderRadius.circular(16),
// //       ),
// //       child: Icon(icon, color: Colors.white),
// //     );
// //   }
// // }

// import 'package:doctor_appointment/Screens/PatientProfile.dart';
// import 'package:doctor_appointment/widgets/k_password_field.dart';
// import 'package:doctor_appointment/widgets/k_toggle_button.dart';
// import 'package:flutter/material.dart';
// import 'package:doctor_appointment/widgets/k_socialbutton.dart';

// class RegistrationScreen extends StatefulWidget {
//   const RegistrationScreen({super.key});
//   @override
//   State<RegistrationScreen> createState() => _RegistrationScreenState();
// }

// class _RegistrationScreenState extends State<RegistrationScreen> {
//   bool isPatient = true;
//   bool obscurePassword = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF0F2A1F),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // Main Content
//             SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   const SizedBox(height: 60),

//                   // Title
//                   const Text(
//                     "Join Health Connect",
//                     style: TextStyle(
//                       fontSize: 30,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),

//                   const SizedBox(height: 8),

//                   const Text(
//                     "Manage your health journey securely.",
//                     style: TextStyle(fontSize: 14, color: Colors.white70),
//                   ),

//                   const SizedBox(height: 28),

//                   // Doctor/Patient Toggle
//                   Container(
//                     padding: const EdgeInsets.all(4),
//                     decoration: BoxDecoration(
//                       color: Colors.black.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     child: Row(
//                       children: [
//                         KToggleButton(
//                           text: "Patient",
//                           isActive: isPatient,
//                           onTap: () {
//                             setState(() => isPatient = true);
//                           },
//                         ),
//                         KToggleButton(
//                           text: "Doctor",
//                           isActive: !isPatient,
//                           onTap: () {
//                             setState(() => isPatient = false);
//                           },
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   _buildLabel("Full Name"),
//                   const SizedBox(height: 8),
//                   _buildTextField(hint: "John Doe", icon: Icons.person_outline),

//                   const SizedBox(height: 16),

//                   _buildLabel("Email Address"),
//                   const SizedBox(height: 8),
//                   _buildTextField(
//                     hint: "name@example.com",
//                     icon: Icons.email_outlined,
//                   ),

//                   const SizedBox(height: 16),
//                   // Password Field
//                   _buildLabel("Password"),
//                   const SizedBox(height: 8),

//                   KPasswordField(
//                     obscureText: obscurePassword,
//                     onToggle: () {
//                       setState(() {
//                         obscurePassword = !obscurePassword;
//                       });
//                     },
//                   ),

//                   const SizedBox(height: 24),

//                   // Sign Up Button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 52,
//                     child: ElevatedButton(
//                       onPressed: () {},
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.greenAccent,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       child: const Text(
//                         "Sign Up",
//                         style: TextStyle(
//                           color: Colors.black,
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 28),

//                   // OR Divider
//                   Row(
//                     children: const [
//                       Expanded(child: Divider(color: Colors.white24)),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 10),
//                         child: Text(
//                           "OR CONTINUE WITH",
//                           style: TextStyle(color: Colors.white54, fontSize: 12),
//                         ),
//                       ),
//                       Expanded(child: Divider(color: Colors.white24)),
//                     ],
//                   ),

//                   const SizedBox(height: 20),

//                   // Social Buttons
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const SizedBox(width: 16),
//                       SocialIconButton(
//                         icon: Icons.g_mobiledata,
//                         onTap: () {
//                           print("Google clicked");
//                         },
//                       ),
//                       const SizedBox(width: 16),
//                       SocialIconButton(
//                         icon: Icons.apple,
//                         onTap: () {
//                           print("Apple clicked");
//                         },
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 24),

//                   // Login
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: const [
//                       Text(
//                         "Already a member? ",
//                         style: TextStyle(color: Colors.white70),
//                       ),
//                       Text(
//                         "Login",
//                         style: TextStyle(
//                           color: Colors.greenAccent,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//             // Header with Two Icons
//             Positioned(
//               top: 0,
//               left: 0,
//               right: 0,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Left Arrow - Navigate to Previous Page
//                     IconButton(
//                       icon: const Icon(
//                         Icons.arrow_back_ios_new,
//                         color: Colors.white,
//                         size: 20,
//                       ),
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                     ),
//                     // Title
//                     const Text(
//                       "Create Account",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     // Right Arrow - Navigate to Other Page
//                     IconButton(
//                       icon: const Icon(
//                         Icons.arrow_forward_ios,
//                         color: Colors.white,
//                         size: 20,
//                       ),
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => const PatientProfile(),
//                           ),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLabel(String text) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Text(text, style: const TextStyle(color: Colors.white)),
//     );
//   }

//   Widget _buildTextField({required String hint, required IconData icon}) {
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

// // Placeholder for PatientProfileScreen - Replace with your actual screen
// class PatientProfileScreen extends StatelessWidget {
//   const PatientProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Patient Profile"),
//         backgroundColor: const Color(0xFF0F2A1F),
//       ),
//       body: const Center(
//         child: Text(
//           "Patient Profile Screen",
//           style: TextStyle(color: Colors.white),
//         ),
//       ),
//       backgroundColor: const Color(0xFF0F2A1F),
//     );
//   }
// }
// ==================== RegistrationScreen.dart ====================

import 'package:doctor_appointment/Screens/PatientProfile.dart';
import 'package:doctor_appointment/widgets/k_password_field.dart';
import 'package:doctor_appointment/widgets/k_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:doctor_appointment/widgets/k_socialbutton.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  bool isPatient = true;
  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2A1F),
      body: SafeArea(
        child: Stack(
          children: [
            // Main Content
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 60),

                  // Title
                  const Text(
                    "Join Health Connect",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Manage your health journey securely.",
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),

                  const SizedBox(height: 28),

                  // Doctor/Patient Toggle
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
                          },
                        ),
                        KToggleButton(
                          text: "Doctor",
                          isActive: !isPatient,
                          onTap: () {
                            setState(() => isPatient = false);
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  _buildLabel("Full Name"),
                  const SizedBox(height: 8),
                  _buildTextField(hint: "John Doe", icon: Icons.person_outline),

                  const SizedBox(height: 16),

                  _buildLabel("Email Address"),
                  const SizedBox(height: 8),
                  _buildTextField(
                    hint: "name@example.com",
                    icon: Icons.email_outlined,
                  ),

                  const SizedBox(height: 16),
                  // Password Field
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

                  const SizedBox(height: 24),

                  // Sign Up Button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.greenAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // OR Divider
                  Row(
                    children: const [
                      Expanded(child: Divider(color: Colors.white24)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "OR CONTINUE WITH",
                          style: TextStyle(color: Colors.white54, fontSize: 12),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.white24)),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Social Buttons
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

                  // Login
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Already a member? ",
                        style: TextStyle(color: Colors.white70),
                      ),
                      Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.greenAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
            // Header with Two Icons
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left Arrow - Navigate to Previous Page
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    // Title
                    const Text(
                      "Create Account",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    // Right Arrow - Navigate to Other Page
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PatientProfile(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(text, style: const TextStyle(color: Colors.white)),
    );
  }

  Widget _buildTextField({required String hint, required IconData icon}) {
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