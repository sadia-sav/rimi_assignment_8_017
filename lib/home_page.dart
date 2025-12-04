import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xFFB39DDB), // Light lavender
        foregroundColor: Colors.white,
        title: const Text("Home Page"),
        actions: const [
          Icon(Icons.settings),
          SizedBox(width: 10),
          Icon(Icons.logout),
          SizedBox(width: 10),
        ],
      ),

      drawer: NavigationDrawer(
        children: [
          const DrawerHeader(
            child: UserAccountsDrawerHeader(
              accountName: Text("User Name"),
              accountEmail: Text("rimisadia18@gmail.com"), // your email
            ),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
            },
            leading: Icon(Icons.home, color: Color(0xFF9575CD)),
            title: const Text("Home"),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
            leading: Icon(Icons.person, color: Color(0xFF9575CD)),
            title: const Text("Profile"),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "Warm greetings! Thanks for visiting my page.",
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                fontSize: 28,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 20),

            // Elevated Button
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEDE7F6), // very light lavender
                foregroundColor: Colors.black,
                fixedSize: const Size(120, 45),
              ),
              child: const Text("Press"),
            ),

            const SizedBox(height: 20),

            // Text Button
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFF3E5F5), // soft lilac
                foregroundColor: Colors.black,
                fixedSize: const Size(120, 45),
              ),
              child: const Text("Tap Me"),
            ),

            const SizedBox(height: 20),

            // Outlined Button
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF9575CD)), // soft purple border
              ),
              child: const Text("More Options"),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}