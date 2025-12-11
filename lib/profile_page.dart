import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const Color babyPink = Color(0xFFFFC0CB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: babyPink,
        foregroundColor: Colors.white,
        title: const Text("Profile"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 44,
              backgroundColor: Color(0xFFFFE6F0), // very light baby pink
              child: Icon(Icons.person, size: 40, color: Color(0xFFD81B60)),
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
                color: const Color.fromARGB(137, 209, 110, 110),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFEBF0),
                foregroundColor: const Color.fromARGB(255, 146, 55, 55),
                fixedSize: const Size(150, 45),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Update Info"),
            )
          ],
        ),
      ),
    );
  }
}
