import 'package:flutter/material.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  static const Color primary = Color(0xFF38E07B);
  static const Color bgDark = Color(0xFF122017);
  static const Color surfaceDark = Color(0xFF1A2C22);
  static const Color hintText = Color(0xFF96C5A9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDark,
      appBar: AppBar(
        backgroundColor: bgDark.withOpacity(0.9),
        elevation: 0, 
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "My Profile",
          style: TextStyle(fontWeight: FontWeight.bold),  
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Stack(
              children: [
                Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: surfaceDark, width: 4),
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuCpJBT1nUNDVCvsS8hrZRqYlCSqU9d7o9UC4_x0qDnlijSii1TzMfrOwgcTFbLjbqIoRkU7nyg0MNLWI26zNNTj15EHaNq-uWzJsiSzaf3aJGEE7arwoiKIIgMiCt_2rbPUXA9NMMpRz3lB4gDr0Q66NzvNzvZpQtkSpYFRhienmPSbiAEMXCPfPKI3Di396fsB6A37TMzXnGwjp_4VskcusBVU4za12bLAMjnRw43BXCvXzuHGLiV-NKNrv2TCHafzlvZf9MkWm8g",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: primary,
                    child: const Icon(Icons.camera_alt, color: Colors.black),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            const Text(
              "Dr. Sarah Mitchell",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text("Tap photo to edit", style: TextStyle(color: hintText)),

            const SizedBox(height: 32),

            _sectionTitle("Identity"),
            _inputField("Full Name", "Dr. Sarah Mitchell", Icons.person),
            _inputField("Medical Specialty", "Cardiology", Icons.favorite),

            _divider(),

            _sectionTitle("Contact Details"),
            _inputField("Email Address", "s.mitchell@hospital.com", Icons.mail),
            _inputField("Phone Number", "+1 (555) 012-3456", Icons.call),
            _inputField(
              "Clinic Location",
              "Central Heart Institute, NY",
              Icons.location_on,
            ),

            _divider(),

            _sectionTitle("Professional Info"),
            _inputField("License ID", "MED-492910", Icons.badge),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Biography",
                    style: TextStyle(fontSize: 14, color: hintText),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: surfaceDark,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const TextField(
                      maxLines: 5,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText:
                            "Specialist in preventative cardiology with over 10 years of experience...",
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.black,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: () {},
          icon: const Icon(Icons.check),
          label: const Text(
            "Save Changes",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  static Widget _inputField(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: hintText)),
          const SizedBox(height: 6),
          TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: surfaceDark,
              hintText: value,
              hintStyle: const TextStyle(color: Colors.grey),
              suffixIcon: Icon(icon, color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _divider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Divider(color: Colors.white12),
    );
  }
}
//  doctor profile