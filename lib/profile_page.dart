import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xFFB39DDB), // Light lavender
        foregroundColor: Colors.white,
        title: const Text("Profile"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFFD1C4E9), // Light soft purple
            ),
            const SizedBox(height: 15),
            Text(
              "User Information",
              style: GoogleFonts.roboto(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Basic details and account overview.",
              style: GoogleFonts.roboto(
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEDE7F6), // Very light purple-grey
                foregroundColor: Colors.black,
                fixedSize: const Size(150, 45),
              ),
              child: const Text("Update Info"),
            )
          ],
        ),
      ),
    );
  }
}