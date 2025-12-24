import 'package:flutter/material.dart';

class PatientProfile extends StatelessWidget {
  const PatientProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF102217),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _appBar(context),
              _profileHeader(),

              _sectionTitle(Icons.person, "Personal Details"),
              _personalDetails(),

              _sectionTitle(Icons.contact_phone, "Contact Information"),
              _contactDetails(),

              _sectionTitle(Icons.medical_services, "Medical History"),
            ],
          ),
        ),
      ),
    );
  }

  // App Bar
  Widget _appBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new,
                color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const Spacer(),
          const Text(
            "My Profile",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
// profile 
Widget _profileHeader() {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Center(
      child: Column(
        children: [
          Stack(
            children: [
               CircleAvatar(
                radius: 64,
                backgroundImage:
                    AssetImage('assets/images/reena.png'),
              ),
              Positioned.fill(
                child: Material(
                  color: Colors.black38,
                  shape: const CircleBorder(),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(100),
                    onTap: () {},
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            "John Doe",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "Patient ID: 123456",
            style: TextStyle(color: Color(0xFF92C9A8)),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Color(0xFF326747)),
            ),
            child: const Text("Change Photo"),
          ),
        ],
      ),
    ),
  );
}


  // Section 
  Widget _sectionTitle(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2BEE79)),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Personal Detail
  Widget _personalDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _input("Full Name", "John Doe"),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _input("Date of Birth", "1985-04-12")),
              const SizedBox(width: 12),
              Expanded(
                child: _dropdown("Gender", ["Male", "Female", "Other"]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  //  Contact Details 
  Widget _contactDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _input("Phone Number", "+1 (555) 123-4567", verified: true),
          const SizedBox(height: 12),
          _input("Email Address", "john.doe@example.com", verified: true),
          const SizedBox(height: 12),
          _input("Emergency Contact", "Name & Relationship"),
        ],
      ),
    );
  }

  // Input Field
  Widget _input(String label, String value, {bool verified = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 6),
        TextField(
          controller: TextEditingController(text: value),
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            suffixIcon: verified
                ? const Icon(Icons.check_circle,
                    color: Color(0xFF2BEE79))
                : null,
            filled: true,
            fillColor: const Color(0xFF193324),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF326747)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF326747)),
            ),
          ),
        ),
      ],
    );
  }

  //  Dropdown
  Widget _dropdown(String label, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: items.first,
          items: items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ),
              )
              .toList(),
          onChanged: (_) {},
          dropdownColor: const Color(0xFF193324),
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFF193324),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF326747)),
            ),
          ),
        ),
      ],
    );
  }
}
